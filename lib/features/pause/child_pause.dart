import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/utils/constants/api_const.dart';

/// "Pause now": a parent closes the apps on a child's phone for a while. The
/// server owns it (safini-api `app/services/child_pause.py`); the child's
/// phone sees one more time window, like bedtime.
class ChildPause {
  const ChildPause({required this.available, this.endsAt, this.until});

  /// False without a connected Android phone; there is no button then.
  final bool available;
  final DateTime? endsAt;

  /// [endsAt] as HH:mm in the family's time zone, as the child reads it.
  final String? until;

  bool isOn(DateTime now) => endsAt != null && endsAt!.isAfter(now);

  factory ChildPause.fromJson(Map<String, dynamic>? json) => ChildPause(
    available: json?['available'] == true,
    endsAt: DateTime.tryParse(json?['paused_until']?.toString() ?? ''),
    until: json?['until']?.toString(),
  );
}

class ChildPauseApi {
  ChildPauseApi(this._dio);

  final Dio _dio;

  Future<ChildPause> state(String childId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConst.childPause(childId),
    );
    return ChildPause.fromJson(response.data);
  }

  Future<ChildPause> start(String childId, int minutes) async {
    final response = await _dio.put<Map<String, dynamic>>(
      ApiConst.childPause(childId),
      data: {'minutes': minutes},
    );
    return ChildPause.fromJson(response.data);
  }

  Future<ChildPause> stop(String childId) async {
    final response = await _dio.delete<Map<String, dynamic>>(
      ApiConst.childPause(childId),
    );
    return ChildPause.fromJson(response.data);
  }
}

class ChildPauseState {
  const ChildPauseState({this.pause, this.busy = false});

  /// Null until the server answered, and when it could not.
  final ChildPause? pause;
  final bool busy;
}

class ChildPauseCubit extends Cubit<ChildPauseState> {
  ChildPauseCubit(this._api, {DateTime Function()? now})
    : _now = now ?? DateTime.now,
      super(const ChildPauseState());

  final ChildPauseApi _api;
  final DateTime Function() _now;
  String? _childId;
  Timer? _end;

  String? get childId => _childId;

  Future<void> load(String? childId) {
    _childId = childId;
    _show(const ChildPauseState());
    return reload();
  }

  Future<void> reload() async {
    final childId = _childId;
    if (childId == null || state.busy) return;
    try {
      final pause = await _api.state(childId);
      // A tap while this was loading has the newer answer.
      if (childId == _childId && !state.busy) {
        _show(ChildPauseState(pause: pause));
      }
    } catch (_) {
      // Keeps what is on screen; without an answer there is no button.
    }
  }

  Future<bool> start(int minutes) => _change((id) => _api.start(id, minutes));

  Future<bool> stop() => _change(_api.stop);

  Future<bool> _change(Future<ChildPause> Function(String childId) call) async {
    final childId = _childId;
    if (childId == null || state.busy) return true;
    final before = state.pause;
    _show(ChildPauseState(pause: before, busy: true));
    try {
      final pause = await call(childId);
      if (childId == _childId) _show(ChildPauseState(pause: pause));
      return true;
    } catch (_) {
      if (childId == _childId) _show(ChildPauseState(pause: before));
      return false;
    }
  }

  void _show(ChildPauseState next) {
    if (isClosed) return;
    _end?.cancel();
    emit(next);
    final pause = next.pause;
    if (pause == null || !pause.isOn(_now())) return;
    // The card goes back to the button the moment the pause runs out.
    _end = Timer(pause.endsAt!.difference(_now()), () {
      _show(ChildPauseState(pause: ChildPause(available: pause.available)));
    });
  }

  @override
  Future<void> close() {
    _end?.cancel();
    return super.close();
  }
}
