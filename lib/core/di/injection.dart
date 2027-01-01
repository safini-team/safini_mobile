import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:safini/features/closed_mode/closed_mode.dart';
import 'package:safini/features/pause/child_pause.dart';
import 'package:safini/core/app/app_router.dart';
import 'package:safini/core/app_icons/app_icon_cache.dart';
import 'package:safini/core/code_push/code_push_info.dart';
import 'package:safini/core/config/supabase_config.dart';
import 'package:safini/core/invites/pending_invite.dart';
import 'package:safini/core/network/dio_network.dart';
import 'package:safini/core/notifications/push_service.dart';
import 'package:safini/core/notifications/push_deep_links.dart';
import 'package:safini/core/utils/constants/app_constants.dart';
import 'package:safini/core/version_gate/version_gate_cubit.dart';
import 'package:safini/core/version_gate/version_policy_client.dart';
import 'package:safini/core/version_gate/version_policy_store.dart';
import 'package:safini/core/version_gate/version_update_launcher.dart';
import 'package:safini/features/child/snow_return/snow_visits.dart';
import 'package:safini/features/onboarding/onboarding_store.dart';
import 'package:safini/features/app_rating/app_rating_service.dart';
import 'package:safini/features/child/child_injection.dart';
import 'package:safini/features/child/data/services/app_block_service.dart';
import 'package:safini/features/common/common_injection.dart';
import 'package:safini/features/models/data/services/device_usage_service.dart';
import 'package:safini/features/parent/parent_injection.dart';
import 'package:safini/features/child/friends/friend.dart';
import 'package:safini/features/prizes/prize.dart';
import 'package:safini/features/signout/signout_request.dart';
import 'package:safini/features/subscription/family_plan.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:safini/features/subscription/pro_store.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/share_win/win_cubit.dart';
import 'package:safini/features/share_win/win_store.dart';

final GetIt getIt = GetIt.instance;

bool _sharedPreferencesPluginAvailable = false;

/// Whether the native `shared_preferences` plugin responded (used by Supabase bootstrap).
bool get isSharedPreferencesPluginAvailable =>
    _sharedPreferencesPluginAvailable;

