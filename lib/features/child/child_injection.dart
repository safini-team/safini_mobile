import 'package:safini/features/child/presentation/cubit/ios_usage_sharing_cubit.dart';
import 'package:safini/features/child/presentation/cubit/child_time_cubit.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/features/models/data/services/device_usage_service.dart';
import 'package:dio/dio.dart';
import 'package:safini/features/fini/kid/kid_fini.dart';
import 'package:get_it/get_it.dart';
import 'package:safini/features/child/data/datasources/child_remote_datasource.dart';
import 'package:safini/features/child/data/repositories/child_repository_impl.dart';
import 'package:safini/features/child/data/services/app_block_service.dart';
import 'package:safini/features/child/data/services/child_app_rules_service.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/domain/controllers/child_controller.dart';
import 'package:safini/features/child/domain/repositories/i_child_repository.dart';
import 'package:safini/features/child/presentation/cubit/app_block_cubit.dart';
import 'package:safini/features/child/presentation/cubit/child_cubit.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/tasks_cubit.dart';
import 'package:safini/features/child/presentation/cubit/profile_cubit.dart';
import 'package:safini/features/child/friends/friend.dart';
import 'package:safini/features/child/friends/friends_cubit.dart';
import 'package:safini/features/child/presentation/cubit/quest_cubit.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_cubit.dart';
import 'package:safini/features/child/presentation/cubit/home/home_cubit.dart';
import 'package:safini/features/common/profile/data/repositories/profile_repository.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart'
    as safini_profile;

void registerChildDependencies(GetIt sl) {
  // Data sources
  sl.registerLazySingleton<ChildRemoteDataSource>(
    () => ChildRemoteDataSource(sl<Dio>()),
  );

  // App-blocking services (child device enforces rules).
  // AppBlockService is Android-only; ScreenTimeService is the iOS counterpart.
  sl.registerLazySingleton<AppBlockService>(() => const AppBlockService());
  sl.registerLazySingleton<ScreenTimeService>(() => const ScreenTimeService());
  sl.registerLazySingleton<ChildAppRulesService>(
    () => ChildAppRulesService(sl<Dio>()),
  );

  sl.registerLazySingleton<IosUsageSharingCubit>(
    () => IosUsageSharingCubit(sl<ScreenTimeService>(), sl<Dio>()),
  );
  sl.registerLazySingleton<IosScreenTimeCubit>(
    () => IosScreenTimeCubit(
      sl<ScreenTimeService>(),
      sl<Dio>(),
      usageSharing: sl<IosUsageSharingCubit>(),
    ),
  );

  // Repositories
  sl.registerLazySingleton<IChildRepository>(
    () => ChildRepositoryImpl(sl<ChildRemoteDataSource>()),
  );

  // Controllers
  sl.registerLazySingleton<ChildController>(
    () => ChildController(sl<IChildRepository>()),
  );

  sl.registerLazySingleton<CoinsCubit>(() => CoinsCubit());

  sl.registerFactory<ChildCubit>(() => ChildCubit(sl<ChildController>()));
  sl.registerFactory<ChildHomeCubit>(() => ChildHomeCubit());
  sl.registerFactory<ChildAppBlockCubit>(
    () => ChildAppBlockCubit(
      sl<AppBlockService>(),
      sl<ChildAppRulesService>(),
      sl<safini_profile.ProfileController>(),
    ),
  );
  sl.registerFactory<TasksCubit>(
    () => TasksCubit(
      sl<CoinsCubit>(),
      sl<safini_profile.ProfileController>(),
      sl<IChildRepository>(),
    ),
  );
  sl.registerFactory<ProfileCubit>(
    () => ProfileCubit(
      sl<ChildController>(),
      sl<ProfileRepository>(),
      sl<CoinsCubit>(),
      sl<Dio>(),
    ),
  );
  sl.registerFactory<AvatarCubit>(
    () => AvatarCubit(
      sl<CoinsCubit>(),
      sl<Dio>(),
      sl<safini_profile.ProfileController>(),
    ),
  );
  sl.registerFactory<ChildTimeCubit>(
    () => ChildTimeCubit(
      sl<DeviceUsageService>(),
      sl<ChildAppRulesService>(),
      sl<safini_profile.ProfileController>(),
      fini: KidFiniApiService(sl<Dio>()),
    ),
  );
  sl.registerFactory<QuestCubit>(
    () => QuestCubit(
      sl<safini_profile.ProfileController>(),
      sl<IChildRepository>(),
    ),
  );
  sl.registerFactory<FriendsCubit>(
    () =>
        FriendsCubit(sl<FriendsApi>(), sl<safini_profile.ProfileController>()),
  );
  sl.registerFactory<RewardStoreCubit>(
    () => RewardStoreCubit(
      sl<CoinsCubit>(),
      sl<Dio>(),
      sl<safini_profile.ProfileController>(),
    ),
  );
}
