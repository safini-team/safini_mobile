import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:safini/core/network/auth_token_provider.dart';
import 'package:safini/core/network/authenticated_http_client.dart';
import 'package:safini/features/parent/data/repositories/parent_app_usage_repository_impl.dart';
import 'package:safini/core/app_icons/app_icon_cache.dart';
import 'package:safini/core/app_icons/ios_app_metadata_cache.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';
import 'package:safini/features/parent/data/services/parent_app_blocking_service.dart';

class _Api implements HttpClientAdapter {
  _Api(this.respond);
  final ResponseBody Function(RequestOptions request) respond;
  final requests = <RequestOptions>[];
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? stream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}

const youtube = 'com.google.ios.youtube';
const artwork = 'https://is1-ssl.mzstatic.com/image/youtube.jpg';
IosAppInventory inventory([String id = youtube]) => IosAppInventory(
  availability: 'available',
  updatedAt: DateTime.utc(2026, 10, 20),
  apps: [
    InstalledApp(
      packageName: id,
      appName: id,
      appSlug: 'youtube',
      alwaysAllowed: true,
    ),
  ],
);
ResponseBody catalog(List<Map<String, Object?>> rows) =>
    ResponseBody.fromString(
      jsonEncode({'resultCount': rows.length, 'results': rows}),
      200,
    );
Map<String, Object?> entry({String id = youtube, String icon = artwork}) => {
  'bundleId': id,
  'trackName': 'YouTube',
  'artworkUrl100': icon,
};

