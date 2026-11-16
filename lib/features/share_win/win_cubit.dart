import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/utils/constants/api_const.dart';
import 'package:safini/features/share_win/win.dart';
import 'package:safini/features/share_win/win_store.dart';

/// The wallet history a win is read from.
class WinApi {
  WinApi(this._dio);

  final Dio _dio;

  Future<List<LedgerEntry>> ledger(String childId) async {
    final response = await _dio.get(ApiConst.childWallet(childId));
    final data = response.data;
    final rows = data is Map ? data['entries'] : null;
    if (rows is! List) return const [];
    return rows.map(LedgerEntry.fromJson).nonNulls.toList();
  }
}

/// The one win Today offers for the selected child, or null.
///
/// The wallet is read at most once per child every [refresh], so switching
/// children and tabs costs nothing, and again at once when the coin balance
/// moved (an approval just paid a task). A failed read shows no card: a
/// missed nudge is better than an error on Today.
class WinCubit extends Cubit<Win?> {
  WinCubit(
    this._api,
    this._store, {
    DateTime Function()? now,
    this.refresh = const Duration(minutes: 10),
  }) : _now = now ?? DateTime.now,
       super(null);

  final WinApi _api;
  final WinStore _store;
  final DateTime Function() _now;
  final Duration refresh;

  final _ledgers = <String, List<LedgerEntry>>{};
  final _readAt = <String, DateTime>{};
  final _coinsAt = <String, int?>{};
  String? _childId;

  /// After one card is closed or shared, no other one this session: two in
  /// a row would feel like nagging.
  bool _quiet = false;

  Future<void> observe({
    required String childId,
    required String childName,
    required int streakDays,
    int? coins,
  }) async {
    _childId = childId;
    final now = _now();
    final readAt = _readAt[childId];
    final paid = _coinsAt.containsKey(childId) && _coinsAt[childId] != coins;
    if (readAt == null || paid || now.difference(readAt) >= refresh) {
      _readAt[childId] = now;
      _coinsAt[childId] = coins;
      try {
        _ledgers[childId] = await _api.ledger(childId);
      } catch (_) {
        _ledgers[childId] ??= const [];
      }
    }
    if (isClosed || _childId != childId) return;
    if (_quiet) {
      emit(null);
      return;
    }
    // The parent's phone stands in for the family's calendar: Sunday is
    // the parent's Sunday.
    emit(
      pickWin(
        childId: childId,
        childName: childName,
        streakDays: streakDays,
        ledger: _ledgers[childId] ?? const [],
        today: now,
        now: now.toUtc(),
        seen: _store.seen(),
      ),
    );
  }

  /// Closed with the cross, or shared: either way it does not come back.
  Future<void> done(Win win) async {
    _quiet = true;
    if (!isClosed && state?.key == win.key) emit(null);
    await _store.markSeen(win.key);
  }
}
