import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:safini/features/closed_mode/closed_mode.dart';

/// Why saving failed, so the screen can say what to do next.
enum ClosedModeError {
  /// The child's phone runs a build that cannot close apps yet.
  updateChild,

  /// Anything else: no network, the server, a race with the other parent.
  failed,
}

ClosedModeError closedModeErrorOf(Object error) {
  if (error is DioException && error.response?.statusCode == 409) {
    final detail = '${error.response?.data}'.toLowerCase();
    if (detail.contains('update')) return ClosedModeError.updateChild;
  }
  return ClosedModeError.failed;
}

/// The closed mode of one child, for Today and Limits.
///
/// State is null until the first load, and stays null when the server does
/// not know the routes yet: then nothing about the mode is shown at all.
class ClosedModeCubit extends Cubit<ClosedModeState?> {
  ClosedModeCubit(this._api, {SharedPreferences? preferences})
    : _preferences = preferences,
      super(null);

  final ClosedModeApi _api;
  final SharedPreferences? _preferences;

  String? _childId;
  String? get childId => _childId;

  /// The last state seen per child, shared by every card on screen.
  static final Map<String, ClosedModeState> _lastByChild = {};

  /// Request ids with an answer in flight, so a double tap sends one answer.
  final Set<String> _answering = {};

  Future<void> load(String? childId) async {
    if (childId == null || childId.isEmpty) {
      _childId = null;
      if (!isClosed) emit(null);
      return;
    }
    if (childId != _childId) {
      _childId = childId;
      // Never show one child's asks on another child's card; a card built
      // again (Limits -> Gifts -> back) shows this child's last state at
      // once instead of blinking out while it reloads.
      if (!isClosed) emit(_lastByChild[childId]);
    }
    try {
      final state = await _api.state(childId);
      _lastByChild[childId] = state;
      if (!isClosed && _childId == childId) emit(state);
    } catch (_) {
      // An older server, no network: the rest of the screen still works.
    }
  }

  Future<void> reload() => load(_childId);

  /// Null when it worked.
  Future<ClosedModeError?> answer(
    ClosedModeRequest request,
    ClosedModeAnswer answer, {
    int? minutes,
  }) async {
    final childId = _childId;
    if (childId == null || !_answering.add(request.id)) return null;
    try {
      await _api.answer(childId, request.id, answer, minutes: minutes);
      final current = state;
      if (!isClosed && current != null && _childId == childId) {
        emit(
          current.copyWith(
            requests: current.requests
                .where((r) => r.id != request.id)
                .toList(),
          ),
        );
      }
      // The other parent may have answered the rest meanwhile.
      await load(childId);
      return null;
    } catch (error) {
      await load(childId);
      // 409 here means the other parent answered first: nothing to fix.
      if (error is DioException && error.response?.statusCode == 409) {
        return null;
      }
      return closedModeErrorOf(error);
    } finally {
      _answering.remove(request.id);
    }
  }

  Future<ClosedModeError?> turnOff() async {
    final childId = _childId;
    if (childId == null) return null;
    try {
      await _api.setMode(childId, closed: false);
      await load(childId);
      return null;
    } catch (error) {
      return closedModeErrorOf(error);
    }
  }

  Future<ClosedModeError?> setFallback({
    required bool enabled,
    required int coinCost,
    required int minutes,
  }) async {
    final childId = _childId;
    if (childId == null) return null;
    try {
      await _api.setFallback(
        childId,
        enabled: enabled,
        coinCost: coinCost,
        minutes: minutes,
      );
      await load(childId);
      return null;
    } catch (error) {
      return closedModeErrorOf(error);
    }
  }

  static String _introKey(String childId) => 'closed_mode_intro_seen_$childId';

  /// The "What's new" card shows once per child, until Try or Not now.
  bool introSeen(String childId) =>
      _preferences?.getBool(_introKey(childId)) ?? false;

  Future<void> markIntroSeen(String childId) async {
    await _preferences?.setBool(_introKey(childId), true);
    // Rebuild the card host with the same state.
    final current = state;
    if (!isClosed && current != null) emit(current.copyWith());
  }
}
