import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/fini/onboarding/fini_onboarding.dart';
import 'package:safini/features/intro/intro_option.dart';
import 'package:safini/features/intro/kid_phone_page.dart';
import 'package:safini/features/subscription/paywall_v3.dart';

const _plan = PaywallPlan(
  name: 'Mark',
  nowMinutes: 240,
  targetMinutes: 120,
  hoursFreed: 14,
);

void main() {
  late List<ChildPhone> sent;

  setUp(() => sent = []);

  Future<void> open(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
  }) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = RootStackRouter.build(
      routes: [
        NamedRouteDef(
          name: 'kidPhone',
          path: '/',
          builder: (_, _) => TickerMode(
            enabled: false,
            child: KidPhonePage(
              plan: _plan,
              send: (phone) async => sent.add(phone),
            ),
          ),
        ),
        NamedRouteDef(
          name: 'parentHome',
          path: '/home',
          builder: (_, _) => const Scaffold(body: Text('Parent home')),
        ),
        NamedRouteDef(
          name: 'trial',
          path: '/try-pro',
          builder: (_, data) => Scaffold(
            body: Text('Trial for ${data.argsAs<PaywallPlan?>()?.name}'),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router.config(),
        locale: locale,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
    await tester.pump(KidPhonePage.questionFirst);
    await tester.pumpAndSettle();
  }

  Future<void> next(WidgetTester tester) async {
    await tester.tap(find.byKey(const ValueKey('kidPhone.next')));
    await tester.pumpAndSettle();
  }

  testWidgets('nothing happens until a phone is picked', (tester) async {
    await open(tester);
    expect(find.text('Which phone does Mark use?'), findsOneWidget);
    await next(tester);
    expect(find.text('Parent home'), findsNothing);
    expect(sent, isEmpty);
  });

  testWidgets('the question is read before the choices can be tapped', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = RootStackRouter.build(
      routes: [
        NamedRouteDef(
          name: 'kidPhone',
          path: '/',
          builder: (_, _) => TickerMode(
            enabled: false,
            child: KidPhonePage(
              plan: _plan,
              send: (phone) async => sent.add(phone),
            ),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router.config(),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Which phone does Mark use?'), findsOneWidget);
    expect(find.text("Pick your kid's phone, not yours"), findsOneWidget);
    await tester.tap(
      find.byKey(const ValueKey('kidPhone.iphone')),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();
    final iphone = tester.widget<IntroOption>(
      find.byKey(const ValueKey('kidPhone.iphone')),
    );
    expect(iphone.selected, isFalse);
    await tester.pump(KidPhonePage.questionFirst);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('kidPhone.iphone')));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<IntroOption>(find.byKey(const ValueKey('kidPhone.iphone')))
          .selected,
      isTrue,
    );
  });

  testWidgets('Android is offered first', (tester) async {
    await open(tester);
    final android = tester.getTopLeft(
      find.byKey(const ValueKey('kidPhone.android')),
    );
    final iphone = tester.getTopLeft(
      find.byKey(const ValueKey('kidPhone.iphone')),
    );
    expect(android.dy, lessThan(iphone.dy));
  });

  testWidgets('the beta note comes after Continue, then home, no paywall', (
    tester,
  ) async {
    await open(tester);
    await tester.tap(find.byKey(const ValueKey('kidPhone.iphone')));
    await tester.pumpAndSettle();
    // Picking alone says nothing yet.
    expect(find.byKey(const ValueKey('kidPhone.beta')), findsNothing);
    await next(tester);
    expect(find.byKey(const ValueKey('kidPhone.beta')), findsOneWidget);
    expect(find.text('iPhone kid mode is in beta'), findsOneWidget);
    expect(find.text('Safini Pro for iPhone is coming soon.'), findsOneWidget);
    expect(find.textContaining('free'), findsNothing);
    expect(sent, [ChildPhone.iphone]);
    await next(tester);
    expect(find.text('Parent home'), findsOneWidget);
    expect(find.textContaining('Trial'), findsNothing);
  });

  testWidgets('an Android kid goes on to the plans on either phone', (
    tester,
  ) async {
    await open(tester);
    await tester.tap(find.byKey(const ValueKey('kidPhone.android')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('kidPhone.beta')), findsNothing);
    await next(tester);
    expect(find.text('Trial for Mark'), findsOneWidget);
    expect(sent, [ChildPhone.android]);
  });

  testWidgets('a failed send still lets the parent in', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = RootStackRouter.build(
      routes: [
        NamedRouteDef(
          name: 'kidPhone',
          path: '/',
          builder: (_, _) => TickerMode(
            enabled: false,
            child: KidPhonePage(send: (_) async => throw StateError('offline')),
          ),
        ),
        NamedRouteDef(
          name: 'parentHome',
          path: '/home',
          builder: (_, _) => const Scaffold(body: Text('Parent home')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router.config(),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
    await tester.pump(KidPhonePage.questionFirst);
    await tester.pumpAndSettle();
    expect(find.text('Which phone does your kid use?'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('kidPhone.iphone')));
    await tester.pumpAndSettle();
    await next(tester);
    await next(tester);
    expect(find.text('Parent home'), findsOneWidget);
  });

  for (final lang in ['ru', 'uz', 'ky', 'kk']) {
    testWidgets('the beta step fits in $lang', (tester) async {
      await open(tester, locale: Locale(lang));
      await tester.tap(find.byKey(const ValueKey('kidPhone.iphone')));
      await tester.pumpAndSettle();
      await next(tester);
      expect(find.byKey(const ValueKey('kidPhone.beta')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
