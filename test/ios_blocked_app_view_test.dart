import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/child/domain/models/ios_blocked_app.dart';
import 'package:safini/features/child/presentation/screens/blocking/ios_blocked_app_view.dart';

IosBlockedApp fixture({
  bool paused = false,
  bool dayCap = false,
  int? coins = 35,
  bool online = true,
  bool reached = true,
  int cost = 20,
}) => IosBlockedApp(
  childId: 'qa-child',
  slug: 'youtube',
  name: 'YouTube',
  paused: paused,
  dayCap: dayCap,
  balance: coins,
  balanceUpdatedAt: DateTime.now(),
  limitReached: reached,
  allowanceMinutes: 33,
  nextResetAt: DateTime.now().add(const Duration(hours: 10, minutes: 42)),
  canRedeem: true,
  cost: cost,
  rewardMinutes: 15,
  currentStoreAvailable: online,
  nativePurchaseReady: true,
  tasks: const [IosBlockTask(id: 'qa-read', title: 'Read a book', coins: 10)],
);

void main() {
  setUpAll(() async {
    final paths = [
      '/System/Library/Fonts/SFNS.ttf',
      '/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf',
    ];
    for (final path in paths) {
      if (File(path).existsSync()) {
        final loader = FontLoader('ScreenshotSans')
          ..addFont(
            File(
              path,
            ).readAsBytes().then((bytes) => ByteData.sublistView(bytes)),
          );
        await loader.load();
        break;
      }
    }
    final flutterRoot = Platform.environment['FLUTTER_ROOT'];
    if (flutterRoot != null) {
      final loader = FontLoader('MaterialIcons')
        ..addFont(
          File(
            '$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
          ).readAsBytes().then(ByteData.sublistView),
        );
      await loader.load();
    }
  });

  Future<void> show(
    WidgetTester tester,
    IosBlockedApp app, {
    Future<IosBlockPurchaseResult> Function(int, int)? buy,
    ValueChanged<String?>? tasks,
    double scale = 1,
    Size size = const Size(402, 874),
  }) async {
    tester.view
      ..physicalSize = size * 2
      ..devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'ScreenshotSans',
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        ),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: RepaintBoundary(
          child: IosBlockedAppView(
            app: app,
            onRedeem:
                buy ??
                (_, _) async =>
                    const IosBlockPurchaseResult(granted: true, applied: true),
            onTasks: tasks ?? (_) {},
            onDashboard: () {},
            onRefresh: () async {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      final context = tester.element(find.byType(IosBlockedAppView));
      await Future.wait([
        for (final asset in [
          'assets/logo/safini-mascot.png',
          for (final mood in [
            'firm',
            'stop',
            'relaxed',
            'encouraging',
            'superhero',
            'unimpressed',
          ])
            'assets/mascot/block/$mood.webp',
        ])
          precacheImage(AssetImage(asset), context),
      ]);
    });
    await tester.pump();
  }

  test('unknown balance or offline content cannot authorize a purchase', () {
    expect(fixture(coins: null).canBuy, isFalse);
    expect(fixture(online: false).canBuy, isFalse);
    expect(fixture(paused: true).canBuy, isFalse);
    expect(fixture(dayCap: true).canBuy, isFalse);
    expect(fixture(reached: false).reason, IosBlockedAppReason.available);
    expect(fixture(coins: 10).missingCoins, 10);
  });

  testWidgets(
    'Android-matching example shows real balance, allowance and price',
    (tester) async {
      await show(tester, fixture());
      expect(find.text('35'), findsOneWidget);
      expect(find.text('YouTube is resting'), findsOneWidget);
      expect(find.text('33 / 33 min'), findsOneWidget);
      expect(find.text('Unlock 15 min'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.runAsync(() async {
        final boundary = tester.renderObject<RenderRepaintBoundary>(
          find.byType(RepaintBoundary).first,
        );
        final image = await boundary.toImage(pixelRatio: 2);
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        final dir = Directory('artifacts/screenshots/ios-child-parent')
          ..createSync(recursive: true);
        File(
          '${dir.path}/ios-rich-block-example.png',
        ).writeAsBytesSync(data!.buffer.asUint8List());
        image.dispose();
      });
    },
  );

  testWidgets('cancelling confirmation never spends coins', (tester) async {
    var calls = 0;
    await show(
      tester,
      fixture(),
      buy: (_, _) async {
        calls++;
        return const IosBlockPurchaseResult(granted: true);
      },
    );
    await tester.tap(find.byKey(const ValueKey('ios-block-unlock')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Not yet'));
    await tester.pumpAndSettle();
    expect(calls, 0);
  });

  testWidgets('a changed price invalidates the open confirmation', (
    tester,
  ) async {
    var current = fixture();
    var calls = 0;
    late StateSetter update;
    await show(tester, current);
    // Keep the same view state and modal while parent configuration changes.
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        home: StatefulBuilder(
          builder: (context, setState) {
            update = setState;
            return IosBlockedAppView(
              app: current,
              onRedeem: (_, _) async {
                calls++;
                return const IosBlockPurchaseResult(granted: true);
              },
              onTasks: (_) {},
              onDashboard: () {},
              onRefresh: () async {},
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('ios-block-unlock')));
    await tester.pumpAndSettle();
    update(() => current = fixture(cost: 25));
    await tester.pump();
    await tester.tap(find.text('Yes, unlock it'));
    await tester.pumpAndSettle();
    expect(calls, 0);
    expect(find.textContaining('changed'), findsOneWidget);
  });

  testWidgets('a reset removes the unlock action', (tester) async {
    await show(tester, fixture(reached: false));
    expect(find.byKey(const ValueKey('ios-block-unlock')), findsNothing);
  });

  testWidgets(
    'native application and later re-shield replace purchase status',
    (tester) async {
      var current = fixture();
      late StateSetter update;
      await show(tester, current);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          home: StatefulBuilder(
            builder: (_, setState) {
              update = setState;
              return IosBlockedAppView(
                app: current,
                onRedeem: (_, _) async =>
                    const IosBlockPurchaseResult(granted: true),
                onTasks: (_) {},
                onDashboard: () {},
                onRefresh: () async {},
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('ios-block-unlock')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Yes, unlock it'));
      await tester.pumpAndSettle();
      expect(find.textContaining('do not buy again'), findsOneWidget);
      update(() => current = fixture(reached: false));
      await tester.pumpAndSettle();
      expect(find.text('15 minutes, unlocked'), findsOneWidget);
      update(() => current = fixture());
      await tester.pumpAndSettle();
      expect(find.text('YouTube is resting'), findsOneWidget);
      expect(find.byKey(const ValueKey('ios-block-unlock')), findsOneWidget);
    },
  );

  testWidgets('large balances fit small screens at 200% text', (tester) async {
    await show(
      tester,
      fixture(coins: 999999),
      scale: 2,
      size: const Size(320, 640),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('unknown balance with large text remains usable', (tester) async {
    await show(
      tester,
      fixture(coins: null, online: false),
      scale: 2,
      size: const Size(320, 640),
    );
    await tester.scrollUntilVisible(
      find.text('Open Safini'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(tester.takeException(), isNull);
  });

  for (final paused in [true, false]) {
    testWidgets(
      'parent pause and daily cap cannot be redeemed: paused=$paused',
      (tester) async {
        var purchases = 0;
        await show(
          tester,
          fixture(paused: paused, dayCap: !paused),
          buy: (_, _) async {
            purchases++;
            return const IosBlockPurchaseResult(granted: true);
          },
        );
        expect(find.byKey(const ValueKey('ios-block-unlock')), findsNothing);
        expect(
          find.text(paused ? 'YouTube is paused' : 'That’s all for today'),
          findsOneWidget,
        );
        expect(purchases, 0);
      },
    );
  }

  testWidgets('earning opens real tasks and insufficient coins never spend', (
    tester,
  ) async {
    String? selected;
    await show(tester, fixture(coins: 10), tasks: (id) => selected = id);
    expect(find.text('10 more coins'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Read a book'),
      160,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Read a book'));
    expect(selected, 'qa-read');
    expect(tester.takeException(), isNull);
  });

  testWidgets('one confirmed purchase, with no second call while pending', (
    tester,
  ) async {
    final completed = Completer<IosBlockPurchaseResult>();
    var calls = 0;
    await show(
      tester,
      fixture(),
      buy: (cost, minutes) {
        expect(cost, 20);
        expect(minutes, 15);
        calls++;
        return completed.future;
      },
    );
    await tester.tap(find.byKey(const ValueKey('ios-block-unlock')));
    await tester.pumpAndSettle();
    expect(find.text('Spend 20 coins?'), findsOneWidget);
    await tester.tap(find.text('Yes, unlock it'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(calls, 1);
    completed.complete(
      const IosBlockPurchaseResult(granted: true, applied: true),
    );
    await tester.pumpAndSettle();
    expect(find.text('15 minutes, unlocked'), findsOneWidget);
    expect(find.byKey(const ValueKey('ios-block-unlock')), findsNothing);
    expect(calls, 1);
  });

  testWidgets(
    'a purchased grant awaiting native application cannot be bought again',
    (tester) async {
      await show(
        tester,
        fixture(),
        buy: (_, _) async => const IosBlockPurchaseResult(granted: true),
      );
      await tester.tap(find.byKey(const ValueKey('ios-block-unlock')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Yes, unlock it'));
      await tester.pumpAndSettle();
      expect(find.textContaining('do not buy again'), findsOneWidget);
      expect(find.byKey(const ValueKey('ios-block-unlock')), findsNothing);
    },
  );

  testWidgets(
    'small screen and large text remain scrollable without overflow',
    (tester) async {
      await show(
        tester,
        fixture(coins: 10),
        scale: 2,
        size: const Size(320, 640),
      );
      await tester.scrollUntilVisible(
        find.text('Open Safini'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(tester.takeException(), isNull);
    },
  );
}
