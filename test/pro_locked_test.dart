import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/parent/domain/models/screen_time_model.dart';
import 'package:safini/features/subscription/pro_locked_card.dart';

/// A child locked after Safini Pro ended (safini-api pro_locks, October 2026).
void main() {
  test('the lock rides with the screen time; older APIs mean unlocked', () {
    final locked = ScreenTimeModel.fromJson({
      'global_limit_minutes': null,
      'global_used_minutes': 12,
      'pro_locked': true,
    });
    expect(locked.proLocked, isTrue);
    expect(locked.hasCap, isFalse);
    expect(ScreenTimeModel.fromJson({}).proLocked, isFalse);
    expect(ScreenTimeModel.none.proLocked, isFalse);
  });

  testWidgets('the card names the child and says nothing is deleted', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        home: const Scaffold(body: ProLockedCard(childName: 'Mark')),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text("Mark's limits are paused"), findsOneWidget);
    expect(find.textContaining('Nothing is deleted'), findsOneWidget);
  });
}
