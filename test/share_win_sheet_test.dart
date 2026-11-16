import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/share/app_share.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/share_win/win.dart';
import 'package:safini/features/share_win/win_share_sheet.dart';

/// `--dart-define=WIN_CARD_OUT=<dir>` also writes the open sheet as a PNG.
const _out = String.fromEnvironment('WIN_CARD_OUT');

const _win = Win(
  kind: WinKind.streak,
  childId: 'c1',
  childName: 'Ali',
  count: 7,
  key: 'streak.c1.7',
);

Future<void> _loadFonts() async {
  Future<void> load(String family, List<String> paths) async {
    final loader = FontLoader(family);
    var any = false;
    for (final path in paths) {
      final file = File(path);
      if (!file.existsSync()) continue;
      loader.addFont(
        Future.value(ByteData.sublistView(file.readAsBytesSync())),
      );
      any = true;
    }
    if (any) await loader.load();
  }

  await load('CardFont', [
    'C:/Windows/Fonts/segoeui.ttf',
    'C:/Windows/Fonts/seguisb.ttf',
    'C:/Windows/Fonts/segoeuib.ttf',
    'C:/Windows/Fonts/seguibl.ttf',
  ]);
  await load('CardEmoji', ['C:/Windows/Fonts/seguiemj.ttf']);
  final root = Platform.environment['FLUTTER_ROOT'] ?? '';
  await load('MaterialIcons', [
    '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  ]);
}

Widget _app(Locale locale, WinSharer share, {bool realFont = false}) =>
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: realFont ? 'CardFont' : null,
        fontFamilyFallback: realFont ? const ['CardEmoji'] : null,
      ),
      locale: locale,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => openWinShare(context, _win, share: share),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

Future<void> _open(WidgetTester tester) async {
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  await tester.runAsync(() async {
    for (final element in find.byType(Image).evaluate()) {
      await precacheImage((element.widget as Image).image, element);
    }
  });
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('shares a 1080 px picture with the app link', (tester) async {
    tester.view
      ..physicalSize = const Size(402, 874) * 3
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Uint8List? sent;
    String? sentText;
    await tester.pumpWidget(
      _app(const Locale('en'), (png, {required String text}) async {
        sent = png;
        sentText = text;
        return ShareOutcome.shared;
      }),
    );
    await _open(tester);
    expect(find.text('Share the win'), findsOneWidget);
    expect(find.text('ALI'), findsOneWidget);

    await tester.runAsync(() async {
      await tester.tap(find.byKey(const ValueKey('win-share')));
      for (var i = 0; i < 50 && sent == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }
    });
    await tester.pumpAndSettle();

    expect(sent, isNotNull);
    final codec = await tester.runAsync(() => ui.instantiateImageCodec(sent!));
    final frame = await tester.runAsync(() => codec!.getNextFrame());
    expect(frame!.image.width, 1080);
    expect(frame.image.height, 1080);
    expect(sentText, contains('safini.fun/get'));
    // The sheet closes once the share sheet opened.
    expect(find.text('Share the win'), findsNothing);
  });

  testWidgets('the switch takes the name off the card', (tester) async {
    tester.view
      ..physicalSize = const Size(402, 874) * 3
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        const Locale('ru'),
        (png, {required String text}) async => ShareOutcome.shared,
      ),
    );
    await _open(tester);
    expect(find.text('Показывать имя'), findsOneWidget);
    expect(find.text('ALI'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('win-share-name')));
    await tester.pump();
    expect(find.text('ALI'), findsNothing);
  });

  testWidgets('says so when the share sheet does not open', (tester) async {
    tester.view
      ..physicalSize = const Size(402, 874) * 3
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    var calls = 0;
    await tester.pumpWidget(
      _app(const Locale('en'), (png, {required String text}) async {
        calls++;
        return ShareOutcome.failed;
      }),
    );
    await _open(tester);
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const ValueKey('win-share')));
      for (var i = 0; i < 50 && calls == 0; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }
    });
    await tester.pump(const Duration(milliseconds: 300));
    expect(calls, 1);
    // Still open, so the parent can try again.
    expect(find.text('Share the win'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('a cancelled share keeps the sheet open, quietly', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(402, 874) * 3
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    var calls = 0;
    await tester.pumpWidget(
      _app(const Locale('en'), (png, {required String text}) async {
        calls++;
        return ShareOutcome.dismissed;
      }),
    );
    await _open(tester);
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const ValueKey('win-share')));
      for (var i = 0; i < 50 && calls == 0; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }
    });
    await tester.pumpAndSettle();
    expect(calls, 1);
    expect(find.text('Share the win'), findsOneWidget);
    expect(find.text('Could not open the share sheet.'), findsNothing);
  });

  testWidgets('writes the sheet preview', (tester) async {
    await tester.runAsync(_loadFonts);
    for (final lang in ['en', 'ru']) {
      tester.view
        ..physicalSize = const Size(402, 874) * 3
        ..devicePixelRatio = 3;
      await tester.pumpWidget(
        RepaintBoundary(
          child: _app(
            Locale(lang),
            (png, {required String text}) async => ShareOutcome.shared,
            realFont: true,
          ),
        ),
      );
      await _open(tester);
      await tester.runAsync(() async {
        final boundary = tester.renderObject<RenderRepaintBoundary>(
          find.byType(RepaintBoundary).first,
        );
        final image = await boundary.toImage(pixelRatio: 3);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        await Directory(_out).create(recursive: true);
        await File(
          '$_out/sheet-$lang.png',
        ).writeAsBytes(png!.buffer.asUint8List());
      });
    }
    tester.view.reset();
  }, skip: _out.isEmpty);
}
