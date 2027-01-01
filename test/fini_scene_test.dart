import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/fini_scene.dart';
import 'package:safini/features/models/domain/models/phone_status.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';

Widget _scene(FiniMood mood, {bool seen = true, bool still = false}) =>
    MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: still),
        child: TickerMode(
          enabled: seen,
          child: Center(child: FiniScene(mood: mood)),
        ),
      ),
    );

Finder _art(String name) => find.byWidgetPredicate(
  (widget) =>
      widget is Image &&
      widget.image is AssetImage &&
      (widget.image as AssetImage).assetName == 'assets/mascot/$name.png',
);

/// Lets the pictures of the walk load; only then Fini sets off.
Future<void> _load(WidgetTester tester) => tester.runAsync(
  () => Future<void>.delayed(const Duration(milliseconds: 600)),
);

Future<void> _run(WidgetTester tester, int ms) async {
  for (var i = 0; i < ms; i += 50) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Widget _today({String? pausedUntil, QuietReason? quiet, int remaining = 12}) =>
    MaterialApp(
      locale: const Locale('ru'),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: ParentTodayView(
        data: ParentTodayData(
          kids: const [TodayKid(id: 'c', name: 'Umar', color: Colors.green)],
          selectedIndex: 0,
          kidName: 'Umar',
          usedMinutes: 18,
          limitMinutes: 30,
          remainingMinutes: remaining,
          topApp: '',
          tasksDone: 0,
          tasksTotal: 0,
          coins: 0,
          reviews: const [],
          apps: const [],
          quietReason: quiet,
        ),
        pausedUntil: pausedUntil,
        onSelectKid: (_) {},
        onOpenSettings: () {},
        onOpenReview: (_) {},
        onApproveReview: (_) {},
        onOpenLimits: () {},
      ),
    );

FiniMood _mood(WidgetTester tester) =>
    tester.widget<FiniScene>(find.byType(FiniScene)).mood;

void main() {
  setUp(() => FiniScene.greeted = false);

  testWidgets('walks in, hops and sits down, once per app start', (
    tester,
  ) async {
    await tester.pumpWidget(_scene(FiniMood.relax));
    await _load(tester);
    await _run(tester, 500);
    expect(_art('fini-walk-body'), findsOneWidget);
    expect(_art('fini-relax-body'), findsNothing);
    await _run(tester, 800);
    expect(_art('fini-jump'), findsOneWidget);
    await _run(tester, 900);
    expect(_art('fini-relax-body'), findsOneWidget);
    expect(_art('fini-chair'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(_scene(FiniMood.relax));
    await _run(tester, 100);
    expect(_art('fini-walk-body'), findsNothing);
    expect(_art('fini-relax-body'), findsOneWidget);
  });

  testWidgets('waits for the PIN screen to go before walking in', (
    tester,
  ) async {
    await tester.pumpWidget(_scene(FiniMood.relax, seen: false));
    await _run(tester, 3000);
    expect(FiniScene.greeted, isFalse);
    expect(_art('fini-relax-body'), findsNothing);

    await tester.pumpWidget(_scene(FiniMood.relax));
    await _load(tester);
    await _run(tester, 400);
    expect(_art('fini-walk-body'), findsOneWidget);
    await _run(tester, 1900);
    expect(_art('fini-relax-body'), findsOneWidget);
  });

  testWidgets('falls asleep on a pause and hops back after it', (tester) async {
    FiniScene.greeted = true;
    await tester.pumpWidget(_scene(FiniMood.relax));
    await tester.pumpWidget(_scene(FiniMood.asleep));
    await _run(tester, 1300);
    expect(_art('fini-sleep-body'), findsOneWidget);
    expect(_art('fini-moon'), findsOneWidget);
    expect(_art('fini-sun'), findsNothing);
    expect(_art('fini-chair'), findsNothing);

    await tester.pumpWidget(_scene(FiniMood.relax));
    await _run(tester, 500);
    expect(_art('fini-jump'), findsOneWidget);
    await _run(tester, 800);
    expect(_art('fini-relax-body'), findsOneWidget);
    expect(_art('fini-moon'), findsNothing);
  });

  testWidgets('a pause that loads while Fini walks in puts it to sleep', (
    tester,
  ) async {
    await tester.pumpWidget(_scene(FiniMood.relax));
    await _load(tester);
    await _run(tester, 400);
    await tester.pumpWidget(_scene(FiniMood.asleep));
    await _run(tester, 1900);
    expect(_art('fini-sleep-body'), findsOneWidget);
    expect(_art('fini-chair'), findsNothing);
  });

  testWidgets('sits still with reduced motion', (tester) async {
    await tester.pumpWidget(_scene(FiniMood.relax, still: true));
    await tester.pumpAndSettle();
    expect(_art('fini-relax-body'), findsOneWidget);
    await tester.pumpWidget(_scene(FiniMood.asleep, still: true));
    await tester.pumpAndSettle();
    expect(_art('fini-sleep-body'), findsOneWidget);
  });

  testWidgets('the card turns to night while the phone is paused', (
    tester,
  ) async {
    FiniScene.greeted = true;
    await tester.pumpWidget(_today());
    await _run(tester, 100);
    expect(find.text('Экранное время'), findsOneWidget);
    expect(_mood(tester), FiniMood.relax);

    await tester.pumpWidget(_today(pausedUntil: '21:31'));
    await _run(tester, 150);
    expect(_art('fini-relax-body'), findsOneWidget);
    await _run(tester, 1200);
    expect(find.text('Пауза до 21:31'), findsOneWidget);
    expect(find.text('Экранное время'), findsNothing);
    expect(find.textContaining('Звонки и сообщения работают'), findsOneWidget);
    expect(find.text('18 м'), findsOneWidget);
    expect(_mood(tester), FiniMood.asleep);
  });

  testWidgets('Fini shows what is going on with the phone', (tester) async {
    FiniScene.greeted = true;
    await tester.pumpWidget(_today(remaining: 0));
    expect(_mood(tester), FiniMood.waiting);
    await tester.pumpWidget(_today(quiet: QuietReason.lostContact));
    expect(_mood(tester), FiniMood.lost);
    await tester.pumpWidget(_today(quiet: QuietReason.notUsed));
    expect(_mood(tester), FiniMood.relax);
    await tester.pumpWidget(
      _today(quiet: QuietReason.lostContact, pausedUntil: '21:31'),
    );
    expect(_mood(tester), FiniMood.asleep);
    await _run(tester, 1300);
  });
}
