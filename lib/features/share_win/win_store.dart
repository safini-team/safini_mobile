import 'package:shared_preferences/shared_preferences.dart';

/// Which win cards this phone has already shown. Local on purpose: a card is
/// a nudge, and showing one again on a second phone costs nothing.
///
/// Every call is a no-op when the prefs plugin is missing, which only costs a
/// card that may come back.
class WinStore {
  WinStore(this._prefs);

  final SharedPreferences? _prefs;

  static const _key = 'shareWin.seen.v1';

  /// Keeps the list short; old keys never match a new win anyway.
  static const _keep = 200;

  Set<String> seen() => (_prefs?.getStringList(_key) ?? const []).toSet();

  Future<void> markSeen(String winKey) async {
    final prefs = _prefs;
    if (prefs == null) return;
    final keys = prefs.getStringList(_key) ?? <String>[];
    if (keys.contains(winKey)) return;
    keys.add(winKey);
    final start = keys.length > _keep ? keys.length - _keep : 0;
    await prefs.setStringList(_key, keys.sublist(start));
  }
}
