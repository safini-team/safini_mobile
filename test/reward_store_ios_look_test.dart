import 'dart:convert';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/app_icons/ios_app_metadata_cache.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_cubit.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';
import 'package:safini/features/common/profile/domain/models/profile_model.dart';

const _artwork = 'https://is1-ssl.mzstatic.com/image/thumb/pool/100x100bb.jpg';

class _Api implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body = options.path.endsWith('/store')
        ? {
            'balance': 100,
            'app_time_offers': [
              {
                'app_slug': 'ios:com.miniclip.8ballpoolmult',
                'display_name': 'com.miniclip.8ballpoolmult',
                'redeem_reward_minutes': 10,
                'redeem_coin_cost': 20,
              },
              {
                'app_slug': 'ios:com.safini.qa.Playground',
                'display_name': 'com.safini.qa.Playground',
                'redeem_reward_minutes': 30,
                'redeem_coin_cost': 100,
              },
            ],
          }
        : <String, dynamic>{};
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _Profiles extends Fake implements ProfileController {
  @override
  Future<Either<Failure, ProfileModel>> fetchMe() async => Right(
    ProfileModel(
      userId: 'user',
      email: 'kid@example.test',
      displayName: 'Kid',
      childId: 'child',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  );
}

void main() {
  test('iPhone app time offers get the App Store name and artwork', () async {
    final appStore = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) => handler.resolve(
            Response(
              requestOptions: request,
              data: jsonEncode({
                'results': [
                  {
                    'bundleId': 'com.miniclip.8ballpoolmult',
                    'trackName': '8 Ball Pool™',
                    'artworkUrl100': _artwork,
                  },
                ],
              }),
            ),
          ),
        ),
      );
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
      ..httpClientAdapter = _Api();
    final coins = CoinsCubit();
    final cubit = RewardStoreCubit(
      coins,
      dio,
      _Profiles(),
      iosMetadata: IosAppMetadataCache(publicClient: appStore),
    );
    for (var i = 0; i < 200 && cubit.state.appTimeItems.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }

    final items = {for (final item in cubit.state.appTimeItems) item.id: item};
    final pool = items['ios:com.miniclip.8ballpoolmult']!;
    expect(pool.title, '8 Ball Pool™');
    expect(pool.iconUrl, _artwork);
    // An app with no public listing keeps what the phone reported.
    final qa = items['ios:com.safini.qa.Playground']!;
    expect(qa.title, 'com.safini.qa.Playground');
    expect(qa.iconUrl, isNull);

    await cubit.close();
    await coins.close();
  });
}
