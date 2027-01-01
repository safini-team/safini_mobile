import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/child/presentation/cubit/app_block_state.dart';
import 'package:safini/features/onboarding/getting_started_card.dart';
import 'package:safini/features/onboarding/getting_started_cubit.dart';
import 'package:safini/features/onboarding/getting_started_host.dart';
import 'package:safini/features/onboarding/kid_hello.dart';
import 'package:safini/features/onboarding/kid_setup.dart';
import 'package:safini/features/onboarding/onboarding_store.dart';
import 'package:safini/features/prizes/prize.dart';
import 'package:safini/features/models/domain/models/family_model.dart';
import 'package:safini/features/parent/presentation/cubit/home/home_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Getting started on the parent's Today, and Fini on the kid's phone.
class _Prizes extends Fake implements PrizeApi {
  _Prizes({Set<String> withPrize = const {}}) : withPrize = {...withPrize};

  final Set<String> withPrize;
  final calls = <String>[];

  @override
  Future<PrizeList> list(String childId) async {
    calls.add(childId);
    return PrizeList(
      balance: 0,
      prizes: [
        if (withPrize.contains(childId))
          Prize(id: 'p', childId: childId, title: 'Bike', coinCost: 50),
      ],
      requests: const [],
    );
  }
}

Future<OnboardingStore> _store([Map<String, Object> values = const {}]) async {
  SharedPreferences.setMockInitialValues(values);
  return OnboardingStore(await SharedPreferences.getInstance());
}

Future<void> _observe(
  GettingStartedCubit cubit, {
  List<String> kids = const ['aziz'],
  bool phone = false,
  bool task = false,
  bool limit = false,
  bool appLockEnabled = false,
}) => cubit.observe(
  familyId: 'fam',
  childIds: kids,
  phoneConnected: phone,
  hasTask: task,
  hasLimit: limit,
  appLockEnabled: appLockEnabled,
);

