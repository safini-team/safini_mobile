import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';
import 'package:safini/features/parent/data/services/parent_app_blocking_service.dart';
import 'package:safini/features/parent/presentation/cubit/parent_installed_apps_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_installed_apps_state.dart';

/// SAF-191: for a child on an iPhone, "Add an app limit" said the apps show up
/// once the child opens Safini. An iPhone never sends that list, so the parent
/// waited forever.
class _Service extends Fake implements ParentAppBlockingService {
  _Service({
    required this.ios,
    this.apps = const [],
    this.inventory = const IosAppInventory(),
  });

  final bool ios;
  final List<InstalledApp> apps;
  final IosAppInventory inventory;
  int iosChecks = 0;

  @override
  Future<Either<Failure, IosAppInventory>> fetchIosInstalledApps(
    String childId,
  ) async => Right(inventory);

  @override
  Future<Either<Failure, InstalledAppsSnapshot>> fetchInstalledApps(
    String childId,
  ) async => Right(InstalledAppsSnapshot(apps: apps));

  @override
  Future<bool> isIosDevice(
    String childId, {
    DateTime? installedAppsUpdatedAt,
  }) async {
    iosChecks++;
    return ios;
  }
}

void main() {
  test(
    'an authorized iPhone shows every reported app instead of the catalog or old Android list',
    () async {
      final inventory = IosAppInventory.fromJson({
        'availability': 'available',
        'updated_at': '2026-10-20T12:00:00Z',
        'apps': List.generate(
          23,
          (i) => {
            'bundle_identifier': 'com.example.ios$i',
            'app_name': 'iPhone $i',
            'app_slug': 'ios:com.example.ios$i',
          },
        ),
      });
      final cubit = ParentInstalledAppsCubit(
        _Service(
          ios: true,
          inventory: inventory,
          apps: const [
            InstalledApp(
              packageName: 'com.android.old',
              appName: 'Old Android',
            ),
          ],
        ),
      );
      await cubit.load('qa');
      final state = cubit.state as ParentInstalledAppsLoaded;
      expect(state.apps, hasLength(23));
      expect(
        state.apps.any((app) => app.packageName == 'com.android.old'),
        isFalse,
      );
      expect(state.iosInventory?.available, isTrue);
      await cubit.close();
    },
  );
  test('an empty list on an iPhone is marked as iOS', () async {
    final cubit = ParentInstalledAppsCubit(_Service(ios: true));
    await cubit.load('laylo');
    final state = cubit.state as ParentInstalledAppsLoaded;
    expect(state.isEmpty, isTrue);
    expect(state.iosDevice, isTrue);
  });

  test('an Android child that has not synced yet is not', () async {
    final cubit = ParentInstalledAppsCubit(_Service(ios: false));
    await cubit.load('aziz');
    expect((cubit.state as ParentInstalledAppsLoaded).iosDevice, isFalse);
  });

  test('an Android snapshot checks for a more recent iPhone report', () async {
    final service = _Service(
      ios: false,
      apps: const [
        InstalledApp(packageName: 'com.android.chrome', appName: 'Chrome'),
      ],
    );
    final cubit = ParentInstalledAppsCubit(service);
    await cubit.load('aziz');
    expect((cubit.state as ParentInstalledAppsLoaded).apps, hasLength(1));
    expect(service.iosChecks, 1);
    expect((cubit.state as ParentInstalledAppsLoaded).iosDevice, isFalse);
  });
  test('a newer iPhone report overrides an old Android inventory', () async {
    final service = _Service(
      ios: true,
      apps: const [
        InstalledApp(packageName: 'com.android.chrome', appName: 'Chrome'),
      ],
    );
    final cubit = ParentInstalledAppsCubit(service);
    await cubit.load('qa');
    expect((cubit.state as ParentInstalledAppsLoaded).iosDevice, isTrue);
    await cubit.close();
  });

  test('picker platform follows the latest device observation', () async {
    var iosDate = '2026-10-19T10:00:00Z';
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) => handler.resolve(
            Response(
              requestOptions: request,
              data: {'platform': 'ios', 'updated_at': iosDate},
            ),
          ),
        ),
      );
    final service = ParentAppBlockingService(dio);
    expect(await service.isIosDevice('qa'), isTrue);
    expect(
      await service.isIosDevice(
        'qa',
        installedAppsUpdatedAt: DateTime.parse('2026-10-19T09:00:00Z'),
      ),
      isTrue,
    );
    expect(
      await service.isIosDevice(
        'qa',
        installedAppsUpdatedAt: DateTime.parse('2026-10-19T11:00:00Z'),
      ),
      isFalse,
    );
    dio.close();
  });

  test('before any report, the onboarding answer picks iPhone', () async {
    String? kidPhone = 'ios';
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) => handler.resolve(
            Response(
              requestOptions: request,
              data: request.path.endsWith('/families/current')
                  ? {'kid_phone': kidPhone}
                  : null,
            ),
          ),
        ),
      );
    final service = ParentAppBlockingService(dio);
    expect(await service.isIosDevice('qa'), isTrue);
    // A synced Android list wins over the answer.
    expect(
      await service.isIosDevice(
        'qa',
        installedAppsUpdatedAt: DateTime.parse('2026-10-19T09:00:00Z'),
      ),
      isFalse,
    );
    kidPhone = 'android';
    expect(await service.isIosDevice('qa'), isFalse);
    dio.close();
  });

  test('an unknown iPhone report date does not hide a newer Android list', () async {
    const iosDate = 'unknown';
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) => handler.resolve(
            Response(
              requestOptions: request,
              data: {'platform': 'ios', 'updated_at': iosDate},
            ),
          ),
        ),
      );
    final service = ParentAppBlockingService(dio);
    expect(
      await service.isIosDevice(
        'qa',
        installedAppsUpdatedAt: DateTime.parse('2026-10-19T09:00:00Z'),
      ),
      isFalse,
    );
    dio.close();
  });
}
