import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/analytics/crash_reporting.dart';
import 'package:safini/core/analytics/creator_attribution.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/intro/creator_code_sheet.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences prefs;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  group('FunnelAnalytics', () {
    test('first open makes one install id and reports it once', () async {
      final sent = <Map<String, Object?>>[];
      final funnel = FunnelAnalytics(
        preferences: () async => prefs,
        send: (body) async => sent.add(body),
        platform: 'ios',
        flushDelay: Duration.zero,
      )..creatorCode = 'AIGUL';

      final id = await funnel.installId();
      funnel.track(FunnelEvent.onboardingStep, step: 'screenTime');
      await funnel.flush();

      expect(RegExp(r'^[0-9a-f-]{36}$').hasMatch(id), isTrue);
      expect(await funnel.installId(), id);
      final body = sent.single;
      expect(body['install_id'], id);
      expect(body['surface'], 'app');
      expect(body['platform'], 'ios');
      expect(body['creator_code'], 'AIGUL');
      final events = body['events']! as List;
      expect(events.map((e) => (e as Map)['name']), [
        'app_first_open',
        'onboarding_step',
      ]);
      expect((events.last as Map)['step'], 'screen_time');

      // A second launch of the same install does not open again.
      final again = FunnelAnalytics(
        preferences: () async => prefs,
        send: (body) async => sent.add(body),
        platform: 'ios',
      );
      expect(await again.installId(), id);
      await again.flush();
      expect(sent, hasLength(1));
    });

    test('a step that is not an id never travels as text', () {
      expect(FunnelAnalytics.stepId('signIn'), 'sign_in');
      expect(FunnelAnalytics.stepId('Aisha, 8'), 'other');
      expect(FunnelAnalytics.stepId('x' * 40), 'other');
    });

    test('the batch carries only allowlisted keys', () async {
      final sent = <Map<String, Object?>>[];
      final funnel =
          FunnelAnalytics(
              preferences: () async => prefs,
              send: (body) async => sent.add(body),
              platform: 'android',
            )
            ..role = 'parent'
            ..lang = 'ru'
            ..appVersion = '1.2.0';
      await funnel.installId();
      await funnel.flush();

      expect(sent.single.keys.toSet(), {
        'install_id',
        'surface',
        'platform',
        'app_role',
        'lang',
        'app_version',
        'events',
      });
      expect((sent.single['events']! as List).single, isA<Map>());
      final event = (sent.single['events']! as List).single as Map;
      expect(event.keys.toSet(), {'name', 'occurred_at'});
    });

    test('a failed send is swallowed', () async {
      final funnel = FunnelAnalytics(
        preferences: () async => prefs,
        send: (_) async => throw DioException(requestOptions: RequestOptions()),
        platform: 'android',
      );
      funnel.track(FunnelEvent.signinView);
      await funnel.flush();
    });
  });

  group('CreatorAttribution', () {
    test('codes ignore case, spaces and dashes', () {
      expect(CreatorAttribution.normalize(' ai-gul '), 'AIGUL');
      expect(CreatorAttribution.normalize('ai'), isNull);
      expect(CreatorAttribution.normalize('mama@mail.ru'), isNull);
    });

    test('a Play referrer keeps only campaign tags', () {
      expect(
        CreatorAttribution.parseReferrer(
          'utm_source=creator&utm_medium=instagram&utm_campaign=AIGUL&gclid=x&utm_term=my%20kid',
        ),
        {
          'utm_source': 'creator',
          'utm_medium': 'instagram',
          'utm_campaign': 'AIGUL',
        },
      );
      expect(
        CreatorAttribution.parseReferrer(
          'utm_source=google-play&utm_medium=organic',
        ),
        {'utm_source': 'google-play', 'utm_medium': 'organic'},
      );
      expect(CreatorAttribution.parseReferrer(null), isEmpty);
    });

    test(
      'the referrer fills the code, a typed one replaces it, sent once',
      () async {
        const channel = MethodChannel('test/install_referrer');
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(
              channel,
              (_) async => 'utm_source=creator&utm_campaign=aigul',
            );
        final attribution = CreatorAttribution(
          preferences: () async => prefs,
          channel: channel,
          isAndroid: true,
        );

        await attribution.readInstallReferrer();
        expect(await attribution.code(), 'AIGUL');
        expect(prefs.getString(CreatorAttribution.sourceKey), 'play_referrer');

        await attribution.saveTyped('BOLAT');
        final posts = <Object?>[];
        final dio = Dio()
          ..interceptors.add(
            InterceptorsWrapper(
              onRequest: (options, handler) {
                posts.add(options.data);
                handler.resolve(
                  Response(requestOptions: options, statusCode: 200),
                );
              },
            ),
          );
        await attribution.sendAfterSignIn(dio, installId: 'install-1');
        await attribution.sendAfterSignIn(dio, installId: 'install-1');

        expect(posts, [
          {
            'source': 'code',
            'creator_code': 'BOLAT',
            'utm_source': 'creator',
            'utm_campaign': 'aigul',
            'install_id': 'install-1',
          },
        ]);
      },
    );

    test('nothing to send when the install came with nothing', () async {
      final attribution = CreatorAttribution(
        preferences: () async => prefs,
        isAndroid: false,
      );
      var called = false;
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              called = true;
              handler.resolve(Response(requestOptions: options));
            },
          ),
        );
      await attribution.readInstallReferrer();
      await attribution.sendAfterSignIn(dio);
      expect(called, isFalse);
    });
  });

  group('crash report scrubbing', () {
    test('error texts lose quoted text, emails, links and secrets', () {
      expect(
        redact(
          'Task "Read with Aisha" failed for mama@mail.ru at '
          'https://api.safini.fun/v1/children/1?x=2 Bearer abc.def +996 555 123 456',
        ),
        'Task "<text>" failed for <email> at <url> <secret> <number>',
      );
    });

    test('an event keeps the stack and device model, nothing personal', () {
      final event = SentryEvent(
        message: SentryMessage("Couldn't save 'Aisha'"),
        user: SentryUser(
          id: 'parent-1',
          email: 'mama@mail.ru',
          ipAddress: '1.2.3.4',
        ),
        request: SentryRequest(
          url: 'https://api.safini.fun',
          data: {'nickname': 'Aisha'},
        ),
        breadcrumbs: [Breadcrumb(message: 'typed Aisha')],
        tags: {'child': 'Aisha'},
        exceptions: [
          SentryException(type: 'StateError', value: 'Bad state: "Aisha"'),
        ],
        contexts: Contexts(
          device: SentryDevice(
            name: "Aisha's iPhone",
            model: 'iPhone17,1',
            manufacturer: 'Apple',
          ),
          app: SentryApp(
            name: 'Safini',
            version: '1.2.0',
            build: '40',
            deviceAppHash: 'hash',
          ),
        ),
      );

      final clean = scrubEvent(event);
      final json = clean.toJson().toString();

      expect(clean.user, isNull);
      expect(clean.request, isNull);
      expect(clean.breadcrumbs, anyOf(isNull, isEmpty));
      expect(clean.tags, anyOf(isNull, isEmpty));
      expect(clean.exceptions!.single.type, 'StateError');
      expect(clean.exceptions!.single.value, 'Bad state: "<text>"');
      expect(clean.contexts.device!.model, 'iPhone17,1');
      expect(clean.contexts.device!.name, isNull);
      expect(clean.contexts.app!.version, '1.2.0');
      expect(json.contains('Aisha'), isFalse);
      expect(json.contains('mama@mail.ru'), isFalse);
      expect(json.contains('1.2.3.4'), isFalse);
    });
  });

  group('creator code sheet', () {
    Future<void> open(
      WidgetTester tester,
      Future<bool?> Function(String) check,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showCreatorCodeSheet(context, check: check),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    tearDown(() async {
      if (getIt.isRegistered<CreatorAttribution>()) {
        await getIt.unregister<CreatorAttribution>();
      }
    });

    testWidgets('an unknown code says so and is not kept', (tester) async {
      getIt.registerSingleton(
        CreatorAttribution(preferences: () async => prefs),
      );
      await open(tester, (_) async => false);

      await tester.enterText(
        find.byKey(const ValueKey('creatorCode.field')),
        'nope1',
      );
      await tester.tap(find.byKey(const ValueKey('creatorCode.save')));
      await tester.pumpAndSettle();

      expect(
        find.text("We don't know this code. Check it and try again."),
        findsOneWidget,
      );
      expect(prefs.getString(CreatorAttribution.codeKey), isNull);
    });

    testWidgets('a known code is kept for after sign-in', (tester) async {
      getIt.registerSingleton(
        CreatorAttribution(preferences: () async => prefs),
      );
      final checked = <String>[];
      await open(tester, (code) async {
        checked.add(code);
        return true;
      });

      await tester.enterText(
        find.byKey(const ValueKey('creatorCode.field')),
        'ai-gul',
      );
      await tester.tap(find.byKey(const ValueKey('creatorCode.save')));
      await tester.pumpAndSettle();

      expect(checked, ['AIGUL']);
      expect(prefs.getString(CreatorAttribution.codeKey), 'AIGUL');
      expect(prefs.getString(CreatorAttribution.sourceKey), 'code');
      expect(find.byKey(const ValueKey('creatorCode.field')), findsNothing);
      // Let the 'Code saved' snack bar time out.
      await tester.pump(const Duration(seconds: 10));
      await tester.pumpAndSettle();
    });
  });
}
