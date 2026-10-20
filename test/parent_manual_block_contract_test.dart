import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/features/parent/data/services/parent_app_blocking_service.dart';
import 'package:safini/features/parent/domain/models/child_app_usage_model.dart';

void main() {
  for (final capped in [true, false]) {
    for (final blocked in [true, false]) {
      test(
        'manual block=$blocked preserves capped=$capped and the time offer',
        () async {
          RequestOptions? sent;
          final dio = Dio()
            ..interceptors.add(
              InterceptorsWrapper(
                onRequest: (request, handler) {
                  sent = request;
                  handler.resolve(
                    Response(requestOptions: request, statusCode: 200),
                  );
                },
              ),
            );
          final result = await ParentAppBlockingService(dio).setBlocked(
            'qa-child',
            ChildAppUsageModel(
              appSlug: 'youtube',
              displayName: 'YouTube',
              isBlocked: !blocked,
              isLimited: capped,
              canRedeem: true,
              dailyLimitMinutes: 45,
              usedMinutes: 7,
              remainingMinutesToday: 38,
              redeemCoinCost: 100,
              redeemRewardMinutes: 30,
            ),
            blocked,
          );
          expect(result.isRight(), isTrue);
          expect(sent?.method, 'PUT');
          expect(sent?.path, '/v1/children/qa-child/app-rules/youtube');
          expect(sent?.data, {
            'is_blocked': blocked,
            'is_limited': capped,
            'can_redeem': true,
            'daily_limit_minutes': 45,
            'redeem_coin_cost': 100,
            'redeem_reward_minutes': 30,
          });
          dio.close();
        },
      );
    }
  }
}
