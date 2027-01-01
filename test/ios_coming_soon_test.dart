import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/design_preview_data.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';

Widget _host(Widget child, {String lang = 'en'}) => MaterialApp(
  theme: AppTheme.light,
  locale: Locale(lang),
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: child,
);

ParentTodayData _today({required bool usageAvailable}) => ParentTodayData(
  usageAvailable: usageAvailable,
  kids: SampleData.kids,
  selectedIndex: 0,
  kidName: 'Mark',
  usedMinutes: 0,
  limitMinutes: null,
  topApp: '',
  tasksDone: 1,
  tasksTotal: 4,
  coins: 100,
  streakDays: 1,
  apps: const [],
  reviews: const [],
);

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

  for (final lang in ['en', 'ru', 'uz', 'ky', 'kk']) {
    testWidgets('an iPhone kid gets usage-coming-soon and a limits button '
        '($lang)', (tester) async {
      tester.view
        ..physicalSize = const Size(402, 874) * 3
        ..devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      var opened = 0;
      await tester.pumpWidget(
        _host(
          ParentTodayView(
            data: _today(usageAvailable: false),
            onSelectKid: (_) {},
            onOpenSettings: () {},
            onOpenReview: (_) {},
            onApproveReview: (_) {},
            onOpenLimits: () => opened++,
          ),
          lang: lang,
        ),
      );
      await tester.pump();
      final card = find.byKey(const ValueKey('today-ios-usage-soon'));
      await tester.scrollUntilVisible(
        card,
        200,
        scrollable: find
            .byWidgetPredicate(
              (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
            )
            .first,
      );
      expect(card, findsOneWidget);
      expect(tester.takeException(), isNull);
      final s = await S.load(Locale(lang));
      final button = find.descendant(
        of: card,
        matching: find.text(s.iosSetAppLimits),
      );
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(opened, 1);
    });
  }

  testWidgets('an Android kid with usage gets no coming-soon card', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        ParentTodayView(
          data: _today(usageAvailable: true),
          onSelectKid: (_) {},
          onOpenSettings: () {},
          onOpenReview: (_) {},
          onApproveReview: (_) {},
          onOpenLimits: () {},
        ),
      ),
    );
    await tester.pump();
    expect(find.byKey(const ValueKey('today-ios-usage-soon')), findsNothing);
  });
}
