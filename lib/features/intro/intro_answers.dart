import 'package:safini/features/fini/domain/fini_goal_specs.dart';
import 'package:safini/features/fini/domain/fini_models.dart';
import 'package:safini/features/fini/domain/fini_plan.dart';
import 'package:safini/features/fini/onboarding/fini_onboarding.dart';

/// The screens before sign-in, in order (SAF-298, canvas row 1).
enum IntroStep {
  welcome,
  child,
  screenTime,
  pain,
  truth,
  goals,
  pace,
  building,
  plan,
  howItWorks,
  signIn,
}

/// The age chips. The child is created with the band's middle age, which is
/// what Fini's suggested limits are keyed on.
enum AgeBand {
  young(5, '4-6', 30),
  middle(8, '7-9', 60),
  older(11, '10-12', 60),
  teen(14, '13+', 90);

  const AgeBand(this.age, this.label, this.budgetMinutes);

  final int age;
  final String label;

  /// Where each budget (games, scrolling) starts on the goals screen: a
  /// first target a family can live with, so the plan lands in about six
  /// gentle weeks rather than Fini's long-run suggestion.
  final int budgetMinutes;
}

/// "How long on screens on a school day", as minutes a day.
enum ScreenTimeBand {
  underTwo(90),
  twoToFour(180),
  fourToSix(300),
  overSix(420);

  const ScreenTimeBand(this.minutes);

  final int minutes;
}

/// Everything onboarding asks before sign-in. It stays on the phone
/// ([IntroStore]) until the parent has an account; then the family, the
/// child and Fini's goals are created from it ([IntroSetup]).
class IntroAnswers {
  const IntroAnswers({
    this.name = '',
    this.age = AgeBand.middle,
    this.screenTime = ScreenTimeBand.fourToSix,
    this.picked = const [],
    this.minutes = const {},
    this.windows = const {},
    this.pace = FiniPace.gentle,
  });

  final String name;
  final AgeBand age;
  final ScreenTimeBand screenTime;

  /// Goals picked on the "hardest part" grid, in the grid's order.
  final List<GoalIntent> picked;
  final Map<GoalIntent, int> minutes;
  final Map<GoalIntent, (FiniTime, FiniTime)> windows;
  final FiniPace pace;

  String get trimmedName => name.trim();

  /// The same answers in the shape Fini's own onboarding uses, so limits,
  /// windows and goal bodies come out exactly as Fini would set them.
  FiniOnboarding get fini => FiniOnboarding(
    name: trimmedName,
    age: age.age,
    picked: [
      for (final intent in picked)
        if (!specFor(intent).comingSoon) intent,
    ],
    minutes: {
      for (final intent in picked)
        if (tuneKindFor(intent) == TuneKind.minutes) intent: age.budgetMinutes,
      ...minutes,
    },
    windows: windows,
  );

  /// Goals with a minutes-a-day budget, which the plan steps down.
  List<GoalIntent> get budgets => [
    for (final intent in fini.picked)
      if (tuneKindFor(intent) == TuneKind.minutes) intent,
  ];

  /// Where the fun apps end up, a day: the picked budgets together, or two
  /// of the age's budgets when no budget was picked.
  int get targetMinutes {
    final goals = budgets;
    if (goals.isEmpty) return age.budgetMinutes * 2;
    return goals.fold(0, (sum, intent) => sum + fini.minutesFor(intent));
  }

  /// Minutes a day for each week, from today's guess to the target.
  List<int> get steps =>
      formatPlanSteps(screenTime.minutes, targetMinutes, pace);

  int get weeks => steps.length - 1;

  /// The Monday each step starts on; the first is the next Monday after
  /// [today]. Pace "right away" has one step, from tomorrow.
  List<DateTime> stepDates(DateTime today) {
    final day = DateTime(today.year, today.month, today.day);
    if (pace == FiniPace.now) return [day.add(const Duration(days: 1))];
    final toMonday = (DateTime.monday - day.weekday) % 7;
    final firstMonday = day.add(Duration(days: toMonday == 0 ? 7 : toMonday));
    return [
      for (var week = 0; week < weeks; week++)
        firstMonday.add(Duration(days: 7 * week)),
    ];
  }

