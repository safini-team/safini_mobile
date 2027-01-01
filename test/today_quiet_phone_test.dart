import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/design_preview_data.dart';
import 'package:safini/features/models/domain/models/phone_status.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';

final _now = DateTime(2026, 12, 31, 22, 42);

PhoneStatus _status(
  String status, {
  int? minutesAgo,
  Map<String, dynamic> extra = const {},
}) => PhoneStatus.fromJson({
  'status': status,
  'last_seen_at': minutesAgo == null
      ? null
      : _now.subtract(Duration(minutes: minutesAgo)).toUtc().toIso8601String(),
  ...extra,
});

Widget _today(QuietReason? reason, {List<TodayApp> apps = const []}) =>
    MaterialApp(
      theme: AppTheme.light,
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
          kids: SampleData.kids,
          selectedIndex: 0,
          kidName: 'Umar',
          usedMinutes: 0,
          limitMinutes: 30,
          topApp: '',
          tasksDone: 17,
          tasksTotal: 25,
          coins: 330,
          reviews: const [],
          apps: apps,
          quietReason: reason,
          quietSince: DateTime(2026, 12, 29, 14, 20),
        ),
        onSelectKid: (_) {},
        onOpenSettings: () {},
        onOpenReview: (_) {},
        onApproveReview: (_) {},
        onOpenLimits: () {},
      ),
    );

void main() {
  group('the reason', () {
    test('a phone that reports in was simply not used', () {
      expect(_status('active', minutesAgo: 1).reason(_now), QuietReason.notUsed);
    });

    test('a phone asleep for a few minutes is not lost', () {
      expect(
        _status('offline', minutesAgo: 10).reason(_now),
        QuietReason.notUsed,
      );
      expect(
        _status('offline', minutesAgo: 16).reason(_now),
        QuietReason.lostContact,
      );
    });

    test('signed out and never connected say so', () {
      expect(_status('signed_out').reason(_now), QuietReason.signedOut);
      expect(_status('not_configured').reason(_now), QuietReason.notConnected);
    });

    test('a phone that cannot count time is not called unused', () {
      expect(
        _status(
          'attention_required',
          minutesAgo: 1,
          extra: {'usage_access': false},
        ).reason(_now),
        QuietReason.noAccess,
      );
      expect(
        _status(
          'attention_required',
          minutesAgo: 1,
          extra: {'usage_access': true, 'location_enabled': false},
        ).reason(_now),
        QuietReason.notUsed,
      );
    });

    test('an unknown status explains nothing', () {
      expect(_status('something_new').reason(_now), isNull);
      expect(PhoneStatus.fromJson(null).reason(_now), isNull);
    });
  });

  for (final (reason, text) in [
    (QuietReason.notUsed, 'Сегодня Umar ещё не пользовался телефоном'),
    (QuietReason.lostContact, 'Пропала связь с телефоном Umar'),
    (QuietReason.signedOut, 'На телефоне Umar вышли из Safini'),
    (QuietReason.notConnected, 'Телефон Umar не подключён к Safini'),
    (QuietReason.noAccess, 'Safini не видит время на телефоне Umar'),
  ]) {
    testWidgets('Today shows Fini and the reason: ${reason.name}', (
      tester,
    ) async {
      await tester.pumpWidget(_today(reason));
      await tester.pump(const Duration(seconds: 1));

      expect(find.byKey(ValueKey('today-quiet-${reason.name}')), findsOneWidget);
      expect(find.text(text), findsOneWidget);
    });
  }

  testWidgets('no card without a reason, or once there are apps', (
    tester,
  ) async {
    await tester.pumpWidget(_today(null));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Umar ещё'), findsNothing);

    await tester.pumpWidget(
      _today(
        QuietReason.notUsed,
        apps: const [
          TodayApp(name: 'Roblox', emoji: '', usedMinutes: 5, limitMinutes: 0),
        ],
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Umar ещё'), findsNothing);
  });
}
