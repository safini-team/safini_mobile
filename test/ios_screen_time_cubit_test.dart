import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';

class Native extends ScreenTimeService {
  @override
  bool get isSupported => true;
  int installations = 0;
  ScreenTimeException? configurationFailure;
  bool statusUnavailable = false;
  ScreenTimeMember? member;
  final List<ScreenTimeMember> authorizeCalls = [];
  IosAppInventory inventory = const IosAppInventory(
    availability: 'unsupported',
  );
  Completer<IosAppInventory>? inventoryPending;
  int bindings = 0;
  ScreenTimeException? bindingFailure;
  @override
  Future<IosAppInventory> installedAppInventory(String childId) async =>
      inventoryPending == null ? inventory : inventoryPending!.future;
  @override
  Future<Map<String, dynamic>> bindAppInventory(
    String childId,
    IosAppInventory inventory,
  ) async {
    bindings++;
    if (bindingFailure != null) throw bindingFailure!;
    return status;
  }

  Map<String, dynamic>? estimate;
  final List<bool?> trackingCalls = [];
  @override
  Future<Map<String, dynamic>?> usageTracking({bool? enabled}) async {
    trackingCalls.add(enabled);
    return enabled == true ? estimate : null;
  }

  /// When set, authorization throws a `ScreenTimeException` with this
  /// code when the device user cannot complete standalone authorization.
  String? authFailure;
  Map<String, dynamic> status = {
    'authorization': 'approved',
    'child_id': 'child',
    'selected_applications': 1,
    'selected_categories': 0,
    'shield_active': false,
    'monitoring_active': true,
    'mapped_slugs': ['roblox'],
    'policy_loaded': true,
    'all_mapped': true,
    'private_token': 'never-upload',
  };
  @override
  Future<Map<String, dynamic>> releaseStatus() async {
    if (statusUnavailable) {
      throw const ScreenTimeException('unavailable', 'no native observation');
    }
    return status;
  }

  @override
  Future<Map<String, dynamic>> configurePolicy(
    Map<String, dynamic> policy,
  ) async {
    installations++;
    if (configurationFailure != null) throw configurationFailure!;
    return status;
  }

  @override
  Future<ScreenTimeAuthStatus> requestAuthorization({
    ScreenTimeMember member = ScreenTimeMember.individual,
  }) async {
    this.member = member;
    authorizeCalls.add(member);
    if (authFailure != null) {
      throw ScreenTimeException(authFailure!, 'rejected');
    }
    return ScreenTimeAuthStatus.approved;
  }
}

