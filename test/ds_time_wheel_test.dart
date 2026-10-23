import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';

void main() {
  Future<TimeOfDay? Function()> open(
    WidgetTester tester,
    TimeOfDay initial,
  ) async {
    TimeOfDay? picked;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async => picked = await showDsTimeWheel(
                context: context,
                initial: initial,
              ),
              child: const Text('pick'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('pick'));
    await tester.pumpAndSettle();
    return () => picked;
  }

  testWidgets('24 hours and minutes in tens, no clock dial', (tester) async {
    await open(tester, const TimeOfDay(hour: 21, minute: 30));
    expect(find.byType(TimePickerDialog), findsNothing);
    expect(find.byKey(const ValueKey('timeWheel.hour')), findsOneWidget);
    Finder on(String wheel, String text) => find.descendant(
      of: find.byKey(ValueKey('timeWheel.$wheel')),
      matching: find.text(text),
    );
    expect(on('hour', '21'), findsOneWidget);
    expect(on('minute', '30'), findsOneWidget);
    expect(on('minute', '45'), findsNothing);
  });

  testWidgets('saves what the wheels show', (tester) async {
    final picked = await open(tester, const TimeOfDay(hour: 21, minute: 30));
    await tester.drag(
      find.byKey(const ValueKey('timeWheel.hour')),
      const Offset(0, -44),
    );
    await tester.pumpAndSettle();
    await tester.drag(
      find.byKey(const ValueKey('timeWheel.minute')),
      const Offset(0, -88),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('timeWheel.done')));
    await tester.pumpAndSettle();
    expect(picked(), const TimeOfDay(hour: 22, minute: 50));
  });

  testWidgets('hours loop past midnight and odd minutes round', (tester) async {
    final picked = await open(tester, const TimeOfDay(hour: 23, minute: 47));
    await tester.drag(
      find.byKey(const ValueKey('timeWheel.hour')),
      const Offset(0, -44),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('timeWheel.done')));
    await tester.pumpAndSettle();
    expect(picked(), const TimeOfDay(hour: 0, minute: 50));
  });
}
