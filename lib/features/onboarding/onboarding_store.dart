import 'package:shared_preferences/shared_preferences.dart';

/// What setup has already been seen on this phone. Local on purpose: a step
/// once done stays ticked even if the parent later deletes the task or prize
/// that ticked it, and nothing here is worth an API round trip.
///
/// Every call is a no-op when the prefs plugin is missing (see
/// `configureDependencies`), which only costs a checklist that forgets.
class OnboardingStore {
  OnboardingStore(this._prefs);

  final SharedPreferences? _prefs;

  static String _doneKey(String familyId) => 'onboarding.done.$familyId';
  static String _hiddenKey(String familyId) => 'onboarding.hidden.$familyId';
  static String _helloKey(String childId) => 'onboarding.kidHello.$childId';
  static String _placesKey(String childId) => 'onboarding.places.$childId';
  static String _tourKey(String role, String userId) =>
      'onboarding.tour.v1.$role.$userId';

  Set<String> done(String familyId) =>
      (_prefs?.getStringList(_doneKey(familyId)) ?? const []).toSet();

  Future<void> saveDone(String familyId, Set<String> steps) async =>
      _prefs?.setStringList(_doneKey(familyId), steps.toList()..sort());

  bool isHidden(String familyId) =>
      _prefs?.getBool(_hiddenKey(familyId)) ?? false;

  Future<void> hide(String familyId) async =>
      _prefs?.setBool(_hiddenKey(familyId), true);

  bool kidHelloSeen(String childId) =>
      _prefs?.getBool(_helloKey(childId)) ?? false;

  Future<void> markKidHelloSeen(String childId) async =>
      _prefs?.setBool(_helloKey(childId), true);

  /// The parent closed the "mark the school" card for this child.
  bool placesHidden(String childId) =>
      _prefs?.getBool(_placesKey(childId)) ?? false;

  Future<void> hidePlaces(String childId) async =>
      _prefs?.setBool(_placesKey(childId), true);

  /// Null means this account has not completed the walkthrough. A saved step
  /// lets a first-time user resume after the app closes mid-tour.
  int? tourStep(String role, String userId) =>
      _prefs?.getInt(_tourKey(role, userId));

  Future<void> saveTourStep(String role, String userId, int step) async =>
      _prefs?.setInt(_tourKey(role, userId), step);
}
