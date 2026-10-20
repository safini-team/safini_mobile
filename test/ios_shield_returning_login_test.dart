import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/domain/models/child_today_response.dart';
import 'package:safini/features/child/domain/repositories/i_child_repository.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_cubit.dart';
import 'package:safini/features/child/presentation/screens/blocking/ios_shield_presentation_bridge.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';
import 'package:safini/features/common/profile/domain/models/profile_model.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';

const child = 'returning-child';
const today = ChildTodayResponse(
  childId: child,
  childNickname: 'QA',
  remainingToday: 0,
  tasks: [],
);

class Native extends ScreenTimeService {
  final published = <Map<String, dynamic>>[];
  final consumed = <String>[];
  Map<String, dynamic> intent = {};
  @override
  bool get isSupported => true;
  @override
  Future<Map<String, dynamic>> releaseStatus() async => {
    'child_id': child,
    'authorization': 'approved',
    'policy_loaded': true,
    'all_mapped': true,
    'mapped_slugs': ['qa'],
    'required_slugs': ['qa'],
    'monitoring_active': true,
    'global_blocked': false,
  };
  @override
  Future<Map<String, dynamic>> configurePolicy(Map<String, dynamic> policy) =>
      releaseStatus();
  @override
  Future<IosAppInventory> installedAppInventory(String childId) async =>
      const IosAppInventory(availability: 'unsupported');
  @override
  Future<void> publishShieldContent(Map<String, dynamic> content) async =>
      published.add(content);
  @override
  Future<Map<String, dynamic>> takeShieldOpen(String childId) async {
    consumed.add(childId);
    final result = intent;
    intent = {};
    return result;
  }

  @override
  Future<Map<String, dynamic>> shieldAppDetails(
    String childId,
    String slug,
  ) async => {
    'child_id': child,
    'app_slug': 'qa',
    'display_name': 'QA Game',
    'is_limited': true,
    'is_blocked': false,
    'global_blocked': false,
    'limit_reached': true,
    'allowance_minutes': 0,
  };
  @override
  Future<void> endShieldPresentationSession() async {}
}

class Profiles implements ProfileController {
  @override
  Future<Either<Failure, ProfileModel>> fetchMe() async => Right(
    ProfileModel(
      userId: 'returning-user',
      email: 'qa@example.test',
      displayName: 'QA',
      childId: child,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  );
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class TodayRepository implements IChildRepository {
  @override
  Future<Either<Failure, ChildTodayResponse>> fetchChildToday(
    String childId, {
    String? date,
  }) async => const Right(today);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late Dio dio;
  late Native native;
  late IosScreenTimeCubit ios;
  late CoinsCubit coins;
  Completer<void>? storePending;

  setUp(() async {
    await getIt.reset();
    storePending = null;
    native = Native();
    coins = CoinsCubit();
    dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) async {
            Object data = {};
            if (request.path.endsWith('/screen-time-policy')) {
              data = {
                'child_id': child,
                'apps': [
                  {
                    'app_slug': 'qa',
                    'display_name': 'QA Game',
                    'is_limited': true,
                  },
                ],
              };
            } else if (request.path.endsWith('/store')) {
              await storePending?.future;
              data = {
                'balance': 35,
                'app_time_offers': [
                  {
                    'app_slug': 'qa',
                    'display_name': 'QA Game',
                    'is_enabled': true,
                    'redeem_coin_cost': 1,
                    'redeem_reward_minutes': 1,
                  },
                ],
                'avatar_items': [],
              };
            } else if (request.path.endsWith('/today')) {
              data = {
                'child': {'id': child},
                'tasks': [],
              };
            }
            handler.resolve(Response(requestOptions: request, data: data));
          },
        ),
      );
    ios = IosScreenTimeCubit(native, dio);
    getIt.registerSingleton<ScreenTimeService>(native);
    getIt.registerSingleton<IosScreenTimeCubit>(ios);
    getIt.registerSingleton<Dio>(dio);
    getIt.registerSingleton<IChildRepository>(TodayRepository());
    await ios.start(child);
    expect(ios.state.ready, isTrue);
  });

  tearDown(() async {
    await coins.close();
    await ios.close();
    await getIt.reset();
    dio.close();
  });

  testWidgets(
    'returning login opens context, loads balance and offer without pairing state',
    (tester) async {
      final store = RewardStoreCubit(coins, dio, Profiles());
      addTearDown(store.close);
      native.intent = {'child_id': child, 'app_slug': 'qa'};
      // Deliberately no ChildClaimCubit: returning login did not pair again.
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: coins),
            BlocProvider.value(value: store),
          ],
          child: MaterialApp(
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            home: const IosShieldPresentationBridge(
              child: Scaffold(body: Text('Dashboard')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(native.consumed, [child]);
      expect(
        find.byKey(const ValueKey('ios-blocked-app-screen')),
        findsOneWidget,
      );
      expect(find.text('35'), findsOneWidget);
      expect(find.text('Unlock 1 min'), findsOneWidget);
      expect(native.published, isNotEmpty);
      expect(native.published.last['child_id'], child);
      expect(native.published.last['balance'], 35);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'sign-out during a content read cannot publish the previous wallet',
    (tester) async {
      storePending = Completer<void>();
      await tester.pumpWidget(
        BlocProvider.value(
          value: coins,
          child: const MaterialApp(
            home: IosShieldPresentationBridge(
              child: Scaffold(body: Text('Dashboard')),
            ),
          ),
        ),
      );
      await tester.pump();
      ios.endSession();
      expect(ios.boundChildId, isNull);
      storePending!.complete();
      await tester.pumpAndSettle();
      expect(native.published, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
