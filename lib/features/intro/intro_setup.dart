import 'package:safini/features/fini/domain/fini_models.dart';
import 'package:safini/features/intro/intro_answers.dart';
import 'package:safini/features/intro/intro_store.dart';

/// What setting up from the onboarding answers needs from the app's family
/// and Fini plumbing. The app wires it to [ParentFamilyCubit] and
/// [FiniRepository]; tests use a fake.
abstract class IntroSetupPort {
  /// The parent's family, or null when they have none yet.
  Future<String?> familyId();

  Future<void> createFamily();

  /// The family's children as (id, nickname).
  Future<List<(String, String)>> children();

  Future<void> createChild({required String name, required int age});

  Future<Set<GoalIntent>> goalsOf(String childId);

  Future<void> createGoal(String childId, Map<String, dynamic> body);

  /// Fini's free trial, so the plan starts running.
  Future<void> startFiniTrial();
}

/// Turns the answers into the family, the child and Fini's goals once the
/// parent has an account (SAF-298). Every step checks what exists first, so a
/// retry after a dropped connection never makes a second family, child or
/// goal.
class IntroSetup {
  IntroSetup({
    required this.port,
    required this.store,
    this.startFiniTrial = true,
  });

  final IntroSetupPort port;
  final IntroStore store;

  /// False on iPhone: the App Store's free trial right after setup is the
  /// one clock there (SAF-299). Android keeps Fini's no-card trial.
  final bool startFiniTrial;

  /// Returns the new child's id. Throws when a step failed; calling again
  /// picks up where it stopped. The answers are cleared once all is done.
  Future<String> run(IntroAnswers answers) async {
    if (await port.familyId() == null) await port.createFamily();

    final name = answers.trimmedName;
    var childId = await _childNamed(name);
    if (childId == null) {
      await port.createChild(name: name, age: answers.age.age);
      childId = await _childNamed(name);
      if (childId == null) throw StateError('the new child is missing');
    }

    final existing = await port.goalsOf(childId);
    for (final body in answers.goalBodies()) {
      final intent = GoalIntent.values.byName(
        (body['target'] as Map)['intent'] as String,
      );
      if (existing.contains(intent)) continue;
      await port.createGoal(childId, body);
    }

    if (startFiniTrial) {
      try {
        await port.startFiniTrial();
      } catch (_) {
        // The Fini tab offers the trial again; the plan is saved either way.
      }
    }
    await store.clear();
    return childId;
  }

  Future<String?> _childNamed(String name) async {
    for (final (id, nickname) in await port.children()) {
      if (nickname.trim() == name) return id;
    }
    return null;
  }
}
