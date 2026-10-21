import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/app_icons/ios_app_metadata_cache.dart';
import 'package:safini/features/child/data/services/child_app_rules_service.dart';

class _Api implements HttpClientAdapter {
  _Api(this.respond);
  final ResponseBody Function(RequestOptions) respond;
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

ResponseBody _json(Object data) => ResponseBody.fromString(
  jsonEncode(data),
  200,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

const _artwork = 'https://is1-ssl.mzstatic.com/image/youtube.jpg';
Map<String, Object?> _rule(String slug, {String? icon}) => {
  'app_slug': slug,
  'display_name': slug,
  'icon_url': icon,
  'is_blocked': true,
  'is_limited': true,
  'can_redeem': true,
  'daily_limit_minutes': 45,
  'used_minutes': 12,
  'remaining_minutes_today': 0,
  'bonus_minutes_remaining': 3,
  'redeem_coin_cost': 20,
  'redeem_reward_minutes': 15,
};

void main() {
  test(
    'child Today gets real iPhone names and artwork without changing rules',
    () async {
      final rules = [_rule('youtube'), _rule('ios:com.safini.qa.Playground')];
      final api = _Api(
        (_) => _json({
          'screen_time': {'usage_available': false},
          'apps': rules,
        }),
      );
      final public = _Api(
        (_) => _json({
          'results': [
            {
              'bundleId': 'com.google.ios.youtube',
              'trackName': 'YouTube',
              'artworkUrl100': _artwork,
            },
          ],
        }),
      );
      final service = ChildAppRulesService(
        Dio(BaseOptions(headers: {'Authorization': 'Bearer test-only'}))
          ..httpClientAdapter = api,
        iosMetadata: IosAppMetadataCache(
          publicClient: Dio()..httpClientAdapter = public,
        ),
      );
      final result = await service.fetchUsageSnapshot('qa-child');
      final snapshot = result.getOrElse(() => throw StateError('failed'));
      final youtube = snapshot.apps.first;
      expect(youtube.displayName, 'YouTube');
      expect(youtube.iconUrl, _artwork);
      expect(youtube.appSlug, 'youtube');
      expect(youtube.toRuleJson(), {
        'is_blocked': true,
        'is_limited': true,
        'can_redeem': true,
        'daily_limit_minutes': 45,
        'redeem_coin_cost': 20,
        'redeem_reward_minutes': 15,
      });
      expect(youtube.usedMinutes, 12);
      expect(youtube.remainingMinutesToday, 0);
      expect(youtube.bonusMinutesRemaining, 3);
      expect(snapshot.screenTime.usageAvailable, isFalse);
      expect(snapshot.apps.last.appSlug, 'ios:com.safini.qa.Playground');
      expect(snapshot.apps.last.iconUrl, isNull);
      expect(snapshot.apps.last.displayName, 'ios:com.safini.qa.Playground');
      expect(api.requests.single.headers['Authorization'], isNotEmpty);
      expect(
        public.requests.single.headers.containsKey('Authorization'),
        isFalse,
      );
      expect(
        public.requests.single.uri.toString(),
        isNot(contains('qa-child')),
      );
    },
  );

  test(
    'Android UI and enforcement do not request iPhone catalog metadata',
    () async {
      final api = _Api(
        (_) => _json({
          'screen_time': {'usage_available': true},
          'apps': [_rule('youtube')],
        }),
      );
      final public = _Api((_) => throw StateError('unexpected catalog call'));
      final service = ChildAppRulesService(
        Dio()..httpClientAdapter = api,
        iosMetadata: IosAppMetadataCache(
          publicClient: Dio()..httpClientAdapter = public,
        ),
      );
      final snapshot = (await service.fetchUsageSnapshot(
        'qa-child',
      )).getOrElse(() => throw StateError('failed'));
      expect(snapshot.apps.single.displayName, 'youtube');
      expect(snapshot.apps.single.iconUrl, isNull);
      final rules = (await service.fetchAppRules(
        'qa-child',
      )).getOrElse(() => throw StateError('failed'));
      expect(rules.single.displayName, 'youtube');
      expect(public.requests, isEmpty);
      expect(api.requests, hasLength(2));
    },
  );

  test(
    'catalog failure keeps every iPhone rule and its existing artwork',
    () async {
      const existing = '/v1/app-icons/existing.png';
      final api = _Api(
        (_) => _json({
          'apps': [_rule('ios:com.google.ios.youtube', icon: existing)],
        }),
      );
      final public = _Api((_) => ResponseBody.fromString('offline', 503));
      final service = ChildAppRulesService(
        Dio()..httpClientAdapter = api,
        iosMetadata: IosAppMetadataCache(
          publicClient: Dio()..httpClientAdapter = public,
        ),
      );
      final snapshot = (await service.fetchUsageSnapshot(
        'qa-child',
      )).getOrElse(() => throw StateError('failed'));
      expect(snapshot.apps.single.iconUrl, existing);
      expect(snapshot.apps.single.isBlocked, isTrue);
      expect(snapshot.apps.single.appSlug, 'ios:com.google.ios.youtube');
      expect(public.requests, hasLength(1));
    },
  );
}
