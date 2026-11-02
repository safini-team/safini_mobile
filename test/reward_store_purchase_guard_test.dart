import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/core/utils/request_id.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_cubit.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';
import 'package:safini/features/common/profile/domain/models/profile_model.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';

const _childId = 'child-1';

/// Answers the store GET, and holds every redeem POST open until released, so
/// a second tap really does land while the first is in flight.
class _SlowAdapter implements HttpClientAdapter {
  final List<RequestOptions> requests = [];
  final Completer<void> release = Completer<void>();
  bool failPolicy = false;
  bool failPolicyAfterRedeem = false;
  bool ruleLimited = true;
  Completer<void>? pendingStore;
  Completer<void>? pendingPolicy;
  int storeBalance = 1000;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    if (options.path.endsWith('screen-time-policy')) {
      await pendingPolicy?.future;
      if (failPolicy) throw DioException(requestOptions: options);
      return _json({
        'child_id': _childId,
        'apps': [
          {
            'app_slug': 'roblox',
            'display_name': 'Roblox',
            'is_limited': ruleLimited,
          },
        ],
      });
    }
    if (options.path.endsWith('screen-time-status')) return _json({});
    if (options.method == 'POST') {
      await release.future;
      if (failPolicyAfterRedeem) failPolicy = true;
      return _json({
        'balance_after': 850,
        'grant': {'id': 'grant-1', 'remaining_minutes': 20},
      });
    }
    if (options.path.endsWith('/store')) await pendingStore?.future;
    return _json({
      'balance': storeBalance,
      'app_time_offers': [
        {
          'app_slug': 'roblox',
          'display_name': 'Roblox',
          'can_redeem': true,
          'is_enabled': true,
          'redeem_coin_cost': 150,
          'redeem_reward_minutes': 20,
          'minutes_remaining': 0,
        },
      ],
      'avatar_items': const [],
    });
  }

  ResponseBody _json(Map<String, dynamic> body) => ResponseBody.fromString(
    jsonEncode(body),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

class _IosNative extends ScreenTimeService {
  @override
  bool get isSupported => true;
  @override
  Future<Map<String, dynamic>> releaseStatus() async => {
    'child_id': _childId,
    'authorization': 'approved',
    'policy_loaded': true,
    'all_mapped': true,
    'monitoring_active': true,
    'mapped_slugs': ['roblox'],
    'selected_applications': 1,
    'selected_categories': 0,
    'shield_active': false,
    'sync_configured': true,
  };
  @override
  Future<Map<String, dynamic>> configurePolicy(Map<String, dynamic> policy) =>
      releaseStatus();
}

class _FakeProfiles implements ProfileController {
  @override
  Future<Either<Failure, ProfileModel>> fetchMe() async => Right(
    ProfileModel(
      userId: 'user-1',
      email: 'kid@example.test',
      displayName: 'Ali',
      childId: _childId,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> _settle(bool Function() done) async {
  for (var attempt = 0; attempt < 200 && !done(); attempt++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

void main() {
  group('request ids', () {
    test('look like v4 uuids and do not repeat', () {
      final first = newRequestId();
      final second = newRequestId();
      expect(
        first,
        matches(
          RegExp(
            r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
          ),
        ),
      );
      expect(first, isNot(second));
    });
  });

  group('purchase guard', () {
    late _SlowAdapter adapter;
    late Dio dio;
    late CoinsCubit coins;
    late RewardStoreCubit cubit;

    setUp(() async {
      adapter = _SlowAdapter();
      dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = adapter;
      coins = CoinsCubit();
      cubit = RewardStoreCubit(coins, dio, _FakeProfiles());
      await _settle(() => cubit.state.appTimeItems.isNotEmpty);
    });

    tearDown(() async {
      if (!adapter.release.isCompleted) adapter.release.complete();
      await cubit.close();
      await coins.close();
      if (getIt.isRegistered<IosScreenTimeCubit>()) {
        await getIt<IosScreenTimeCubit>().close();
        await getIt.unregister<IosScreenTimeCubit>();
      }
    });

    test('a second tap while the first is in flight is ignored', () async {
      final id = cubit.state.appTimeItems.single.id;

      unawaited(cubit.purchaseAppTimeItem(id));
      await _settle(() => cubit.state.pendingPurchases.contains(id));
      expect(cubit.state.pendingPurchases, contains(id));

      unawaited(cubit.purchaseAppTimeItem(id));
      unawaited(cubit.purchaseAppTimeItem(id));
      await Future<void>.delayed(const Duration(milliseconds: 20));

      final posts = adapter.requests.where((r) => r.method == 'POST');
      expect(posts.length, 1, reason: 'only the first tap may reach the API');

      adapter.release.complete();
      await _settle(() => cubit.state.pendingPurchases.isEmpty);
      expect(cubit.state.pendingPurchases, isEmpty);
    });

    test('the purchase carries an idempotency key', () async {
      final id = cubit.state.appTimeItems.single.id;
      unawaited(cubit.purchaseAppTimeItem(id));
      await _settle(() => adapter.requests.any((r) => r.method == 'POST'));

      final post = adapter.requests.firstWhere((r) => r.method == 'POST');
      final body = post.data as Map<String, dynamic>;
      expect(body['app_slug'], id);
      expect(body['client_request_id'], matches(RegExp(r'^[0-9a-f-]{36}$')));

      adapter.release.complete();
      await _settle(() => cubit.state.pendingPurchases.isEmpty);
    });

    test('closing the child shell discards a delayed store balance', () async {
      final before = adapter.requests
          .where((r) => r.path.endsWith('/store'))
          .length;
      adapter.pendingStore = Completer<void>();
      adapter.storeBalance = 777;
      final load = cubit.loadStore();
      await _settle(
        () =>
            adapter.requests.where((r) => r.path.endsWith('/store')).length >
            before,
      );
      await cubit.close();
      adapter.pendingStore!.complete();
      await expectLater(load, completes);
      expect(coins.state, 1000);
    });

    test('a later tap is allowed once the first finished', () async {
      final id = cubit.state.appTimeItems.single.id;
      unawaited(cubit.purchaseAppTimeItem(id));
      await _settle(() => cubit.state.pendingPurchases.contains(id));
      adapter.release.complete();
      await _settle(() => cubit.state.pendingPurchases.isEmpty);

      await cubit.purchaseAppTimeItem(id);
      final posts = adapter.requests.where((r) => r.method == 'POST').toList();
      expect(posts.length, 2);
      expect(
        posts.first.data['client_request_id'],
        isNot(posts.last.data['client_request_id']),
        reason: 'a new attempt is a new purchase, not a replay',
      );
    });

    test(
      'iOS failed preflight cannot charge coins using stale setup',
      () async {
        final ios = IosScreenTimeCubit(_IosNative(), dio);
        getIt.registerSingleton<IosScreenTimeCubit>(ios);
        await ios.start(_childId);
        adapter.failPolicy = true;
        await cubit.purchaseAppTimeItem('roblox');
        expect(adapter.requests.where((r) => r.method == 'POST'), isEmpty);
        expect(coins.state, 1000);
        expect(ios.state.syncFailed, isTrue);
      },
    );

    test(
      'iOS cannot debit an uncapped app even when another monitor is armed',
      () async {
        adapter.ruleLimited = false;
        final ios = IosScreenTimeCubit(_IosNative(), dio);
        getIt.registerSingleton<IosScreenTimeCubit>(ios);
        await ios.start(_childId);
        await cubit.purchaseAppTimeItem('roblox');
        expect(adapter.requests.where((r) => r.method == 'POST'), isEmpty);
        expect(coins.state, 1000);
      },
    );

    test(
      'closing during iOS preflight cannot submit a later redemption',
      () async {
        final ios = IosScreenTimeCubit(_IosNative(), dio);
        getIt.registerSingleton<IosScreenTimeCubit>(ios);
        await ios.start(_childId);
        final before = adapter.requests.length;
        adapter.pendingPolicy = Completer<void>();
        final purchase = cubit.purchaseAppTimeItem('roblox');
        await _settle(() => adapter.requests.length > before);
        await cubit.close();
        adapter.pendingPolicy!.complete();
        await expectLater(purchase, completes);
        expect(adapter.requests.where((r) => r.method == 'POST'), isEmpty);
      },
    );

    test(
      'a finished redemption cannot overwrite another session wallet after close',
      () async {
        final ios = IosScreenTimeCubit(_IosNative(), dio);
        getIt.registerSingleton<IosScreenTimeCubit>(ios);
        await ios.start(_childId);
        final purchase = cubit.purchaseAppTimeItem('roblox');
        await _settle(() => adapter.requests.any((r) => r.method == 'POST'));
        await cubit.close();
        coins.set(42);
        adapter.release.complete();
        await expectLater(purchase, completes);
        expect(coins.state, 42);
        expect(adapter.requests.where((r) => r.method == 'POST'), hasLength(1));
      },
    );

    test(
      'iOS successful redemption with failed sync retries without a second charge',
      () async {
        final ios = IosScreenTimeCubit(_IosNative(), dio);
        getIt.registerSingleton<IosScreenTimeCubit>(ios);
        await ios.start(_childId);
        adapter.failPolicyAfterRedeem = true;
        adapter.release.complete();
        await cubit.purchaseAppTimeItem('roblox');
        expect(coins.state, 850);
        expect(cubit.state.purchaseError, isNull);
        expect(ios.state.syncFailed, isTrue);
        expect(ios.canPurchase(_childId, 'roblox'), isFalse);
        adapter.failPolicy = false;
        await ios.refresh();
        expect(ios.state.syncFailed, isFalse);
        expect(adapter.requests.where((r) => r.method == 'POST'), hasLength(1));
        expect(coins.state, 850);
      },
    );
  });
}
