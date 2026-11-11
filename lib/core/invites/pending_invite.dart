import 'package:safini/core/invites/invite_link.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The invite from a tapped link, kept until the person accepts or declines.
///
/// It is saved to the phone because the way to the confirm screen can be
/// long: a cold start, a sign-in, sometimes an app restart in between. It is
/// dropped after [lifetime], when the code behind it has expired anyway.
class PendingInvite {
  PendingInvite(this._prefs, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  /// Null where the plugin is missing (widget tests); the invite then lives
  /// only as long as the process.
  final SharedPreferences? _prefs;
  final DateTime Function() _now;

  static const Duration lifetime = Duration(hours: 24);
  static const _key = 'pending_invite_v1';

  InviteLink? _memory;
  bool _loaded = false;

  InviteLink? get current {
    if (!_loaded) {
      _loaded = true;
      _memory = _read();
    }
    return _memory;
  }

  bool get hasPending => current != null;

  Future<void> park(InviteLink invite) async {
    _loaded = true;
    _memory = invite;
    await _prefs?.setString(
      _key,
      '${invite.kind.name}:${invite.code}:${_now().millisecondsSinceEpoch}',
    );
  }

  Future<void> clear() async {
    _loaded = true;
    _memory = null;
    await _prefs?.remove(_key);
  }

  InviteLink? _read() {
    final parts = _prefs?.getString(_key)?.split(':');
    if (parts == null || parts.length != 3) return null;
    final savedAt = int.tryParse(parts[2]);
    if (savedAt == null) return null;
    final age = _now().difference(DateTime.fromMillisecondsSinceEpoch(savedAt));
    if (age > lifetime || age.isNegative) return null;
    return InviteLink.parse(Uri.parse('safini://join/${parts[0]}/${parts[1]}'));
  }
}
