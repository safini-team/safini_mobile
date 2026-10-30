import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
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

    test(
      'a signed-in batch carries the token, an anonymous one none',
      () async {
        final headers = <Object?>[];
        final dio = Dio()
          ..interceptors.add(
            InterceptorsWrapper(
              onRequest: (options, handler) {
                headers.add(options.headers['Authorization']);
                handler.resolve(
                  Response(requestOptions: options, statusCode: 202),
                );
              },
            ),
          );
        String? token;
        final funnel = FunnelAnalytics.forApi(
          baseUrl: 'https://api.test',
          platform: 'ios',
          preferences: () async => prefs,
          accessToken: () async => token,
          dio: dio,
        );
        await funnel.installId();
        await funnel.flush();
        token = 'jwt';
        funnel.track(FunnelEvent.paywallView, step: 'trial');
        await funnel.flush();

        expect(headers, [null, 'Bearer jwt']);
      },
    );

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
}
