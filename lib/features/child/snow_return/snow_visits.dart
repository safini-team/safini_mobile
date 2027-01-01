import 'package:shared_preferences/shared_preferences.dart';

/// When the child last opened Safini on this phone, so a long break can be
/// greeted. It stays on the phone; nobody else needs it.
class SnowVisits {
  SnowVisits(this._prefs);

  /// Null where the plugin is missing (widget tests): never away then.
  final SharedPreferences? _prefs;

  static const Duration longAway = Duration(days: 3);

  static String _key(String userId) => 'child.last_visit.v1.$userId';

  /// Saves this visit and says whether it ends a long break. The first visit
  /// ever does not: there was nothing to miss. Asking again right after
  /// returns false, so one return is greeted once.
  bool arrive(String userId, DateTime now) {
    final prefs = _prefs;
    if (prefs == null) return false;
    final last = prefs.getInt(_key(userId));
    prefs.setInt(_key(userId), now.millisecondsSinceEpoch);
    if (last == null) return false;
    final away = now.difference(DateTime.fromMillisecondsSinceEpoch(last));
    return away >= longAway;
  }
}
