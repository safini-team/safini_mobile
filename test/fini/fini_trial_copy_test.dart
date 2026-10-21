import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';

void main() {
  testWidgets("Fini's trial board offers 7 days, not 14 (SAF-303)", (
    tester,
  ) async {
    final copy = <String, String>{};
    for (final code in ['en', 'ru', 'uz', 'ky', 'kk']) {
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(code),
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          home: Builder(
            builder: (context) {
              final s = S.of(context);
              copy[code] = '${s.obTrialTitle} ${s.obStartTrial}';
              return const SizedBox();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
    }
    for (final MapEntry(:key, :value) in copy.entries) {
      expect(value, contains('7'), reason: key);
      expect(value, isNot(contains('14')), reason: key);
    }
  });
}