  /// When the plan reaches its target; null when it already is there.
  DateTime? reachedOn(DateTime today) {
    final dates = stepDates(today);
    return dates.isEmpty ? null : dates.last;
  }

  /// Years on screens before turning 18, day and night, at today's guess.
  double get yearsUntilEighteen =>
      screenTime.minutes / 60 * (18 - age.age) * 365 / (24 * 365);

  /// Hours a week the plan frees, at the target.
  int get hoursFreedAWeek =>
      ((screenTime.minutes - targetMinutes).clamp(0, 24 * 60) * 7 / 60).round();

  /// The bodies of `POST /children/{id}/fini/goals`, at the chosen pace.
  List<Map<String, dynamic>> goalBodies() => fini.goalBodies(pace: pace);

  IntroAnswers copyWith({
    String? name,
    AgeBand? age,
    ScreenTimeBand? screenTime,
    List<GoalIntent>? picked,
    Map<GoalIntent, int>? minutes,
    Map<GoalIntent, (FiniTime, FiniTime)>? windows,
    FiniPace? pace,
  }) => IntroAnswers(
    name: name ?? this.name,
    age: age ?? this.age,
    screenTime: screenTime ?? this.screenTime,
    picked: picked ?? this.picked,
    minutes: minutes ?? this.minutes,
    windows: windows ?? this.windows,
    pace: pace ?? this.pace,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'age': age.name,
    'screen_time': screenTime.name,
    'picked': [for (final intent in picked) intent.name],
    'minutes': {
      for (final MapEntry(:key, :value) in minutes.entries) key.name: value,
    },
    'windows': {
      for (final MapEntry(:key, :value) in windows.entries)
        key.name: [value.$1.toJson(), value.$2.toJson()],
    },
    'pace': pace.name,
  };

  /// Unknown or damaged values fall back to the defaults: a stored answer
  /// never stops a parent from finishing.
  factory IntroAnswers.fromJson(Map<String, dynamic> json) {
    T byName<T extends Enum>(List<T> values, Object? name, T fallback) {
      for (final value in values) {
        if (value.name == name) return value;
      }
      return fallback;
    }

    GoalIntent? intent(Object? name) {
      for (final value in GoalIntent.values) {
        if (value.name == name) return value;
      }
      return null;
    }

    const fallback = IntroAnswers();
    final minutes = <GoalIntent, int>{};
    final rawMinutes = json['minutes'];
    if (rawMinutes is Map) {
      for (final MapEntry(:key, :value) in rawMinutes.entries) {
        final goal = intent(key);
        if (goal != null && value is int) minutes[goal] = value;
      }
    }
    final windows = <GoalIntent, (FiniTime, FiniTime)>{};
    final rawWindows = json['windows'];
    if (rawWindows is Map) {
      for (final MapEntry(:key, :value) in rawWindows.entries) {
        final goal = intent(key);
        if (goal == null || value is! List || value.length != 2) continue;
        final start = FiniTime.parse(value[0]);
        final end = FiniTime.parse(value[1]);
        if (start != null && end != null) windows[goal] = (start, end);
      }
    }
    final rawPicked = json['picked'];
    return IntroAnswers(
      name: json['name'] is String ? json['name'] as String : '',
      age: byName(AgeBand.values, json['age'], fallback.age),
      screenTime: byName(
        ScreenTimeBand.values,
        json['screen_time'],
        fallback.screenTime,
      ),
      picked: [
        if (rawPicked is List)
          for (final name in rawPicked) ?intent(name),
      ],
      minutes: minutes,
      windows: windows,
      pace: byName(FiniPace.values, json['pace'], fallback.pace),
    );
  }
}
