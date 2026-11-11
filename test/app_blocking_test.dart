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
import 'package:safini/features/child/data/services/app_block_service.dart';
import 'package:safini/features/child/data/services/child_app_rules_service.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/presentation/cubit/app_block_cubit.dart';
import 'package:safini/features/child/presentation/cubit/app_block_state.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_cubit.dart';
import 'package:safini/features/child/presentation/screens/blocking/child_app_block_gate.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';
import 'package:safini/features/common/profile/domain/models/profile_model.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/parent/domain/models/child_app_usage_model.dart';

class NativeFake extends AppBlockService {
  bool usage = true;
  bool overlay = true;
  bool admin = true;
  bool batteryStep = true;
  bool battery = true;
  bool autostart = false;
  int autostartConfirms = 0;
  int refreshes = 0;
  bool cached = false;
  bool failStart = false;
  bool running = true;
  int starts = 0;
  int installedSyncs = 0;
  bool installedSyncOk = true;
  bool sharing = false;
  bool location = false;
  bool backgroundLocation = false;
  bool locationOn = false;
  List<InstalledApp> apps = const [];
  @override
  bool get isSupported => true;
  @override
  Future<bool> locationSharing() async => sharing;
  @override
  Future<bool> hasLocationPermission() async => location;
  @override
  Future<bool> hasBackgroundLocation() async => backgroundLocation;
  @override
  Future<bool> isLocationEnabled() async => locationOn;
  @override
  Future<bool> hasUsageAccess() async {
    refreshes++;
    return usage;
  }

  @override
  Future<bool> hasOverlayPermission() async => overlay;
  @override
  Future<bool> hasDeviceAdmin() async => admin;
  @override
  Future<bool> batteryStepNeeded() async => batteryStep;
  @override
  Future<void> skipBatteryStep() async => batteryStep = false;
  @override
  Future<void> requestBatteryExemption() async {}
  @override
  Future<bool> hasBatteryExemption() async => battery;
  @override
  Future<bool> needsAutostart() async => autostart;
  @override
  Future<void> openAutostart() async {}
  @override
  Future<void> confirmAutostart() async {
    autostartConfirms++;
    autostart = false;
  }

  @override
  Future<bool> isConfigured(String id) async => true;
  @override
  Future<bool> isRunning() async => running;
  @override
  Future<bool> hasSnapshot() async => cached;
  @override
  Future<void> startService() async {
    starts++;
    if (failStart) throw StateError('offline');
  }

  @override
  Future<List<InstalledApp>> installedApps() async => apps;

  @override
  Future<bool> syncInstalledApps() async {
    installedSyncs++;
    return installedSyncOk;
  }
}

class RulesFake extends ChildAppRulesService {
  RulesFake() : super(Dio());
  int uploads = 0;
  @override
  Future<Either<Failure, Unit>> reportInstalledApps(
    String id,
    List<InstalledApp> apps,
  ) async {
    uploads++;
    return const Right(unit);
  }
}

class ProfileFake implements ProfileController {
  @override
  Future<Either<Failure, ProfileModel>> fetchMe() async => Right(
    ProfileModel(
      userId: 'user',
      email: 'test@example.com',
      displayName: 'Test',
      childId: 'child',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  );
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Holds [fetchMe] so tests can observe the cubit after native permissions
/// return and before pairing/startService finish - the reopen flash window.
class DelayedProfileFake extends ProfileFake {
  final Completer<void> ready = Completer<void>();

  @override
  Future<Either<Failure, ProfileModel>> fetchMe() async {
    await ready.future;
    return super.fetchMe();
  }
}

Future<void> pumpAppBlockGate(
  WidgetTester tester,
  ChildAppBlockCubit cubit,
) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('en'),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: BlocProvider.value(
        value: cubit,
        child: const ChildAppBlockGate(child: Text('child-home')),
      ),
    ),
  );
}

class PurchaseNativeFake extends NativeFake {
  List<Object>? accepted;
  @override
  Future<Map<String, dynamic>> purchaseTime(
    String slug,
    int cost,
    int minutes,
  ) async {
    accepted = [slug, cost, minutes];
    return {
      'balance': 900,
      'apps': [
        {'app_slug': slug, 'remaining_minutes_today': 5},
      ],
    };
  }
}

