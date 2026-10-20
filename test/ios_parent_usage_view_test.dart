import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';

Widget host({required bool available, String? reason}) => MaterialApp(
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: ParentTodayView(
    data: ParentTodayData(
      iosUsageReport: true,
      usageUnavailableReason: reason,
      usageAvailable: available,
      kids: const [],
      selectedIndex: 0,
      kidName: 'QA',
      usedMinutes: available ? 13 : 999,
      limitMinutes: 30,
      topApp: 'YouTube',
      tasksDone: 0,
      tasksTotal: 0,
      coins: 100,
      reviews: const [],
      apps: available
          ? const [
              TodayApp(
                name: 'YouTube',
                emoji: '📺',
                usedMinutes: 13,
                limitMinutes: 30,
              ),
            ]
          : const [],
      usageReportedAt: available ? DateTime(2026, 10, 21, 1) : null,
    ),
    onSelectKid: (_) {},
    onOpenSettings: () {},
    onOpenReview: (_) {},
    onApproveReview: (_) {},
    onOpenLimits: () {},
  ),
);

void main() {
  testWidgets(
    'parent explains unavailable iPhone usage without inventing zero',
    (tester) async {
      await tester.pumpWidget(host(available: false));
      await tester.pumpAndSettle();
      expect(find.text('Usage isn’t shared'), findsOneWidget);
      expect(
        find.textContaining('enable app activity sharing'),
        findsOneWidget,
      );
      expect(find.text('0 m'), findsNothing);
      expect(find.textContaining('999'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'enabled sharing waits for a report without asking to enable again',
    (tester) async {
      await tester.pumpWidget(host(available: false, reason: 'not_synced'));
      await tester.pumpAndSettle();
      expect(find.text('Waiting for the iPhone'), findsOneWidget);
      expect(find.text('Usage isn’t shared'), findsNothing);
      expect(find.textContaining('no report has arrived'), findsOneWidget);
    },
  );
  testWidgets(
    'parent shows authorized app minutes and source freshness separately from budget',
    (tester) async {
      await tester.pumpWidget(host(available: true));
      await tester.pumpAndSettle();
      expect(find.text('REPORTED APP USE'), findsOneWidget);
      expect(find.text('13 m'), findsOneWidget);
      expect(find.text('Managed-app daily budget: 30 m'), findsOneWidget);
      expect(find.textContaining('Last updated at'), findsOneWidget);
      expect(find.text('17 m left'), findsNothing);
      await tester.scrollUntilVisible(find.text('YouTube'), 300);
      expect(find.text('YouTube'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
