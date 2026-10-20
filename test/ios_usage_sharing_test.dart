import 'package:safini/features/models/data/services/device_usage_service.dart';
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/presentation/cubit/ios_usage_sharing_cubit.dart';
import 'package:safini/features/models/domain/models/device_usage.dart';

class _Native extends ScreenTimeService {
  @override
  bool get isSupported => true;
  int reads = 0;
  Completer<Map<String, dynamic>>? pending;
  Map<String, dynamic> snapshot = {
    'availability': 'available',
    'child_id': 'qa',
    'family_timezone': 'UTC+06:00',
    'usage_date': '2026-10-21',
    'source_updated_at': '2026-10-20T19:00:00Z',
    'private_token': 'never-send',
    'apple_id': 'never-send',
    'apps': [
      {
        'bundle_identifier': 'com.google.ios.youtube',
        'app_name': 'YouTube',
        'used_seconds': 799,
        'token': 'never-send',
      },
    ],
  };
  @override
  Future<Map<String, dynamic>> authorizedUsage(
    String childId,
    String zone,
  ) async {
    reads++;
    return pending == null ? snapshot : pending!.future;
  }
}

Future<void> settle() async {
  for (var i = 0; i < 10; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  late Dio dio;
  late _Native native;
  late IosUsageSharingCubit cubit;
  late List<RequestOptions> calls;
  var enabled = false, uploadFailed = false;
  setUp(() {
    calls = [];
    enabled = false;
    uploadFailed = false;
    dio = Dio();
    native = _Native();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (r, h) {
          calls.add(r);
          if (r.path.endsWith('/ios-usage-sharing')) {
            if (r.method == 'PUT') enabled = (r.data as Map)['enabled'] == true;
            h.resolve(
              Response(
                requestOptions: r,
                data: {
                  'child_id': 'qa',
                  'enabled': enabled,
                  'consent_id': enabled ? 'qa-consent' : null,
                },
              ),
            );
          } else if (uploadFailed) {
            h.reject(
              DioException(
                requestOptions: r,
                type: DioExceptionType.connectionError,
              ),
            );
          } else {
            h.resolve(Response(requestOptions: r, data: {'accepted': true}));
          }
        },
      ),
    );
    cubit = IosUsageSharingCubit(native, dio);
  });
  tearDown(() => cubit.close());

  test('default off never reads or uploads personal activity', () async {
    cubit.bind('qa', 'UTC+06:00');
    await settle();
    expect(native.reads, 0);
    expect(cubit.state.enabled, false);
    expect(calls.every((r) => r.method == 'GET'), true);
  });
  test(
    'explicit opt-in sends only app identities and cumulative seconds',
    () async {
      cubit.bind('qa', 'UTC+06:00');
      await settle();
      await cubit.setEnabled(true);
      final upload = calls.singleWhere((r) => r.path.endsWith('/ios-usage'));
      expect((upload.data as Map).keys.toSet(), {
        'consent_id',
        'usage_date',
        'family_timezone',
        'source_updated_at',
        'apps',
      });
      expect((upload.data['apps'] as List).single, {
        'bundle_identifier': 'com.google.ios.youtube',
        'app_name': 'YouTube',
        'used_seconds': 799,
      });
      expect(upload.data.toString(), isNot(contains('never-send')));
      expect(cubit.state.availability, 'available');
    },
  );
  test(
    'sign-out while native read is pending never uploads its result',
    () async {
      enabled = true;
      native.pending = Completer();
      cubit.bind('qa', 'UTC+06:00');
      await settle();
      expect(native.reads, 1);
      cubit.endSession();
      native.pending!.complete(native.snapshot);
      await settle();
      expect(calls.where((r) => r.path.endsWith('/ios-usage')), isEmpty);
      expect(cubit.state.enabled, false);
    },
  );
  test(
    'stop sharing cancels an in-flight export before it can publish',
    () async {
      enabled = true;
      native.pending = Completer();
      cubit.bind('qa', 'UTC+06:00');
      await settle();
      await cubit.setEnabled(false);
      expect(enabled, false);
      native.pending!.complete(native.snapshot);
      await settle();
      expect(calls.where((r) => r.path.endsWith('/ios-usage')), isEmpty);
      expect(cubit.state.enabled, false);
    },
  );
  test('missing data does not replace a report with false zeroes', () async {
    enabled = true;
    native.snapshot = {'availability': 'unavailable'};
    cubit.bind('qa', 'UTC+06:00');
    await settle();
    expect(calls.where((r) => r.path.endsWith('/ios-usage')), isEmpty);
    expect(cubit.state.failed, true);
  });
  test(
    'native permission revocation stops sharing instead of reusing old access',
    () async {
      enabled = true;
      native.snapshot = {'availability': 'permission_required'};
      cubit.bind('qa', 'UTC+06:00');
      await settle();
      expect(enabled, false);
      expect(cubit.state.availability, 'permission_required');
      expect(calls.where((r) => r.path.endsWith('/ios-usage')), isEmpty);
    },
  );
  test(
    'failed upload retains opt-in but cannot claim a successful sync',
    () async {
      enabled = true;
      uploadFailed = true;
      cubit.bind('qa', 'UTC+06:00');
      await settle();
      expect(cubit.state.enabled, true);
      expect(cubit.state.failed, true);
      expect(cubit.state.updatedAt, null);
      uploadFailed = false;
      await cubit.refresh(force: true);
      expect(cubit.state.failed, false);
      expect(cubit.state.availability, 'available');
    },
  );
  test('mismatched child data cannot leave this session', () async {
    enabled = true;
    native.snapshot['child_id'] = 'other-child';
    cubit.bind('qa', 'UTC+06:00');
    await settle();
    expect(calls.where((r) => r.path.endsWith('/ios-usage')), isEmpty);
    expect(cubit.state.failed, true);
  });
  test(
    'parent distinguishes an unavailable report from an empty valid day',
    () {
      final unknown = DeviceUsage.fromJson({
        'usage_source': 'ios_authorized_export',
        'usage_available': false,
        'unavailable_reason': 'sharing_disabled',
        'apps': [],
      });
      final zero = DeviceUsage.fromJson({
        'usage_source': 'ios_authorized_export',
        'usage_available': true,
        'total_minutes': 0,
        'apps': [],
        'updated_at': '2026-10-20T19:00:00Z',
      });
      expect(unknown.isIosExport, true);
      expect(unknown.usageAvailable, false);
      expect(unknown.unavailableReason, 'sharing_disabled');
      expect(zero.usageAvailable, true);
      expect(zero.updatedAt, isNotNull);
    },
  );
  test('an unreported iPhone day cannot become a zero-use week bar', () async {
    final api = Dio();
    api.interceptors.add(
      InterceptorsWrapper(
        onRequest: (r, h) {
          h.resolve(
            Response(
              requestOptions: r,
              data: {
                'usage_source': 'ios_authorized_export',
                'usage_available':
                    r.queryParameters['usage_date'] != '2026-10-18',
                'usage_date': r.queryParameters['usage_date'],
                'total_minutes': 0,
                'apps': [],
              },
            ),
          );
        },
      ),
    );
    final week = await DeviceUsageService(api).fetchWeek('qa', '2026-10-21');
    expect(week.isLeft(), true);
  });
  test('seven authorized zero-use days are a valid empty week', () async {
    final api = Dio();
    api.interceptors.add(
      InterceptorsWrapper(
        onRequest: (r, h) {
          h.resolve(
            Response(
              requestOptions: r,
              data: {
                'usage_source': 'ios_authorized_export',
                'usage_available': true,
                'usage_date': r.queryParameters['usage_date'],
                'total_minutes': 0,
                'apps': [],
              },
            ),
          );
        },
      ),
    );
    final week = await DeviceUsageService(api).fetchWeek('qa', '2026-10-21');
    expect(week.isRight(), true);
  });
}
