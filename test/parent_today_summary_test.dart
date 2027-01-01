import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';

void main() {
  // Fini on the screen time card never stops moving, and pumpAndSettle waits
  // for stillness.
  setUp(
    () => TestWidgetsFlutterBinding.ensureInitialized()
        .platformDispatcher
        .accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      disableAnimations: true,
    ),
  );
  tearDown(
    () => TestWidgetsFlutterBinding.instance.platformDispatcher
        .clearAccessibilityFeaturesTestValue(),
  );

  testWidgets('Today relies on the selector for identity and brands coins', (
    tester,
  ) async {
    const data = ParentTodayData(
      kids: [TodayKid(id: 'c1', name: 'Amir', color: Color(0xFF1A5C4A))],
      selectedIndex: 0,
      kidName: 'Amir',
      usedMinutes: 10,
      deviceMinutes: 95,
      limitMinutes: 240,
      remainingMinutes: 230,
      topApp: 'Roblox',
      tasksDone: 0,
      tasksTotal: 2,
      coins: 100,
      streakDays: 2,
      reviews: [],
      apps: [],
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        home: ParentTodayView(
          data: data,
          onSelectKid: (_) {},
          onOpenSettings: () {},
          onOpenReview: (_) {},
          onApproveReview: (_) {},
          onOpenLimits: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Amir'), findsOneWidget);
    // The big number is every app, the limit line only what it counted.
    expect(find.text('1 h 35 m'), findsOneWidget);
    expect(find.text('10 m of 4 h'), findsOneWidget);
    expect(find.text('3 h 50 m left'), findsOneWidget);
    expect(find.textContaining('Amir has'), findsNothing);
    expect(find.byType(DsCoinToken), findsOneWidget);
  });
}
