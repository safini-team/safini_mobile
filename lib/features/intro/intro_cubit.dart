import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/analytics/meta_app_events.dart';
import 'package:safini/features/fini/domain/fini_models.dart';
import 'package:safini/features/fini/onboarding/fini_onboarding.dart';
import 'package:safini/features/intro/intro_answers.dart';
import 'package:safini/features/intro/intro_store.dart';

class IntroState {
  const IntroState({
    this.step = IntroStep.welcome,
    this.answers = const IntroAnswers(),
  });

  final IntroStep step;
  final IntroAnswers answers;

  /// The goals step only shows when a picked goal has a value to set:
  /// minutes or a time window.
  bool get hasTunedGoals => answers.fini.tuned.any(
    (intent) => switch (tuneKindFor(intent)) {
      TuneKind.minutes || TuneKind.window => true,
      TuneKind.homework || TuneKind.none => false,
    },
  );

  bool get canContinue => switch (step) {
    IntroStep.child => answers.trimmedName.isNotEmpty,
    IntroStep.pain => answers.picked.isNotEmpty,
    _ => true,
  };

  IntroState copyWith({IntroStep? step, IntroAnswers? answers}) =>
      IntroState(step: step ?? this.step, answers: answers ?? this.answers);
}

/// Onboarding before sign-in (SAF-298): the welcome, three questions, the
/// plan Fini will run, then sign-in. Every answer is saved as it changes, so
/// a parent who leaves comes back to what they typed.
class IntroCubit extends Cubit<IntroState> {
  IntroCubit(this._store)
    : super(IntroState(answers: _store.pending ?? const IntroAnswers())) {
    trackFunnel(FunnelEvent.onboardingStep, step: state.step.name);
  }

  /// Each screen of the onboarding is a funnel step (SAF-143): the step's
  /// id only, never an answer.
  @override
  void onChange(Change<IntroState> change) {
    super.onChange(change);
    if (change.nextState.step != change.currentState.step) {
      trackFunnel(FunnelEvent.onboardingStep, step: change.nextState.step.name);
      trackMetaEvent(
        MetaEvent.onboardingStep,
        step: change.nextState.step.name,
      );
    }
  }

  final IntroStore _store;

  IntroAnswers get _answers => state.answers;

  void _set(IntroAnswers answers) {
    emit(state.copyWith(answers: answers));
    unawaited(_store.save(answers));
  }

  void setName(String name) => _set(_answers.copyWith(name: name));
  void setAge(AgeBand age) => _set(_answers.copyWith(age: age));
  void setScreenTime(ScreenTimeBand band) =>
      _set(_answers.copyWith(screenTime: band));
  void setPace(FiniPace pace) => _set(_answers.copyWith(pace: pace));

  /// Picks or unpicks a goal, keeping the grid's order.
  void toggleGoal(GoalIntent intent, List<GoalIntent> gridOrder) {
    final picked = {..._answers.picked};
    picked.contains(intent) ? picked.remove(intent) : picked.add(intent);
    _set(
      _answers.copyWith(
        picked: [
          for (final goal in gridOrder)
            if (picked.contains(goal)) goal,
        ],
      ),
    );
  }

  void setMinutes(GoalIntent intent, int minutes) => _set(
    _answers.copyWith(
      minutes: {..._answers.minutes, intent: minutes.clamp(15, 300)},
    ),
  );

  void setWindow(GoalIntent intent, FiniTime start, FiniTime end) => _set(
    _answers.copyWith(windows: {..._answers.windows, intent: (start, end)}),
  );

  void next() {
    if (!state.canContinue) return;
    if (state.step == IntroStep.welcome) {
      setMetaParentMode(true);
      trackMetaEvent(MetaEvent.onboardingStep, step: 'welcome');
    }
    final next = _after(state.step);
    if (next != null) emit(state.copyWith(step: next));
  }

  /// False when there is nothing before this screen.
  bool back() {
    final previous = _before(state.step);
    if (previous == null) return false;
    trackMetaEvent(MetaEvent.onboardingBack, step: state.step.name);
    emit(state.copyWith(step: previous));
    return true;
  }

  /// "Change the goal" on the plan.
  void changeGoals() => emit(
    state.copyWith(
      step: state.hasTunedGoals ? IntroStep.goals : IntroStep.pain,
    ),
  );

  IntroStep? _after(IntroStep step) {
    if (step == IntroStep.signIn) return null;
    final next = IntroStep.values[step.index + 1];
    return next == IntroStep.goals && !state.hasTunedGoals
        ? IntroStep.pace
        : next;
  }

  IntroStep? _before(IntroStep step) {
    // The loader runs once; Back from the plan goes to the pace.
    final previous = switch (step) {
      IntroStep.welcome => null,
      IntroStep.plan => IntroStep.pace,
      _ => IntroStep.values[step.index - 1],
    };
    return previous == IntroStep.goals && !state.hasTunedGoals
        ? IntroStep.truth
        : previous;
  }
}