void main() {
  test(
    'public metadata improves names/icons without changing identity or rules',
    () async {
      final api = _Api((_) => catalog([entry()]));
      final cache = IosAppMetadataCache(
        publicClient: Dio()..httpClientAdapter = api,
      );
      final before = inventory();
      final result = await cache.enrich(before);
      expect(result.apps.single.appName, 'YouTube');
      expect(result.apps.single.iconUrl, artwork);
      expect(result.apps.single.packageName, youtube);
      expect(result.apps.single.appSlug, 'youtube');
      expect(result.apps.single.alwaysAllowed, isTrue);
      expect(result.availability, before.availability);
      expect(result.updatedAt, before.updatedAt);
      expect(api.requests.single.uri.host, 'itunes.apple.com');
      expect(api.requests.single.queryParameters.keys.toSet(), {
        'bundleId',
        'entity',
        'country',
      });
    },
  );

  test('unrelated catalog results cannot rename an installed app', () async {
    final api = _Api((_) => catalog([entry(id: 'unrelated.app')]));
    final cache = IosAppMetadataCache(
      publicClient: Dio()..httpClientAdapter = api,
    );
    final result = await cache.enrich(inventory());
    expect(result.apps.single.appName, youtube);
    expect(result.apps.single.iconUrl, isNull);
  });

  for (final url in [
    'http://is1-ssl.mzstatic.com/icon.jpg',
    'https://is1-ssl.mzstatic.com.evil.test/icon.jpg',
    'https://secret@is1-ssl.mzstatic.com/icon.jpg',
    'https://is1-ssl.mzstatic.com:444/icon.jpg',
  ]) {
    test('rejects untrusted artwork: $url', () async {
      final cache = IosAppMetadataCache(
        publicClient: Dio()
          ..httpClientAdapter = _Api((_) => catalog([entry(icon: url)])),
      );
      final result = await cache.enrich(inventory());
      expect(result.apps.single.iconUrl, isNull);
      expect(result.apps.single.appName, 'YouTube');
    });
  }

  test('missing listings stay visible and use a negative cache', () async {
    final api = _Api((_) => catalog([]));
    final cache = IosAppMetadataCache(
      publicClient: Dio()..httpClientAdapter = api,
    );
    final result = await cache.enrich(inventory('com.safini.qa.Playground'));
    await cache.enrich(inventory('com.safini.qa.Playground'));
    expect(result.apps.single.packageName, 'com.safini.qa.Playground');
    expect(result.apps.single.iconUrl, isNull);
    expect(api.requests, hasLength(1));
  });

  test('a catalog outage preserves inventory and is retryable', () async {
    final api = _Api((_) => ResponseBody.fromString('unavailable', 503));
    final cache = IosAppMetadataCache(
      publicClient: Dio()..httpClientAdapter = api,
    );
    final before = inventory();
    final result = await cache.enrich(before);
    await cache.enrich(before);
    expect(result.apps.single.packageName, youtube);
    expect(result.available, isTrue);
    expect(api.requests, hasLength(2));
  });

  test('positive catalog entries expire and refresh', () async {
    var now = DateTime.utc(2026, 10, 20);
    final api = _Api((_) => catalog([entry()]));
    final cache = IosAppMetadataCache(
      publicClient: Dio()..httpClientAdapter = api,
      now: () => now,
    );
    await cache.enrich(inventory());
    await cache.enrich(inventory());
    expect(api.requests, hasLength(1));
    now = now.add(const Duration(hours: 25));
    await cache.enrich(inventory());
    expect(api.requests, hasLength(2));
  });

  test(
    'catalog calls are bounded and contain no account or child data',
    () async {
      final api = _Api((_) => catalog([]));
      final cache = IosAppMetadataCache(
        publicClient: Dio()..httpClientAdapter = api,
      );
      await cache.enrich(
        IosAppInventory(
          apps: [
            for (var i = 0; i < 1000; i++)
              InstalledApp(
                packageName: 'com.example.app$i',
                appName: 'Example $i',
              ),
          ],
        ),
      );
      expect(api.requests.length, lessThanOrEqualTo(20));
      for (final request in api.requests) {
        expect(
          request.headers.keys.map((k) => k.toLowerCase()),
          isNot(contains('authorization')),
        );
        expect(request.queryParameters.keys.toSet(), {
          'bundleId',
          'entity',
          'country',
        });
        expect(
          request.queryParameters['bundleId'].toString().length,
          lessThan(1450),
        );
      }
    },
  );

  test(
    'public artwork uses a separate client without the Safini token',
    () async {
      final authed = _Api(
        (_) => throw StateError('Must not send the token to Apple'),
      );
      final public = _Api((_) => ResponseBody.fromBytes([1, 2, 3], 200));
      final dio = Dio(
        BaseOptions(
          baseUrl: 'https://api.safini.fun',
          headers: {'Authorization': 'Bearer QA-only-token'},
        ),
      )..httpClientAdapter = authed;
      final cache = AppIconCache.api(
        dio,
        publicClient: Dio()..httpClientAdapter = public,
      );
      expect(await cache.remote(artwork), [1, 2, 3]);
      expect(authed.requests, isEmpty);
      expect(
        public.requests.single.headers.keys.map((k) => k.toLowerCase()),
        isNot(contains('authorization')),
      );
      expect(public.requests.single.followRedirects, isFalse);
    },
  );

  test(
    'an arbitrary icon host receives neither a request nor a token',
    () async {
      final api = _Api((_) => throw StateError('Unexpected network request'));
      final dio = Dio(BaseOptions(baseUrl: 'https://api.safini.fun'))
        ..httpClientAdapter = api;
      final cache = AppIconCache.api(
        dio,
        publicClient: Dio()..httpClientAdapter = api,
      );
      expect(await cache.remote('https://other.example/icon.png'), isNull);
      expect(await cache.remote('//other.example/icon.png'), isNull);
      expect(api.requests, isEmpty);
    },
  );

  test(
    'parent inventory keeps authenticated API and public metadata separate',
    () async {
      final api = _Api(
        (_) => ResponseBody.fromString(
          jsonEncode({
            'availability': 'available',
            'apps': [
              {
                'bundle_identifier': youtube,
                'app_name': youtube,
                'app_slug': 'youtube',
              },
            ],
          }),
          200,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        ),
      );
      final public = _Api((_) => catalog([entry()]));
      final metadata = IosAppMetadataCache(
        publicClient: Dio()..httpClientAdapter = public,
      );
      final service = ParentAppBlockingService.withIosMetadata(
        Dio(
          BaseOptions(
            baseUrl: 'https://api.safini.fun',
            headers: {'Authorization': 'Bearer QA-only-token'},
          ),
        )..httpClientAdapter = api,
        metadata,
      );
      final result = (await service.fetchIosInstalledApps(
        'qa-child',
      )).getOrElse(() => throw StateError('Inventory failed'));
      expect(result.apps.single.iconUrl, artwork);
      expect(
        api.requests.single.headers['Authorization'],
        'Bearer QA-only-token',
      );
      expect(
        public.requests.single.headers.keys.map((k) => k.toLowerCase()),
        isNot(contains('authorization')),
      );
      expect(
        public.requests.single.uri.toString(),
        isNot(contains('qa-child')),
      );
    },
  );
  for (final ios in [true, false]) {
    test(
      'saved rules decorate only the iPhone presentation: ios=$ios',
      () async {
        final public = _Api((_) => catalog([entry()]));
        final repository = ParentAppUsageRepositoryImpl(
          AuthenticatedHttpClient(
            _Tokens(),
            client: MockClient(
              (request) async => http.Response(
                jsonEncode({
                  'screen_time': {'usage_available': !ios},
                  'apps': [
                    {
                      'app_slug': 'youtube',
                      'display_name': 'Original name',
                      'is_blocked': true,
                      'is_limited': false,
                      'can_redeem': false,
                      'daily_limit_minutes': 45,
                      'used_minutes': 7,
                      'remaining_minutes_today': 0,
                      'bonus_minutes_remaining': 10,
                      'redeem_coin_cost': 100,
                      'redeem_reward_minutes': 30,
                    },
                  ],
                }),
                200,
              ),
            ),
          ),
          iosMetadata: IosAppMetadataCache(
            publicClient: Dio()..httpClientAdapter = public,
          ),
        );
        final snapshot = (await repository.fetchAppUsage(
          'qa-child',
        )).getOrElse(() => throw StateError('Rules failed'));
        final rule = snapshot.apps.single;
        expect(rule.displayName, ios ? 'YouTube' : 'Original name');
        expect(rule.iconUrl, ios ? artwork : null);
        expect(rule.toRuleJson(), {
          'is_blocked': true,
          'is_limited': false,
          'can_redeem': false,
          'daily_limit_minutes': 45,
          'redeem_coin_cost': 100,
          'redeem_reward_minutes': 30,
        });
        expect(rule.usedMinutes, 7);
        expect(rule.remainingMinutesToday, 0);
        expect(rule.bonusMinutesRemaining, 10);
        expect(public.requests.length, ios ? 1 : 0);
      },
    );
  }
}

class _Tokens implements AuthTokenProvider {
  @override
  bool get hasSession => true;
  @override
  String? get currentAccessToken => 'QA-only-token';
  @override
  Future<String?> getAccessToken() async => currentAccessToken;
  @override
  Future<String?> refreshAfterUnauthorized(String? rejectedAccessToken) async =>
      currentAccessToken;
}