/// Awaits [SharedPreferences.getInstance], registers it when available, then registers all dependencies.
Future<void> configureDependencies({bool firebaseReady = false}) async {
  try {
    final preferences = await SharedPreferences.getInstance();
    _sharedPreferencesPluginAvailable = true;
    // SAF-150 migration: Supabase persists the complete rotating session.
    // Delete the app's obsolete second access-token copy without touching the
    // real Supabase session, so stale bearer tokens cannot survive upgrades.
    await preferences.remove(AppConstants.accessToken);
    if (!getIt.isRegistered<SharedPreferences>()) {
      getIt.registerSingleton<SharedPreferences>(preferences);
    }
  } on MissingPluginException catch (e, st) {
    _sharedPreferencesPluginAvailable = false;
    debugPrint(
      'SharedPreferences plugin missing ($e). Continuing without it — '
      'Supabase will use in-memory auth storage until you do a full native '
      'rebuild (flutter clean; on iOS: cd ios && pod install).\n$st',
    );
  }

  if (!getIt.isRegistered<AppRouter>()) {
    getIt.registerLazySingleton<AppRouter>(AppRouter.new);
  }

  // Shared Dio setup for feature data sources that rely on API base options
  // and auth interceptors.
  if (!getIt.isRegistered<Dio>()) {
    DioNetwork.initDio();
    getIt.registerLazySingleton<Dio>(() => DioNetwork.appAPI);
  }

  // App icons for both shells: the launcher's own on a child's Android phone,
  // the child's uploaded copies everywhere else.
  if (!getIt.isRegistered<AppIconCache>()) {
    getIt.registerLazySingleton<AppIconCache>(
      () => AppIconCache.api(
        getIt<Dio>(),
        loadLocal: (packageName) =>
            getIt<AppBlockService>().appIcon(packageName),
      ),
    );
  }

  if (!getIt.isRegistered<DeviceUsageService>()) {
    getIt.registerLazySingleton<DeviceUsageService>(
      () => DeviceUsageService(getIt<Dio>()),
    );
  }

  if (!getIt.isRegistered<PushDeepLinks>()) {
    getIt.registerLazySingleton<PushDeepLinks>(PushDeepLinks.new);
  }

  // The invite from a tapped link, until it is accepted or declined.
  if (!getIt.isRegistered<PendingInvite>()) {
    getIt.registerLazySingleton<PendingInvite>(
      () => PendingInvite(
        getIt.isRegistered<SharedPreferences>()
            ? getIt<SharedPreferences>()
            : null,
      ),
    );
  }

  // Both shells: the parent prices prizes, the child asks for them.
  if (!getIt.isRegistered<PrizeApi>()) {
    getIt.registerLazySingleton<PrizeApi>(() => PrizeApi(getIt<Dio>()));
    getIt.registerLazySingleton<SignoutApi>(() => SignoutApi(getIt<Dio>()));
  }
  // Parent: "Pause now" on Today.
  if (!getIt.isRegistered<ChildPauseApi>()) {
    getIt.registerLazySingleton<ChildPauseApi>(
      () => ChildPauseApi(getIt<Dio>()),
    );
  }
  // Parent: closed app mode (SAF-369).
  if (!getIt.isRegistered<ClosedModeApi>()) {
    getIt.registerLazySingleton<ClosedModeApi>(
      () => ClosedModeApi(getIt<Dio>()),
    );
  }
  if (!getIt.isRegistered<FriendsApi>()) {
    getIt.registerLazySingleton<FriendsApi>(() => FriendsApi(getIt<Dio>()));
  }

  // Share-a-win cards on the parent's Today.
  if (!getIt.isRegistered<WinApi>()) {
    getIt.registerLazySingleton<WinApi>(() => WinApi(getIt<Dio>()));
    getIt.registerLazySingleton<WinStore>(
      () => WinStore(
        getIt.isRegistered<SharedPreferences>()
            ? getIt<SharedPreferences>()
            : null,
      ),
    );
  }

  // Shorebird: which OTA patch is running (docs/shorebird.md).
  if (!getIt.isRegistered<CodePushInfo>()) {
    getIt.registerLazySingleton<CodePushInfo>(CodePushInfo.new);
  }

  // Safini Pro (SAF-213). One cubit for the whole parent session, so a
  // renewal or a purchase finished on another screen updates the plan.
  // Only iOS sells; Android reads the plan and buys nothing (SAF-216).
  if (!getIt.isRegistered<ProCubit>()) {
    getIt.registerLazySingleton<PlanApi>(() => PlanApi(getIt<Dio>()));
    getIt.registerLazySingleton<ProCubit>(
      () => ProCubit(
        api: getIt<PlanApi>(),
        currentUserId: () => Supabase.instance.client.auth.currentUser?.id,
        store: !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS
            ? RevenueCatProStore(SupabaseConfig.revenueCatIosKey)
            : null,
      ),
    );
  }

  // Onboarding answers before sign-in (SAF-298).
  if (!getIt.isRegistered<IntroStore>() &&
      getIt.isRegistered<SharedPreferences>()) {
    getIt.registerLazySingleton<IntroStore>(
      () => IntroStore(getIt<SharedPreferences>()),
    );
  }

  // Store rating prompt after the parent's third approved task.
  if (!getIt.isRegistered<AppRatingService>()) {
    getIt.registerLazySingleton<AppRatingService>(
      () => AppRatingService(
        getIt.isRegistered<SharedPreferences>()
            ? getIt<SharedPreferences>()
            : null,
      ),
    );
  }

  if (!getIt.isRegistered<VersionPolicyClient>()) {
    getIt.registerLazySingleton<VersionPolicyClient>(
      () => VersionPolicyClient(getIt<Dio>()),
    );
    getIt.registerLazySingleton<VersionPolicyStore>(
      () => VersionPolicyStore(
        getIt.isRegistered<SharedPreferences>()
            ? getIt<SharedPreferences>()
            : null,
      ),
    );
    getIt.registerLazySingleton<VersionUpdateLauncher>(
      VersionUpdateLauncher.new,
    );
    getIt.registerLazySingleton<VersionGateCubit>(
      () => VersionGateCubit(
        client: getIt<VersionPolicyClient>(),
        store: getIt<VersionPolicyStore>(),
        launcher: getIt<VersionUpdateLauncher>(),
      ),
    );
  }

  if (!getIt.isRegistered<OnboardingStore>()) {
    getIt.registerLazySingleton<OnboardingStore>(
      () => OnboardingStore(
        getIt.isRegistered<SharedPreferences>()
            ? getIt<SharedPreferences>()
            : null,
      ),
    );
  }

  if (!getIt.isRegistered<SnowVisits>()) {
    getIt.registerLazySingleton<SnowVisits>(
      () => SnowVisits(
        getIt.isRegistered<SharedPreferences>()
            ? getIt<SharedPreferences>()
            : null,
      ),
    );
  }

  // Only registered when Firebase actually came up. Everything that uses it
  // checks isRegistered first, so a build without the config files behaves
  // exactly as it did before push existed.
  if (firebaseReady && !getIt.isRegistered<PushService>()) {
    getIt.registerLazySingleton<PushService>(
      () => PushService(
        getIt<Dio>(),
        FirebaseMessaging.instance,
        getIt<PushDeepLinks>(),
      ),
    );
  }

  registerCommonDependencies(getIt);
  registerChildDependencies(getIt);
  registerParentDependencies(getIt);
}
