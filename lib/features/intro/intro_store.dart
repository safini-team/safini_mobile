import 'dart:convert';

import 'package:safini/features/intro/intro_answers.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Onboarding answers on the phone until the parent signs in (SAF-298), and
/// whether anyone signed in here before, which decides the first screen.
class IntroStore {
  IntroStore(this._prefs);

  final SharedPreferences _prefs;

  static const _answersKey = 'intro_answers_v1';
  static const _signedInKey = 'intro_signed_in_before';
  static const _paywallDueKey = 'intro_hard_paywall_due';

  IntroAnswers? get pending {
    final raw = _prefs.getString(_answersKey);
    if (raw == null) return null;
    try {
      return IntroAnswers.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  /// Saved only once a child's name is known: before that there is
  /// nothing to set up after sign-in.
  Future<void> save(IntroAnswers answers) async {
    if (answers.trimmedName.isEmpty) return;
    await _prefs.setString(_answersKey, jsonEncode(answers.toJson()));
  }

  Future<void> clear() => _prefs.remove(_answersKey);

  /// A phone someone signed in on opens on sign-in, not the welcome.
  bool get signedInBefore => _prefs.getBool(_signedInKey) ?? false;

  Future<void> markSignedIn() => _prefs.setBool(_signedInKey, true);

  /// A hard paywall was shown here and nobody has bought yet (SAF-302), so
  /// the next launch opens it again instead of the parent's home.
  bool get paywallDue => _prefs.getBool(_paywallDueKey) ?? false;

  Future<void> setPaywallDue(bool due) => due
      ? _prefs.setBool(_paywallDueKey, true)
      : _prefs.remove(_paywallDueKey);
}
