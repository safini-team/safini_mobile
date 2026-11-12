import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/utils/widgets/ds/ds_screen.dart';

/// The nav-bar action used to sit in a fixed 66pt box, which broke the
/// Russian "Сохранить" over three lines on the avatar screen. It is a pill
/// sized to its label now, on one line in every locale.
void main() {
  Future<void> pumpBar(
    WidgetTester tester, {
    required String back,
    required String title,
    required String action,
    VoidCallback? onAction,
  }) async {
    tester.view.physicalSize = const Size(360, 120);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: DsNavBar.child(
            title: title,
            backLabel: back,
            actionLabel: action,
            onAction: onAction,
          ),
        ),
      ),
    );
  }

  for (final (locale, back, title, action) in const [
    ('ru', 'Я', 'Твой аватар', 'Сохранить'),
    ('kk', 'Мен', 'Сенің аватарың', 'Сақтау'),
    ('ky', 'Мен', 'Сенин аватарың', 'Сактоо'),
    ('uz', 'Men', 'Avataring', 'Saqlash'),
    ('en', 'Me', 'Your avatar', 'Save'),
  ]) {
    testWidgets('$locale: the action stays on one line', (tester) async {
      await pumpBar(tester, back: back, title: title, action: action);

      final label = tester.renderObject<RenderParagraph>(find.text(action));
      expect(label.didExceedMaxLines, isFalse);
      // One line of 14.5pt text is ~18pt tall; a wrap would be 35+.
      expect(label.size.height, lessThan(26));
      expect(tester.takeException(), isNull, reason: 'no overflow');
    });
  }

  testWidgets('tapping the pill runs the action', (tester) async {
    var taps = 0;
    await pumpBar(
      tester,
      back: 'Я',
      title: 'Твой аватар',
      action: 'Сохранить',
      onAction: () => taps++,
    );
    await tester.tap(find.byKey(const ValueKey('ds-nav-action')));
    await tester.pumpAndSettle();
    expect(taps, 1);
  });
}
