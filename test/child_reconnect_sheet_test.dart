import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/parent/presentation/screens/family/parent_family_view.dart';
import 'package:safini/features/parent/presentation/widgets/family/family_sheets.dart';

/// SAF-191: "Re-connect with a code" is offered for a paired child. The API
/// now issues that code and moves the profile to whichever phone claims it,
/// so the sheet has to say so before the parent hands the code over.
FamilyChildCard _card({required bool paired}) => FamilyChildCard(
  id: 'aziz',
  name: 'Aziz',
  age: 10,
  color: Colors.teal,
  level: 1,
  coins: 210,
  paired: paired,
);

Future<void> _openSheet(
  WidgetTester tester,
  FamilyChildCard card, {
  bool freshCode = false,
  bool showCode = true,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: const [S.delegate],
      supportedLocales: S.delegate.supportedLocales,
      locale: const Locale('en'),
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => showChildSheet(
              context,
              child: card,
              onCreateCode: () async => (code: 'K7PQ', error: null),
              freshCode: freshCode,
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  if (freshCode || !showCode) return;
  await tester.tap(find.text('Re-connect with a code'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a paired child\'s code says the profile moves over', (
    tester,
  ) async {
    await _openSheet(tester, _card(paired: true));
    expect(find.text('K7PQ'), findsOneWidget);
    expect(
      find.textContaining('Coins, tasks and history move'),
      findsOneWidget,
    );
  });

  testWidgets('a child not paired yet gets the plain instruction', (
    tester,
  ) async {
    await _openSheet(tester, _card(paired: false));
    expect(find.textContaining('Coins, tasks and history move'), findsNothing);
    expect(find.textContaining("Type it on Aziz's phone"), findsOneWidget);
  });

  testWidgets('a code for a kid not paired yet can be sent to their phone', (
    tester,
  ) async {
    await _openSheet(tester, _card(paired: false));
    expect(find.text("Send to Aziz's phone"), findsOneWidget);
  });

  testWidgets('a kid not connected yet can be sent the link straight away', (
    tester,
  ) async {
    await _openSheet(tester, _card(paired: false), showCode: false);
    // Offered before any code is on screen.
    expect(find.text('K7PQ'), findsNothing);
    expect(find.text("Send to Aziz's phone"), findsOneWidget);

    // One tap makes the code and goes on to share it.
    await tester.tap(find.text("Send to Aziz's phone"));
    await tester.pumpAndSettle();
    expect(find.text('K7PQ'), findsOneWidget);
    expect(find.text("Send to Aziz's phone"), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
  });

  testWidgets('a paired child\'s code is not offered for sending', (
    tester,
  ) async {
    await _openSheet(tester, _card(paired: true));
    expect(find.text("Send to Aziz's phone"), findsNothing);
  });

  testWidgets('a setup reminder tap opens with a fresh code already shown', (
    tester,
  ) async {
    await _openSheet(tester, _card(paired: false), freshCode: true);
    expect(find.text('K7PQ'), findsOneWidget);
    expect(find.text('Re-connect with a code'), findsNothing);
  });

  testWidgets('an invite code for another parent can be shared as a link', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        supportedLocales: S.delegate.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showParentSheet(
                context,
                parent: const FamilyParentRow(
                  id: 'p1',
                  name: 'Dilnoza',
                  subtitle: 'You',
                  color: Colors.teal,
                  isYou: true,
                ),
                role: 'Owner',
                since: 'Mar 2026',
                onCreateCode: () async => 'PRNT',
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    // Nothing to share until there is a code.
    expect(find.text('Share invite link'), findsNothing);

    await tester.tap(find.text('Create an invite code'));
    await tester.pumpAndSettle();
    expect(find.text('PRNT'), findsOneWidget);
    expect(find.text('Share invite link'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
  });
}