Widget _app(Widget child) => MaterialApp(
  localizationsDelegates: const [S.delegate],
  supportedLocales: S.delegate.supportedLocales,
  locale: const Locale('en'),
  // Fini's float repeats forever, which pumpAndSettle would wait out. Set on
  // the app so sheets, which are their own routes, get it too.
  builder: (context, page) => MediaQuery(
    data: MediaQuery.of(context).copyWith(disableAnimations: true),
    child: page!,
  ),
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

void main() {
  group('GettingStartedCubit', () {
    test(
      'a new family starts with the child ticked and sees the card',
      () async {
        final cubit = GettingStartedCubit(await _store(), _Prizes());
        await _observe(cubit);

        expect(cubit.state.hidden, isFalse);
        expect(cubit.state.done, {SetupStep.child});
        expect(cubit.state.next, SetupStep.phone);
      },
    );

    test('steps tick from data and stay ticked when the data goes', () async {
      final store = await _store();
      final cubit = GettingStartedCubit(store, _Prizes());
      await _observe(cubit, phone: true, task: true);
      expect(cubit.state.doneCount, 3);

      // The parent deleted the only task; the step does not un-tick.
      await _observe(cubit, phone: true);
      expect(cubit.state.done, contains(SetupStep.task));

      // Nor on the next app start.
      final again = GettingStartedCubit(store, _Prizes());
      await _observe(again);
      expect(again.state.done, {
        SetupStep.child,
        SetupStep.phone,
        SetupStep.task,
      });
    });

    test('a prize on any child ticks the prize step', () async {
      final prizes = _Prizes(withPrize: {'layla'});
      final cubit = GettingStartedCubit(await _store(), prizes);
      await _observe(cubit, kids: ['aziz', 'layla']);

      expect(cubit.state.done, contains(SetupStep.prize));
      expect(prizes.calls, ['aziz', 'layla']);
    });

    test('prizes are not re-fetched on every rebuild', () async {
      final prizes = _Prizes();
      var now = DateTime(2026, 9, 26, 12);
      final cubit = GettingStartedCubit(await _store(), prizes, now: () => now);
      await _observe(cubit);
      await _observe(cubit, task: true);
      expect(prizes.calls, hasLength(1));

      now = now.add(const Duration(seconds: 16));
      await _observe(cubit, task: true);
      expect(prizes.calls, hasLength(2));
    });

    test(
      'returning from Gifts checks again even inside the throttle window',
      () async {
        final prizes = _Prizes();
        final cubit = GettingStartedCubit(await _store(), prizes);
        await _observe(cubit);
        expect(cubit.state.done, isNot(contains(SetupStep.prize)));
        expect(prizes.calls, hasLength(1));

        prizes.withPrize.add('aziz');
        await cubit.refreshPrizes(const ['aziz']);
        expect(cubit.state.done, contains(SetupStep.prize));
        expect(prizes.calls, hasLength(2));
      },
    );

    test('a family that already did everything never sees the card', () async {
      final store = await _store();
      final cubit = GettingStartedCubit(store, _Prizes(withPrize: {'aziz'}));
      await _observe(
        cubit,
        phone: true,
        task: true,
        limit: true,
        appLockEnabled: true,
      );

      expect(cubit.state.hidden, isTrue);
      expect(store.isHidden('fam'), isTrue);
    });

    test(
      'the app-lock PIN is required before the checklist can hide',
      () async {
        final store = await _store();
        final cubit = GettingStartedCubit(store, _Prizes(withPrize: {'aziz'}));
        await _observe(cubit, phone: true, task: true, limit: true);

        expect(cubit.state.hidden, isFalse);
        expect(cubit.state.complete, isFalse);
        expect(cubit.state.next, SetupStep.appLock);
        await cubit.hide();
        expect(cubit.state.hidden, isFalse);
        expect(store.isHidden('fam'), isFalse);

        await _observe(
          cubit,
          phone: true,
          task: true,
          limit: true,
          appLockEnabled: true,
        );
        expect(cubit.state.complete, isTrue);
        await cubit.hide();
        expect(cubit.state.hidden, isTrue);
      },
    );

    test('turning the PIN off opens the step again', () async {
      final store = await _store();
      await store.hide('fam');
      await store.saveDone('fam', {
        'child',
        'phone',
        'task',
        'limit',
        'prize',
        'appLock',
      });
      final cubit = GettingStartedCubit(store, _Prizes());
      await _observe(
        cubit,
        phone: true,
        task: true,
        limit: true,
        appLockEnabled: false,
      );

      expect(cubit.state.hidden, isFalse);
      expect(cubit.state.done, isNot(contains(SetupStep.appLock)));
      expect(cubit.state.next, SetupStep.appLock);
    });

    test('finishing the last step shows the cheer, Done hides it', () async {
      final store = await _store();
      final prizes = _Prizes();
      final cubit = GettingStartedCubit(store, prizes);
      await _observe(cubit, phone: true, task: true);
      expect(cubit.state.hidden, isFalse);

      prizes.withPrize.add('aziz');
      final done = GettingStartedCubit(store, prizes);
      await _observe(
        done,
        phone: true,
        task: true,
        limit: true,
        appLockEnabled: true,
      );
      expect(done.state.complete, isTrue);
      expect(done.state.hidden, isFalse);

      await done.hide();
      expect(done.state.hidden, isTrue);
      expect(store.isHidden('fam'), isTrue);
    });
  });

  testWidgets('adding a gift in Limits ticks the Today checklist on return', (
    tester,
  ) async {
    final prizes = _Prizes();
    final cubit = GettingStartedCubit(await _store(), prizes);
    final home = ParentHomeCubit();
    addTearDown(cubit.close);
    addTearDown(home.close);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider.value(value: cubit),
          BlocProvider.value(value: home),
        ],
        child: _app(
          const GettingStartedHost(
            familyId: 'fam',
            children: [
              ChildSummaryModel(
                id: 'aziz',
                nickname: 'Aziz',
                age: 9,
                coinsBalance: 0,
                level: 1,
              ),
            ],
            selectedChildId: 'aziz',
            hasTask: false,
            hasLimit: false,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('1 of 6'), findsOneWidget);

    home.selectTab(2);
    await tester.pump();
    prizes.withPrize.add('aziz');
    home.selectTab(0);
    await tester.pumpAndSettle();

    expect(find.text('2 of 6'), findsOneWidget);
    expect(cubit.state.done, contains(SetupStep.prize));
  });

  group('GettingStartedCard', () {
    testWidgets('shows the count, Fini on the next step, and opens it', (
      tester,
    ) async {
      final opened = <SetupStep>[];
      await tester.pumpWidget(
        _app(
          GettingStartedCard(
            state: const GettingStarted(
              familyId: 'fam',
              done: {SetupStep.child, SetupStep.task},
              hidden: false,
            ),
            kidName: 'Aziz',
            onOpen: opened.add,
            onHide: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Getting started'), findsOneWidget);
      expect(find.text('2 of 6'), findsOneWidget);
      expect(find.text("Now let's connect Aziz's phone."), findsOneWidget);
      expect(find.byIcon(Icons.close_rounded), findsNothing);

      await tester.tap(find.text('Add a gift'));
      expect(opened, [SetupStep.prize]);
      // A ticked row goes nowhere.
      await tester.tap(find.text('Create a task'));
      expect(opened, [SetupStep.prize]);
    });

    testWidgets('the close button waits until the PIN is set', (tester) async {
      await tester.pumpWidget(
        _app(
          GettingStartedCard(
            state: const GettingStarted(
              familyId: 'fam',
              done: {SetupStep.child, SetupStep.appLock},
              hidden: false,
            ),
            kidName: 'Aziz',
            onOpen: (_) {},
            onHide: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      expect(find.text('Set an app lock PIN'), findsOneWidget);
    });

    testWidgets('all six steps swap the list for Done', (tester) async {
      var hidden = false;
      await tester.pumpWidget(
        _app(
          GettingStartedCard(
            state: GettingStarted(
              familyId: 'fam',
              done: SetupStep.values.toSet(),
              hidden: false,
            ),
            kidName: 'Aziz',
            onOpen: (_) {},
            onHide: () => hidden = true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('All set! Great start.'), findsOneWidget);
      expect(find.text('Add a gift'), findsNothing);
      expect(find.text('Set an app lock PIN'), findsNothing);
      await tester.tap(find.text('Done'));
      expect(hidden, isTrue);
    });
  });

  group('KidSetup', () {
    var confirmed = 0;
    var skipped = 0;
    Future<List<KidPermission>> pump(
      WidgetTester tester,
      AppBlockState state,
    ) async {
      final asked = <KidPermission>[];
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [S.delegate],
          supportedLocales: S.delegate.supportedLocales,
          locale: const Locale('en'),
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: KidSetup(
              state: state,
              onRequest: asked.add,
              onCheck: () {},
              onBattery: () {},
              onAutostartDone: () => confirmed++,
              onSkipBattery: () => skipped++,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return asked;
    }

    testWidgets('the bar fills in order and matches the number', (
      tester,
    ) async {
      // Location itself is often on before its step comes up.
      await pump(
        tester,
        const AppBlockState(
          status: AppBlockStatus.needsPermissions,
          hasUsageAccess: true,
          hasOverlayPermission: true,
          hasDeviceAdmin: true,
          locationSharing: true,
          hasLocationPermission: false,
          hasBackgroundLocation: false,
          locationEnabled: true,
        ),
      );

      expect(find.text('5 of 6'), findsOneWidget);
      expect(
        tester
            .widgetList<DsProgressBar>(find.byType(DsProgressBar))
            .map((bar) => bar.progress),
        [1, 1, 1, 1, 0.35, 0],
      );
    });

    testWidgets('one permission at a time, in order', (tester) async {
      var asked = await pump(
        tester,
        const AppBlockState(
          status: AppBlockStatus.needsPermissions,
          asksBattery: true,
        ),
      );
      expect(find.text('1 of 4'), findsOneWidget);
      expect(find.text('Usage Access'), findsOneWidget);
      expect(find.text('Display over other apps'), findsNothing);
      await tester.tap(find.text('Take me there'));
      expect(asked, [KidPermission.usage]);

      asked = await pump(
        tester,
        const AppBlockState(
          status: AppBlockStatus.needsPermissions,
          asksBattery: true,
          hasUsageAccess: true,
          hasOverlayPermission: true,
        ),
      );
      expect(find.text('3 of 4'), findsOneWidget);
      expect(find.text('Prevent uninstall'), findsOneWidget);
      await tester.tap(find.text('Take me there'));
      expect(asked, [KidPermission.admin]);

      asked = await pump(
        tester,
        const AppBlockState(
          status: AppBlockStatus.needsPermissions,
          asksBattery: true,
          hasUsageAccess: true,
          hasOverlayPermission: true,
          hasDeviceAdmin: true,
        ),
      );
      expect(find.text('4 of 4'), findsOneWidget);
      expect(find.text('Keep Safini running'), findsOneWidget);
      await tester.tap(find.text('Take me there'));
      expect(asked, [KidPermission.battery]);
    });

    testWidgets('Android 14 and below keep the original three steps', (
      tester,
    ) async {
      await pump(
        tester,
        const AppBlockState(
          status: AppBlockStatus.needsPermissions,
          hasUsageAccess: true,
          hasOverlayPermission: true,
        ),
      );
      expect(find.text('3 of 3'), findsOneWidget);
      expect(find.text('Keep Safini running'), findsNothing);
    });

    testWidgets('autostart shows on brands with the switch, child confirms', (
      tester,
    ) async {
      const state = AppBlockState(
        status: AppBlockStatus.needsPermissions,
        asksBattery: true,
        hasUsageAccess: true,
        hasOverlayPermission: true,
        hasDeviceAdmin: true,
        hasBatteryExemption: true,
        needsAutostart: true,
      );
      var asked = await pump(tester, state);
      expect(find.text('5 of 5'), findsOneWidget);
      expect(find.text('Turn on autostart'), findsOneWidget);
      await tester.tap(find.text('Take me there'));
      expect(asked, [KidPermission.autostart]);
      await tester.tap(find.text("Done, it's on"));
      expect(confirmed, 1);
    });

    testWidgets('location steps show only once a parent turned sharing on', (
      tester,
    ) async {
      const done = AppBlockState(
        status: AppBlockStatus.needsPermissions,
        hasUsageAccess: true,
        hasOverlayPermission: true,
        hasDeviceAdmin: true,
      );
      await pump(tester, done);
      expect(find.text('Share location'), findsNothing);

      var asked = await pump(tester, done.copyWith(locationSharing: true));
      expect(find.text('4 of 6'), findsOneWidget);
      expect(find.text('Share location'), findsOneWidget);
      expect(
        find.text(
          "Safini collects this phone's location and shares it with your "
          'parent, so they can see where you are, even when Safini is closed '
          'or not in use.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('Take me there'));
      expect(asked, [KidPermission.location]);

      asked = await pump(
        tester,
        done.copyWith(locationSharing: true, hasLocationPermission: true),
      );
      expect(find.text('Location all the time'), findsOneWidget);
      await tester.tap(find.text('Take me there'));
      expect(asked, [KidPermission.backgroundLocation]);

      asked = await pump(
        tester,
        done.copyWith(
          locationSharing: true,
          hasLocationPermission: true,
          hasBackgroundLocation: true,
        ),
      );
      expect(find.text('6 of 6'), findsOneWidget);
      expect(find.text('Turn on location'), findsOneWidget);
      await tester.tap(find.text('Take me there'));
      expect(asked, [KidPermission.locationOn]);
    });

    testWidgets('battery offers a skip only after one try', (tester) async {
      const state = AppBlockState(
        status: AppBlockStatus.needsPermissions,
        asksBattery: true,
        hasUsageAccess: true,
        hasOverlayPermission: true,
        hasDeviceAdmin: true,
      );
      await pump(tester, state);
      expect(find.text('Skip for now'), findsNothing);
      await pump(tester, state.copyWith(batteryAsked: true));
      await tester.tap(find.text('Skip for now'));
      expect(skipped, 1);
    });

    testWidgets('all granted but not connected offers a retry only', (
      tester,
    ) async {
      await pump(
        tester,
        const AppBlockState(
          status: AppBlockStatus.error,
          hasUsageAccess: true,
          hasOverlayPermission: true,
          hasDeviceAdmin: true,
          hasBatteryExemption: true,
        ),
      );
      expect(find.text('Take me there'), findsNothing);
      expect(find.text('Check and connect'), findsOneWidget);
      expect(
        find.text(
          'Could not connect app limits. Check the connection and try again.',
        ),
        findsOneWidget,
      );
    });
  });

  group('KidHello', () {
    testWidgets('greets a kid once per account', (tester) async {
      final store = await _store();
      Future<void> open() async {
        await tester.pumpWidget(
          _app(
            KidHello(
              userId: 'kid-1',
              store: store,
              child: const SizedBox(height: 10),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      await open();
      expect(find.text("Hi! I'm Fini."), findsOneWidget);
      expect(
        find.text('Your parent can see which apps you use'),
        findsOneWidget,
      );
      await tester.tap(find.text("Let's go"));
      await tester.pumpAndSettle();

      await tester.pumpWidget(const SizedBox());
      await open();
      expect(find.text("Hi! I'm Fini."), findsNothing);
    });
  });

  testWidgets('a sheet keeps its last button above the Android nav bar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2424);
    tester.view.devicePixelRatio = 2.625;
    tester.view.padding = const FakeViewPadding(bottom: 48 * 2.625);
    tester.view.viewPadding = const FakeViewPadding(bottom: 48 * 2.625);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showKidHello(context),
            child: const Text('hi'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('hi'));
    await tester.pumpAndSettle();

    final screen =
        tester.view.physicalSize.height / tester.view.devicePixelRatio;
    final button = tester.getRect(find.byKey(const ValueKey('kid-hello-go')));
    expect(button.bottom, lessThanOrEqualTo(screen - 48));
  });
}