Dio storeDio({required bool blocked, required List<String> methods}) {
  final dio = Dio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        methods.add(options.method);
        handler.resolve(
          Response(
            requestOptions: options,
            data: {
              'balance': 1000,
              'app_time_offers': [
                {
                  'app_slug': 'roblox',
                  'display_name': 'Roblox',
                  'is_enabled': true,
                  'is_blocked': blocked,
                  'redeem_coin_cost': 100,
                  'redeem_reward_minutes': 5,
                  'minutes_remaining': 3,
                },
              ],
              'avatar_items': [],
            },
          ),
        );
      },
    ),
  );
  return dio;
}

void main() {
  test(
    'shop preserves purchased minutes and disables manually blocked offers',
    () async {
      final coins = CoinsCubit();
      final cubit = RewardStoreCubit(
        coins,
        storeDio(blocked: true, methods: []),
        ProfileFake(),
      );
      await cubit.stream.firstWhere((state) => !state.isLoading);
      expect(cubit.state.appTimeItems.single.isEnabled, isFalse);
      expect(cubit.state.appTimeItems.single.remainingMinutes, 3);
      await cubit.close();
      await coins.close();
    },
  );
  test(
    'Android shop buys through native enforcement and applies authoritative balance',
    () async {
      final native = PurchaseNativeFake();
      getIt.registerSingleton<AppBlockService>(native);
      addTearDown(() => getIt.unregister<AppBlockService>());
      final methods = <String>[];
      final coins = CoinsCubit();
      final cubit = RewardStoreCubit(
        coins,
        storeDio(blocked: false, methods: methods),
        ProfileFake(),
      );
      await cubit.stream.firstWhere((state) => !state.isLoading);
      await cubit.purchaseAppTimeItem('roblox');
      expect(native.accepted, ['roblox', 100, 5]);
      expect(coins.state, 900);
      expect(cubit.state.appTimeItems.single.remainingMinutes, 5);
      // The store and its prizes are read; the purchase itself went native.
      expect(methods, ['GET', 'GET']);
      await cubit.close();
      await coins.close();
    },
  );
  test(
    'manual block, unlimited and redemption flags round trip independently',
    () {
      final model = ChildAppUsageModel.fromJson({
        'app_slug': 'roblox',
        'display_name': 'Roblox',
        'is_blocked': true,
        'is_limited': false,
        'can_redeem': true,
        'daily_limit_minutes': 0,
      });
      expect(model.isBlocked, isTrue);
      expect(model.isLimited, isFalse);
      expect(model.canRedeem, isTrue);
      expect(
        model.copyWith(dailyLimitMinutes: 15).toRuleJson()['is_blocked'],
        isTrue,
      );
      expect(
        model.copyWith(isBlocked: false).toRuleJson()['is_blocked'],
        isFalse,
      );
    },
  );
  test('start and resume both ask native to refresh installed apps', () async {
    final native = NativeFake();
    final rules = RulesFake();
    final cubit = ChildAppBlockCubit(native, rules, ProfileFake());
    await cubit.start();
    expect(native.installedSyncs, 1);
    expect(rules.uploads, 0);
    await cubit.onResumed();
    expect(native.installedSyncs, 2);
    expect(rules.uploads, 0);
    await cubit.close();
  });

  test(
    'a failed native installed-apps PUT falls back to the bearer upload',
    () async {
      final native = NativeFake()
        ..installedSyncOk = false
        ..apps = [
          const InstalledApp(
            packageName: 'com.roblox.client',
            appName: 'Roblox',
          ),
        ];
      final rules = RulesFake();
      final cubit = ChildAppBlockCubit(native, rules, ProfileFake());
      await cubit.start();
      expect(native.installedSyncs, 1);
      expect(rules.uploads, 1);
      await cubit.onResumed();
      expect(native.installedSyncs, 2);
      expect(rules.uploads, 2);
      await cubit.close();
    },
  );

  test('an empty fallback list is not uploaded', () async {
    final native = NativeFake()..installedSyncOk = false;
    final rules = RulesFake();
    final cubit = ChildAppBlockCubit(native, rules, ProfileFake());
    await cubit.start();
    expect(rules.uploads, 0);
    await cubit.close();
  });

  test('permission revocation on resume never remains active', () async {
    final native = NativeFake();
    final cubit = ChildAppBlockCubit(native, RulesFake(), ProfileFake());
    await cubit.start();
    expect(cubit.state.status, AppBlockStatus.active);
    native.usage = false;
    await cubit.onResumed();
    expect(cubit.state.status, AppBlockStatus.needsPermissions);
    expect(native.starts, 1);
    await cubit.close();
  });
  test('device admin is part of a complete setup', () async {
    final native = NativeFake()..admin = false;
    final cubit = ChildAppBlockCubit(native, RulesFake(), ProfileFake());
    await cubit.start();
    expect(cubit.state.status, AppBlockStatus.needsPermissions);
    expect(native.starts, 0);
    native.admin = true;
    await cubit.onResumed();
    expect(cubit.state.status, AppBlockStatus.active);
    await cubit.close();
  });
  test(
    'battery and autostart are asked for, but limits start meanwhile',
    () async {
      // SAF-331: an OEM-killed service never came back. The service still runs
      // while setup asks, so a phone that has not finished is never less
      // protected than before.
      final native = NativeFake()
        ..battery = false
        ..autostart = true;
      final cubit = ChildAppBlockCubit(native, RulesFake(), ProfileFake());
      await cubit.start();
      expect(native.starts, 1);
      expect(cubit.state.status, AppBlockStatus.needsPermissions);
      expect(cubit.state.showsSetup, isTrue);
      native.battery = true;
      await cubit.onResumed();
      expect(cubit.state.status, AppBlockStatus.needsPermissions);
      await cubit.confirmAutostart();
      expect(native.autostartConfirms, 1);
      expect(cubit.state.status, AppBlockStatus.active);
      await cubit.close();
    },
  );
  test('location is never asked while the parent has sharing off', () async {
    // SAF-362: off by default, so an update asks no child for location.
    final native = NativeFake();
    final cubit = ChildAppBlockCubit(native, RulesFake(), ProfileFake());
    await cubit.start();
    expect(cubit.state.locationSharing, isFalse);
    expect(cubit.state.locationReady, isTrue);
    expect(cubit.state.status, AppBlockStatus.active);
    await cubit.close();
  });
  test(
    'once a parent turns sharing on, setup asks for each location step',
    () async {
      final native = NativeFake()..sharing = true;
      final cubit = ChildAppBlockCubit(native, RulesFake(), ProfileFake());
      await cubit.start();
      // Limits run meanwhile: location is asked like battery, not before pairing.
      expect(native.starts, 1);
      expect(cubit.state.status, AppBlockStatus.needsPermissions);
      native.location = true;
      await cubit.onResumed();
      expect(cubit.state.status, AppBlockStatus.needsPermissions);
      native.backgroundLocation = true;
      await cubit.onResumed();
      expect(cubit.state.status, AppBlockStatus.needsPermissions);
      native.locationOn = true;
      await cubit.onResumed();
      expect(cubit.state.status, AppBlockStatus.active);
      // Switching location off again brings the step back on the next resume.
      native.locationOn = false;
      await cubit.onResumed();
      expect(cubit.state.status, AppBlockStatus.needsPermissions);
      await cubit.close();
    },
  );
  test(
    'a phone that never grants the exemption can skip, not lock the kid out',
    () async {
      final native = NativeFake()..battery = false;
      final cubit = ChildAppBlockCubit(native, RulesFake(), ProfileFake());
      await cubit.start();
      expect(cubit.state.status, AppBlockStatus.needsPermissions);
      await cubit.requestBatteryExemption();
      expect(cubit.state.batteryAsked, isTrue);
      await cubit.skipBatteryStep();
      expect(cubit.state.asksBattery, isFalse);
      expect(cubit.state.status, AppBlockStatus.active);
      await cubit.close();
    },
  );
  test('Done tapped while a resume check runs is not dropped', () async {
    final native = NativeFake()..autostart = true;
    final cubit = ChildAppBlockCubit(native, RulesFake(), ProfileFake());
    final resumed = cubit.onResumed();
    await cubit.confirmAutostart();
    // The first pass read autostart as missing; the queued pass sees Done.
    await resumed;
    expect(native.refreshes, 2);
    expect(cubit.state.status, AppBlockStatus.active);
    await cubit.close();
  });
  test('Android 14 and below never ask for the battery exemption', () async {
    // The overlay permission already lets the watchdog restart the service
    // there, so the step would be noise.
    final native = NativeFake()
      ..batteryStep = false
      ..battery = false;
    final cubit = ChildAppBlockCubit(native, RulesFake(), ProfileFake());
    await cubit.start();
    expect(cubit.state.asksBattery, isFalse);
    expect(cubit.state.status, AppBlockStatus.active);
    await cubit.close();
  });
  test(
    'first sync failure is visible; cached offline budgets remain usable',
    () async {
      final native = NativeFake()..failStart = true;
      final cubit = ChildAppBlockCubit(native, RulesFake(), ProfileFake());
      await cubit.start();
      expect(cubit.state.status, AppBlockStatus.error);
      native.cached = true;
      await cubit.onResumed();
      expect(cubit.state.status, AppBlockStatus.active);
      native.running = false;
      await cubit.onResumed();
      expect(cubit.state.status, AppBlockStatus.error);
      await cubit.close();
    },
  );
  test(
    'already granted permissions stay initial until profile and service finish',
    () async {
      final profile = DelayedProfileFake();
      final cubit = ChildAppBlockCubit(NativeFake(), RulesFake(), profile);
      final granted = cubit.stream.firstWhere((s) => s.hasAllPermissions);
      final pending = cubit.start();
      await granted;
      expect(cubit.state.status, AppBlockStatus.initial);
      expect(cubit.state.isChecking, isTrue);
      expect(cubit.state.showsSetup, isFalse);
      profile.ready.complete();
      await pending;
      expect(cubit.state.status, AppBlockStatus.active);
      expect(cubit.state.showsSetup, isFalse);
      await cubit.close();
    },
  );
  test('setup checklist is only for a confirmed gap or activation error', () {
    expect(const AppBlockState.initial().showsSetup, isFalse);
    expect(
      const AppBlockState(status: AppBlockStatus.unsupported).showsSetup,
      isFalse,
    );
    expect(
      const AppBlockState(status: AppBlockStatus.active).showsSetup,
      isFalse,
    );
    expect(
      const AppBlockState(status: AppBlockStatus.needsPermissions).showsSetup,
      isTrue,
    );
    expect(
      const AppBlockState(status: AppBlockStatus.error).showsSetup,
      isTrue,
    );
    expect(
      const AppBlockState(
        status: AppBlockStatus.initial,
        hasUsageAccess: true,
        hasOverlayPermission: true,
        hasDeviceAdmin: true,
        isChecking: true,
      ).showsSetup,
      isFalse,
    );
  });
  testWidgets(
    'reopen does not flash setup when permissions are already granted',
    (tester) async {
      getIt.registerSingleton<ScreenTimeService>(const ScreenTimeService());
      getIt.registerSingleton<AppBlockService>(const AppBlockService());
      addTearDown(getIt.reset);

      final profile = DelayedProfileFake();
      final cubit = ChildAppBlockCubit(NativeFake(), RulesFake(), profile);
      addTearDown(cubit.close);
      final granted = cubit.stream.firstWhere((s) => s.hasAllPermissions);
      final pending = cubit.start();
      await granted;
      await pumpAppBlockGate(tester, cubit);

      expect(find.text("Kid's phone"), findsNothing);
      expect(find.text('child-home'), findsOneWidget);

      profile.ready.complete();
      await pending;
      await tester.pump();
      expect(find.text("Kid's phone"), findsNothing);
      expect(find.text('child-home'), findsOneWidget);
    },
  );
  testWidgets('missing a permission still shows setup after the check', (
    tester,
  ) async {
    getIt.registerSingleton<ScreenTimeService>(const ScreenTimeService());
    getIt.registerSingleton<AppBlockService>(const AppBlockService());
    addTearDown(getIt.reset);

    final cubit = ChildAppBlockCubit(
      NativeFake()..usage = false,
      RulesFake(),
      ProfileFake(),
    );
    addTearDown(cubit.close);
    await cubit.start();
    await pumpAppBlockGate(tester, cubit);

    expect(find.text("Kid's phone"), findsOneWidget);
    expect(find.text('child-home'), findsNothing);
  });
}