void main() {
  late Dio dio;
  late Native native;
  late IosScreenTimeCubit cubit;
  late List<RequestOptions> requests;
  late bool ruleLimited;
  setUp(() {
    native = Native();
    requests = [];
    ruleLimited = true;
    dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          requests.add(request);
          handler.resolve(
            Response(
              requestOptions: request,
              data: request.method == 'GET'
                  ? {
                      'child_id': 'child',
                      'apps': [
                        {
                          'app_slug': 'roblox',
                          'display_name': 'Roblox',
                          'is_limited': ruleLimited,
                        },
                      ],
                    }
                  : {},
            ),
          );
        },
      ),
    );
    cubit = IosScreenTimeCubit(native, dio);
  });
  tearDown(() => cubit.close());
  test('app time is uploaded only after the child agreed to share it', () async {
    native.estimate = {
      'child_id': 'child',
      'usage_date': '2026-11-13',
      'family_timezone': 'Asia/Bishkek',
      'total_minutes': 45,
      'apps': [
        {'app_slug': 'roblox', 'used_minutes': 30, 'private_token': 'x'},
      ],
    };
    var consent = false;
    dio.interceptors.clear();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          requests.add(request);
          final sharing = request.path.endsWith('ios-usage-sharing');
          if (sharing && request.method == 'PUT') {
            consent = (request.data as Map)['enabled'] as bool;
          }
          handler.resolve(
            Response(
              requestOptions: request,
              data: sharing
                  ? {'enabled': consent, 'consent_id': consent ? 'grant' : null}
                  : {
                      'child_id': 'child',
                      'apps': [
                        {'app_slug': 'roblox', 'is_limited': true},
                      ],
                    },
            ),
          );
        },
      ),
    );
    await cubit.start('child');
    expect(cubit.usageSharing, isFalse);
    expect(native.trackingCalls, [false]);
    expect(requests.where((r) => r.path.endsWith('ios-usage')), isEmpty);

    await cubit.setUsageSharing(true);
    expect(cubit.usageSharing, isTrue);
    expect(native.trackingCalls.last, isTrue);
    final upload = requests.singleWhere((r) => r.path.endsWith('ios-usage'));
    final body = Map<String, dynamic>.from(upload.data as Map)
      ..remove('source_updated_at');
    expect(body, {
      'consent_id': 'grant',
      'usage_date': '2026-11-13',
      'family_timezone': 'Asia/Bishkek',
      'source': 'threshold_estimate',
      'total_seconds': 2700,
      'apps': [
        {'app_slug': 'roblox', 'used_seconds': 1800},
      ],
    });
  });
  test(
    'every authorized installed app reaches the separate endpoint and binds locally',
    () async {
      native.inventory = IosAppInventory.fromJson({
        'availability': 'available',
        'apps': List.generate(
          25,
          (i) => {
            'bundle_identifier': 'com.example.game$i',
            'app_name': 'Game $i',
            'token': 'private',
          },
        ),
      });
      dio.interceptors.clear();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) {
            requests.add(request);
            handler.resolve(
              Response(
                requestOptions: request,
                data: request.path.endsWith('ios-installed-apps')
                    ? {
                        'availability': 'available',
                        'apps': List.generate(
                          25,
                          (i) => {
                            'bundle_identifier': 'com.example.game$i',
                            'app_name': 'Game $i',
                            'app_slug': 'ios:com.example.game$i',
                          },
                        ),
                      }
                    : request.method == 'GET'
                    ? {'child_id': 'child', 'apps': []}
                    : {},
              ),
            );
          },
        ),
      );
      await cubit.start('child');
      final upload = requests.singleWhere(
        (r) => r.path.endsWith('ios-installed-apps'),
      );
      expect(upload.data['apps'], hasLength(25));
      expect(upload.data.toString(), isNot(contains('private')));
      expect(native.bindings, 1);
      expect(native.installations, 2);
      expect(cubit.state.inventory?.apps, hasLength(25));
      expect(cubit.state.syncFailed, isFalse);
      native.bindingFailure = const ScreenTimeException(
        'invalid_selection',
        'The confirmed app list does not match the native enumeration.',
      );
      await cubit.refresh();
      expect(cubit.state.inventorySyncFailed, isTrue);
      expect(cubit.state.syncFailed, isTrue);
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
    },
  );
  test(
    'data-access rejection reports status without clearing the server snapshot',
    () async {
      native.inventory = const IosAppInventory(
        availability: 'permission_required',
      );
      await cubit.start('child');
      final upload = requests.singleWhere(
        (r) => r.path.endsWith('ios-installed-apps'),
      );
      expect(upload.data, {'availability': 'permission_required'});
      expect(native.bindings, 0);
      expect(cubit.state.inventory?.available, isFalse);
    },
  );
  test(
    'sign-out during enumeration cannot upload or bind the previous child inventory',
    () async {
      native.inventoryPending = Completer<IosAppInventory>();
      final started = cubit.start('child');
      for (var i = 0; i < 10 && native.installations == 0; i++) {
        await Future<void>.delayed(Duration.zero);
      }
      cubit.endSession();
      native.inventoryPending!.complete(
        const IosAppInventory(availability: 'available'),
      );
      await started;
      expect(
        requests.where((r) => r.path.endsWith('ios-installed-apps')),
        isEmpty,
      );
      expect(native.bindings, 0);
    },
  );
  test(
    'inventory endpoint failure preserves working saved-rule enforcement',
    () async {
      dio.interceptors.insert(
        0,
        InterceptorsWrapper(
          onRequest: (request, handler) {
            if (request.path.endsWith('ios-installed-apps')) {
              handler.reject(DioException(requestOptions: request));
            } else {
              handler.next(request);
            }
          },
        ),
      );
      await cubit.start('child');
      expect(cubit.state.inventorySyncFailed, isTrue);
      expect(cubit.state.syncFailed, isFalse);
      expect(cubit.state.ready, isTrue);
      expect(cubit.canPurchase('child', 'roblox'), isTrue);
      expect(native.bindings, 0);
      expect(requests.last.path, endsWith('screen-time-status'));
    },
  );
  test(
    'only operational fields reach the database; mapped IDs and tokens stay local',
    () async {
      await cubit.start('child');
      expect(cubit.state.ready, isTrue);
      expect(cubit.canPurchase('child', 'roblox'), isTrue);
      expect(cubit.canPurchase('different-child', 'roblox'), isFalse);
      final body = requests.last.data as Map;
      expect(body.keys.toSet(), {
        'platform',
        'authorization',
        'selected_applications',
        'selected_categories',
        'shield_active',
        'monitoring_active',
      });
      expect(native.installations, 1);
    },
  );
  test('offline refresh keeps cached protection and exposes retry', () async {
    await cubit.start('child');
    dio.interceptors.clear();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (r, h) => h.reject(DioException(requestOptions: r)),
      ),
    );
    await cubit.refresh();
    expect(cubit.state.ready, isTrue);
    expect(cubit.state.syncFailed, isTrue);
    expect(cubit.canPurchase('child', 'roblox'), isFalse);
    expect(native.installations, 1);
  });
  test(
    'inactive rules open child mode; enabling a cap requires linking again',
    () async {
      ruleLimited = false;
      native.status = {
        ...native.status,
        'required_slugs': <String>[],
        'mapped_slugs': <String>[],
        'selected_applications': 0,
        'monitoring_active': false,
      };
      await cubit.start('child');
      expect(cubit.state.ready, isTrue);
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
      ruleLimited = true;
      native.status = {
        ...native.status,
        'required_slugs': ['roblox'],
        'all_mapped': false,
      };
      await cubit.refresh();
      expect(cubit.state.ready, isFalse);
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
      native.status = {
        ...native.status,
        'all_mapped': true,
        'mapped_slugs': ['roblox'],
      };
      await cubit.refresh();
      expect(
        cubit.state.ready,
        isFalse,
        reason: 'a link without monitoring is not ready',
      );
      native.status = {...native.status, 'monitoring_active': true};
      await cubit.refresh();
      expect(cubit.state.ready, isTrue);
      expect(cubit.canPurchase('child', 'roblox'), isTrue);
    },
  );
  test(
    'native observation failure cannot give an old report a fresh server timestamp',
    () async {
      await cubit.start('child');
      final before = requests.length;
      native.statusUnavailable = true;
      await cubit.refresh();
      expect(requests.length, before);
      expect(cubit.state.syncFailed, isTrue);
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
    },
  );
  test(
    'authorization without a configured policy cannot bypass setup',
    () async {
      native.status = {
        ...native.status,
        'policy_loaded': false,
        'all_mapped': false,
      };
      await cubit.start('child');
      expect(cubit.state.ready, isFalse);
    },
  );
  test(
    'cold offline start restores installed rules without allowing redemption',
    () async {
      native.status = {
        ...native.status,
        'rules': [
          {'app_slug': 'roblox', 'display_name': 'Roblox', 'is_blocked': false},
        ],
      };
      dio.interceptors.clear();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (r, h) => h.reject(DioException(requestOptions: r)),
        ),
      );
      await cubit.start('child');
      expect(cubit.state.ready, isTrue);
      expect(cubit.state.rules.single['app_slug'], 'roblox');
      expect(cubit.state.syncFailed, isTrue);
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
    },
  );
  test(
    'a failed policy fetch still reports revocation to the parent',
    () async {
      native.status = {
        ...native.status,
        'authorization': 'denied',
        'monitoring_active': false,
      };
      dio.interceptors.clear();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (r, h) {
            requests.add(r);
            if (r.method == 'GET') {
              h.reject(DioException(requestOptions: r));
            } else {
              h.resolve(Response(requestOptions: r, data: {}));
            }
          },
        ),
      );
      await cubit.start('child');
      expect(requests.last.method, 'PUT');
      expect(requests.last.data['authorization'], 'denied');
      expect(cubit.state.ready, isFalse);
      expect(cubit.state.syncFailed, isTrue);
    },
  );
  test(
    'failed native installation reports the installed policy and requires retry',
    () async {
      native.configurationFailure = const ScreenTimeException(
        'policy_failed',
        'monitor unavailable',
      );
      native.status = {
        ...native.status,
        'all_mapped': false,
        'monitoring_active': false,
        'rules': [],
      };
      await cubit.start('child');
      expect(requests.last.method, 'PUT');
      expect(requests.last.data['monitoring_active'], isFalse);
      expect(cubit.state.rules, isEmpty);
      expect(cubit.state.errorCode, 'policy_failed');
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
    },
  );
  test(
    'a partial selection cannot spend coins even with an active schedule',
    () async {
      native.status = {...native.status, 'all_mapped': false};
      await cubit.start('child');
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
    },
  );
  test(
    'authorization explicitly uses standalone device-user approval',
    () async {
      await cubit.start('child');
      await cubit.authorize();
      expect(native.member, ScreenTimeMember.individual);
    },
  );
  test(
    'a standalone authorization rejection is surfaced without changing roles',
    () async {
      native.authFailure = 'invalid_account';
      await cubit.start('child');
      await cubit.authorize();
      expect(native.authorizeCalls, [ScreenTimeMember.individual]);
      expect(cubit.state.errorCode, 'invalid_account');
    },
  );
  test(
    'a non-account authorization failure is surfaced, not retried',
    () async {
      native.authFailure = 'restricted';
      await cubit.start('child');
      await cubit.authorize();
      expect(native.authorizeCalls, [ScreenTimeMember.individual]);
      expect(cubit.state.errorCode, 'restricted');
    },
  );
  test(
    'late policy response after sign-out cannot reinstall the old child policy',
    () async {
      final pending = Completer<void>();
      dio.interceptors.clear();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (r, h) async {
            await pending.future;
            h.resolve(
              Response(
                requestOptions: r,
                data: {'child_id': 'child', 'apps': []},
              ),
            );
          },
        ),
      );
      final started = cubit.start('child');
      await Future<void>.delayed(Duration.zero);
      cubit.endSession();
      pending.complete();
      await started;
      expect(native.installations, 0);
      expect(cubit.state.ready, isFalse);
    },
  );
  test(
    'a policy bound to a different child cannot enable purchases offline',
    () async {
      native.status = {...native.status, 'child_id': 'other-child'};
      dio.interceptors.clear();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (r, h) => h.reject(DioException(requestOptions: r)),
        ),
      );
      await cubit.start('child');
      expect(cubit.state.ready, isFalse);
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
    },
  );
  test(
    'exhausted global cap prevents spending coins on unusable minutes',
    () async {
      native.status = {...native.status, 'global_blocked': true};
      await cubit.start('child');
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
    },
  );
  test(
    'opens on the cached device policy before the network sync finishes',
    () async {
      final policy = Completer<void>();
      dio.interceptors.clear();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (r, h) async {
            if (r.method == 'GET') await policy.future;
            h.resolve(
              Response(
                requestOptions: r,
                data: r.method == 'GET'
                    ? {
                        'child_id': 'child',
                        'apps': [
                          {'app_slug': 'roblox', 'is_limited': true},
                        ],
                      }
                    : {},
              ),
            );
          },
        ),
      );
      final started = cubit.start('child');
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.ready, isTrue);
      expect(cubit.state.busy, isTrue);
      // Spending waits for the fresh policy.
      expect(cubit.canPurchase('child', 'roblox'), isFalse);
      policy.complete();
      await started;
      expect(cubit.state.ready, isTrue);
      expect(cubit.state.busy, isFalse);
    },
  );
}
