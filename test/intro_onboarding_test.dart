import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/fini/domain/fini_models.dart';
import 'package:safini/features/intro/intro_answers.dart';
import 'package:safini/features/intro/intro_cubit.dart';
import 'package:safini/features/intro/intro_page.dart';
import 'package:safini/features/intro/intro_setup.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/intro/sample_names.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Sunday 18 October 2026: the first Monday step is the 19th.
final _today = DateTime(2026, 10, 18);

Future<IntroStore> _store([Map<String, Object> values = const {}]) async {
  SharedPreferences.setMockInitialValues(values);
  return IntroStore(await SharedPreferences.getInstance());
}

const _mark = IntroAnswers(
  name: 'Mark',
  age: AgeBand.middle,
  screenTime: ScreenTimeBand.fourToSix,
  picked: [
    GoalIntent.games,
    GoalIntent.scrolling,
    GoalIntent.homework,
    GoalIntent.bedtime,
  ],
);

class _FakePort implements IntroSetupPort {
  String? family;
  final kids = <(String, String)>[];
  final goals = <String, Set<GoalIntent>>{};
  final created = <Map<String, dynamic>>[];
  int trials = 0;

  /// Fails the next goal write, like a dropped connection.
  bool failNextGoal = false;

  @override
  Future<String?> familyId() async => family;

  @override
  Future<void> createFamily() async => family = 'fam-1';

  @override
  Future<List<(String, String)>> children() async => kids;

  @override
  Future<void> createChild({required String name, required int age}) async =>
      kids.add(('child-${kids.length + 1}', name));

  @override
  Future<Set<GoalIntent>> goalsOf(String childId) async =>
      goals[childId] ?? <GoalIntent>{};

  @override
  Future<void> createGoal(String childId, Map<String, dynamic> body) async {
    if (failNextGoal) {
      failNextGoal = false;
      throw StateError('offline');
    }
    created.add(body);
    final intent = GoalIntent.values.byName(
      (body['target'] as Map)['intent'] as String,
    );
    (goals[childId] ??= {}).add(intent);
  }

  @override
  Future<void> startFiniTrial() async => trials++;
}

Widget _host(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
  theme: AppTheme.light,
  locale: locale,
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: child,
);

