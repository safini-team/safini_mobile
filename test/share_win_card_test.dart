import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/share_win/win.dart';
import 'package:safini/features/share_win/win_card.dart';

/// Set `--dart-define=WIN_CARD_OUT=<dir>` to write every card as a PNG, drawn
/// with a real font when one of the [_fontPaths] exists. Without it the test
/// only checks that no card overflows in any language.
const _out = String.fromEnvironment('WIN_CARD_OUT');

const _fontPaths = [
  'C:/Windows/Fonts/segoeui.ttf',
  'C:/Windows/Fonts/seguisb.ttf',
  'C:/Windows/Fonts/segoeuib.ttf',
  'C:/Windows/Fonts/seguibl.ttf',
  '/usr/share/fonts/truetype/noto/NotoSans-Regular.ttf',
  '/usr/share/fonts/truetype/noto/NotoSans-Bold.ttf',
];

Future<bool> _loadFont() async {
  final loader = FontLoader('CardFont');
  var any = false;
  for (final path in _fontPaths) {
    final file = File(path);
    if (!file.existsSync()) continue;
    final bytes = await file.readAsBytes();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
    any = true;
  }
  if (any) await loader.load();
  final emoji = File('C:/Windows/Fonts/seguiemj.ttf');
  if (emoji.existsSync()) {
    final bytes = await emoji.readAsBytes();
    await (FontLoader(
      'CardEmoji',
    )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
  }
  return any;
}

Win _win(WinKind kind, {String name = 'Ali'}) => switch (kind) {
  WinKind.streak => Win(
    kind: kind,
    childId: 'c1',
    childName: name,
    count: 7,
    key: 'streak.c1.7',
  ),
  WinKind.firstTask => Win(
    kind: kind,
    childId: 'c1',
    childName: name,
    count: 1,
    key: 'first.c1',
  ),
  WinKind.week => Win(
    kind: kind,
    childId: 'c1',
    childName: name,
    count: 12,
    coins: 340,
    key: 'week.c1.2026-11-15',
  ),
};

Widget _host(Widget card, Locale locale, {String? font}) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: ThemeData(
    fontFamily: font,
    fontFamilyFallback: font == null ? null : const ['CardEmoji'],
  ),
  locale: locale,
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: Scaffold(
    body: Align(
      alignment: Alignment.topLeft,
      child: RepaintBoundary(child: card),
    ),
  ),
);

Future<void> _precache(WidgetTester tester) => tester.runAsync(() async {
  for (final element in find.byType(Image).evaluate()) {
    await precacheImage((element.widget as Image).image, element);
  }
});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a win always gets the same layout', () {
    final win = _win(WinKind.streak);
    expect(WinCardLayout.of(win), WinCardLayout.of(_win(WinKind.streak)));
  });

  test('wins spread over all three layouts', () {
    final seen = {
      for (var days = 0; days < 30; days++)
        WinCardLayout.of(
          Win(
            kind: WinKind.streak,
            childId: 'child-$days',
            childName: 'A',
            count: 7,
            key: 'streak.child-$days.7',
          ),
        ),
    };
    expect(seen, WinCardLayout.values.toSet());
  });

  for (final locale in S.delegate.supportedLocales) {
    testWidgets('no card overflows in ${locale.languageCode}', (tester) async {
      tester.view
        ..physicalSize = const Size(winCardSide, winCardSide) * 3
        ..devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      for (final kind in WinKind.values) {
        for (final layout in WinCardLayout.values) {
          for (final name in ['Ali', 'Alexandra-Margarita']) {
            await tester.pumpWidget(
              _host(
                WinCard(
                  win: _win(kind, name: name),
                  layout: layout,
                ),
                locale,
              ),
            );
            await tester.pump();
            expect(tester.takeException(), isNull, reason: '$kind $layout');
          }
        }
      }
    });
  }

  testWidgets('hides the name when asked', (tester) async {
    await tester.pumpWidget(
      _host(
        WinCard(
          win: _win(WinKind.streak),
          showName: false,
          layout: WinCardLayout.side,
        ),
        const Locale('en'),
      ),
    );
    expect(find.text('ALI'), findsNothing);
    expect(find.text('7'), findsOneWidget);
    expect(find.text('days in a row'), findsOneWidget);
  });

  testWidgets('says the coins of the week', (tester) async {
    await tester.pumpWidget(
      _host(
        WinCard(win: _win(WinKind.week), layout: WinCardLayout.row),
        const Locale('ru'),
      ),
    );
    expect(find.text('12'), findsOneWidget);
    expect(find.text('заданий за неделю'), findsOneWidget);
    expect(find.text('Заработано 340 монет ✨'), findsOneWidget);
  });

  testWidgets('writes card previews', (tester) async {
    final loaded = await tester.runAsync(_loadFont) ?? false;
    final font = loaded ? 'CardFont' : null;
    tester.view
      ..physicalSize = const Size(winCardSide, winCardSide) * 3
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.runAsync(() => Directory(_out).create(recursive: true));
    for (final lang in ['en', 'ru']) {
      for (final kind in WinKind.values) {
        for (final layout in WinCardLayout.values) {
          await tester.pumpWidget(
            _host(
              WinCard(win: _win(kind), layout: layout),
              Locale(lang),
              font: font,
            ),
          );
          await _precache(tester);
          await tester.pump();
          await tester.runAsync(() async {
            final boundary = tester.renderObject<RenderRepaintBoundary>(
              find.byType(RepaintBoundary).last,
            );
            final image = await boundary.toImage(pixelRatio: 3);
            final png = await image.toByteData(format: ui.ImageByteFormat.png);
            await File(
              '$_out/$lang-${kind.name}-${layout.name}.png',
            ).writeAsBytes(png!.buffer.asUint8List());
          });
        }
      }
    }
  }, skip: _out.isEmpty);
}
