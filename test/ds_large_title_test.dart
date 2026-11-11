import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/utils/widgets/ds/ds_screen.dart';

Future<void> _pump(
  WidgetTester tester, {
  required double width,
  required String title,
  double textScale = 1,
}) async {
  tester.view.physicalSize = Size(width, 700);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(
          size: Size(width, 700),
          textScaler: TextScaler.linear(textScale),
        ),
        child: Scaffold(
          body: DsLargeTitle(
            title: title,
            eyebrow: 'Good afternoon, have a great day today',
            leading: const SizedBox(width: 54, height: 54),
            trailing: const SizedBox(width: 160, height: 38),
          ),
        ),
      ),
    ),
  );
}

void main() {
  for (final width in [280.0, 320.0, 360.0, 402.0]) {
    testWidgets('header fits a $width wide screen', (tester) async {
      await _pump(tester, width: width, title: 'Abdurakhmonjon');
      expect(tester.takeException(), isNull);

      final title = tester.widget<Text>(find.text('Abdurakhmonjon'));
      expect(title.maxLines, lessThanOrEqualTo(2));
      expect(
        tester.getSize(find.byType(DsLargeTitle)).width,
        lessThanOrEqualTo(width),
      );
    });
  }

  testWidgets('a long name shrinks on a small phone, stays 34 on a wide one', (
    tester,
  ) async {
    await _pump(tester, width: 320, title: 'Abdurakhmonjon');
    final small = tester.widget<Text>(find.text('Abdurakhmonjon'));
    expect(small.style!.fontSize, lessThan(34));

    await _pump(tester, width: 800, title: 'Abdurakhmonjon');
    final wide = tester.widget<Text>(find.text('Abdurakhmonjon'));
    expect(wide.style!.fontSize, 34);
    expect(wide.maxLines, 1);
  });

  testWidgets('large system text does not overflow', (tester) async {
    await _pump(tester, width: 320, title: 'Abdurakhmonjon', textScale: 1.6);
    expect(tester.takeException(), isNull);
  });
}