void main() {
  group('the answers', () {
    test('5 hours a day from 8 is 2.1 years on screens before 18', () {
      expect(_mark.yearsUntilEighteen, closeTo(2.08, 0.01));
    });

    test('the plan steps down from the guess to the picked budgets', () {
      // Age 7 to 9: games 1 h + scrolling 1 h to start.
      expect(_mark.targetMinutes, 120);
      expect(_mark.steps.first, 300);
      expect(_mark.steps.last, 120);
      expect(_mark.hoursFreedAWeek, 21);
    });

    test('the gentle default lands in six weeks, like the canvas', () {
      expect(_mark.weeks, 6);
    });

    test('steps start on the next Monday, one a week', () {
      final dates = _mark.stepDates(_today);

      expect(dates.first, DateTime(2026, 10, 19));
      expect(dates[1], DateTime(2026, 10, 26));
      expect(dates, hasLength(_mark.weeks));
      expect(_mark.reachedOn(_today), dates.last);
    });

    test('right away is one step, from tomorrow', () {
      final now = _mark.copyWith(pace: FiniPace.now);

      expect(now.steps, [300, 120]);
      expect(now.stepDates(_today), [DateTime(2026, 10, 19)]);
    });

    test('a faster pace takes fewer weeks', () {
      final gentle = _mark.copyWith(pace: FiniPace.gentle).weeks;
      final steady = _mark.copyWith(pace: FiniPace.steady).weeks;

      expect(steady, lessThan(gentle));
    });

    test('no budget picked plans the age\'s games and scrolling', () {
      const bedtimeOnly = IntroAnswers(
        name: 'Mark',
        age: AgeBand.teen,
        picked: [GoalIntent.bedtime],
      );

      expect(bedtimeOnly.targetMinutes, 180);
      expect(bedtimeOnly.budgets, isEmpty);
    });

    test('goals go to the API at the chosen pace', () {
      final bodies = _mark.copyWith(pace: FiniPace.gentle).goalBodies();
      final games = bodies.firstWhere(
        (body) => (body['target'] as Map)['intent'] == 'games',
      );

      expect(bodies, hasLength(4));
      expect(games['pace'], 'gentle');
      expect(games['minutes_per_day'], 60);
    });

    test('YouTube is shown but not set up while it is coming soon', () {
      final withVideo = _mark.copyWith(
        picked: [GoalIntent.video, GoalIntent.games],
      );

      expect(withVideo.fini.picked, [GoalIntent.games]);
      expect(withVideo.goalBodies(), hasLength(1));
    });

    test('survive a round trip through storage, and damage', () {
      final answers = _mark.copyWith(
        minutes: {GoalIntent.games: 60},
        windows: {
          GoalIntent.bedtime: (const FiniTime(21, 0), const FiniTime(7, 0)),
        },
        pace: FiniPace.steady,
      );

      final back = IntroAnswers.fromJson(answers.toJson());
      expect(back.toJson(), answers.toJson());

      final damaged = IntroAnswers.fromJson({
        'name': 'Mark',
        'age': 'baby',
        'picked': ['games', 'flying'],
        'minutes': {'games': 'lots'},
        'pace': 7,
      });
      expect(damaged.age, AgeBand.middle);
      expect(damaged.picked, [GoalIntent.games]);
      expect(damaged.minutes, isEmpty);
      expect(damaged.pace, FiniPace.gentle);
    });
  });

  group('the flow', () {
    test('questions need an answer before going on', () async {
      final cubit = IntroCubit(await _store());

      cubit.next(); // welcome
      cubit.next(); // no name yet
      expect(cubit.state.step, IntroStep.child);

      cubit.setName('  Mark ');
      cubit.next();
      cubit.next();
      expect(cubit.state.step, IntroStep.pain);
      cubit.next(); // nothing picked
      expect(cubit.state.step, IntroStep.pain);
    });

    test('the goals step is skipped when no goal has a value', () async {
      final cubit = IntroCubit(await _store())
        ..next()
        ..setName('Mark')
        ..next()
        ..next()
        ..toggleGoal(GoalIntent.homework, GoalIntent.values)
        ..next()
        ..next();

      expect(cubit.state.step, IntroStep.pace);
      cubit.back();
      expect(cubit.state.step, IntroStep.truth);
    });

    test('back from the plan skips the loader', () async {
      final cubit = IntroCubit(await _store());
      cubit.emit(const IntroState(step: IntroStep.plan, answers: _mark));

      cubit.back();

      expect(cubit.state.step, IntroStep.pace);
    });

    test('answers are kept on the phone and come back', () async {
      final store = await _store();
      IntroCubit(store)
        ..setName('Mark')
        ..setAge(AgeBand.older)
        ..toggleGoal(GoalIntent.games, GoalIntent.values);
      await Future<void>.delayed(Duration.zero);

      final again = IntroCubit(store);
      expect(again.state.answers.name, 'Mark');
      expect(again.state.answers.age, AgeBand.older);
      expect(again.state.answers.picked, [GoalIntent.games]);
    });

    test('nothing is kept before a name is typed', () async {
      final store = await _store();
      IntroCubit(store).setAge(AgeBand.teen);
      await Future<void>.delayed(Duration.zero);

      expect(store.pending, isNull);
    });
  });

  group('after sign-in', () {
    test('creates the family, the child and the goals, once', () async {
      final store = await _store();
      await store.save(_mark);
      final port = _FakePort();
      final setup = IntroSetup(port: port, store: store);

      final child = await setup.run(_mark);

      expect(port.family, 'fam-1');
      expect(port.kids, [(child, 'Mark')]);
      expect(port.created, hasLength(4));
      expect(port.trials, 1);
      expect(store.pending, isNull);
    });

    test('on iPhone no Fini trial starts: the App Store trial is the one '
        '(SAF-309)', () async {
      final store = await _store();
      await store.save(_mark);
      final port = _FakePort();
      final setup = IntroSetup(
        port: port,
        store: store,
        startsFiniTrial: false,
      );

      await setup.run(_mark);

      expect(port.created, hasLength(4));
      expect(port.trials, 0);
    });

    test('a retry after a dropped connection doubles nothing', () async {
      final store = await _store();
      await store.save(_mark);
      final port = _FakePort()..failNextGoal = true;
      final setup = IntroSetup(port: port, store: store);

      await expectLater(setup.run(_mark), throwsStateError);
      expect(store.pending, isNotNull);

      await setup.run(_mark);

      expect(port.kids, hasLength(1));
      expect(port.created, hasLength(4));
    });

    test('a phone someone signed in on opens on sign-in', () async {
      final store = await _store();
      expect(store.signedInBefore, isFalse);

      await store.markSignedIn();

      expect(store.signedInBefore, isTrue);
    });

    test('a hard paywall nobody bought stays due until Pro', () async {
      final store = await _store();
      expect(store.paywallDue, isFalse);

      await store.setPaywallDue(true);
      expect(store.paywallDue, isTrue);

      await store.setPaywallDue(false);
      expect(store.paywallDue, isFalse);
    });

    test('"I\'m a child" is remembered until sign-in uses it', () async {
      final store = await _store();
      expect(store.wantsChild, isFalse);

      await store.setWantsChild(true);
      expect(store.wantsChild, isTrue);

      await store.setWantsChild(false);
      expect(store.wantsChild, isFalse);
    });
  });

  group('the screens', () {
    testWidgets('walk from the welcome to sign-in', (tester) async {
      tester.view.physicalSize = const Size(1206, 2622);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final cubit = IntroCubit(await _store());
      // Fini's bubble and the loader keep animating; step time instead.
      Future<void> settle() async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 250));
        }
      }

      await tester.pumpWidget(_host(IntroPage(cubit: cubit, today: _today)));
      await tester.pumpAndSettle();
      expect(find.text('Screen time without the fights.'), findsOneWidget);
      expect(find.text('Who will use this phone?'), findsOneWidget);
      // A child holding the phone has its own card (SAF-307).
      expect(find.text("I'm a child"), findsOneWidget);

      await tester.tap(find.text('Make a plan for my child'));
      await settle();
      expect(find.text('Who is the plan for?'), findsOneWidget);
      expect(find.text('1 of 3'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Mark');
      await settle();
      await tester.tap(find.text('Continue'));
      await settle();
      expect(
        find.text('How long is Mark on screens on a school day?'),
        findsOneWidget,
      );

      await tester.tap(find.text('Continue'));
      await settle();
      await tester.tap(find.text('Less gaming'));
      await tester.tap(find.text('Bedtime'));
      await tester.pump();
      // The button counts what was picked.
      await tester.tap(find.text('Build my plan · 2'));
      await settle();
      expect(find.text('Let\'s be honest for a second'), findsOneWidget);

      await tester.tap(find.text('Set Mark\'s goals'));
      await settle();
      expect(find.text('Set Mark\'s goals'), findsOneWidget);

      await tester.tap(find.text('Continue'));
      await settle();
      expect(find.text('How fast should Fini go?'), findsOneWidget);
      expect(find.text('Recommended'), findsOneWidget);

      await tester.tap(find.text('Build the plan'));
      await settle();
      await tester.pump(const Duration(seconds: 5));
      await settle();
      expect(find.text('The plan is ready'), findsOneWidget);

      await tester.tap(find.text('See the plan'));
      await settle();
      expect(find.text('Earn extra time'), findsOneWidget);

      await tester.tap(find.text('Sounds good'));
      await settle();
      expect(find.text('How the plan runs'), findsOneWidget);

      await tester.tap(find.text('Save the plan'));
      await settle();
      expect(find.text('Save the plan to your account'), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);
    });

    test('sample names follow the app language', () {
      expect(sampleChildName('en'), 'Mark');
      expect(sampleChildName('ru'), 'Аня');
      expect(sampleChildName('uz'), 'Aisha');
      expect(sampleChildName('ky'), 'Акылай');
      expect(sampleChildName('kk'), 'Аида');
    });
  });
}
