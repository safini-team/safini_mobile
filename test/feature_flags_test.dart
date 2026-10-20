import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:safini/core/config/platform_support.dart';
import 'package:safini/core/feature_flags/feature_flags.dart';
import 'package:safini/core/feature_flags/feature_flags_client.dart';
import 'package:safini/core/feature_flags/feature_flags_host.dart';
import 'package:safini/core/feature_flags/feature_flags_service.dart';

void main() {
  tearDown(() async {
    debugDefaultTargetPlatformOverride = null;
    await GetIt.I.reset();
  });

  testWidgets(
    'launch, foreground polling and resume refresh; background stops polling',
    (tester) async {
      final client = _CountingFlagClient();
      final service = FeatureFlagsService(client);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpWidget(
        FeatureFlagsHost(service: service, child: const SizedBox()),
      );
      await tester.pump();
      expect(client.requests, 1);
      await tester.pump(const Duration(seconds: 60));
      await tester.pumpAndSettle();
      expect(client.requests, 2);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 120));
      expect(client.requests, 2);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(client.requests, 3);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
      service.dispose();
    },
  );

  test('missing and malformed config never enable iPhone child mode', () {
    for (final input in [
      null,
      {},
      {'flags': null},
      {
        'flags': {'ios_child_mode_enabled': 'true'},
      },
      {
        'flags': {'ios_child_mode_enabled': 1},
      },
      {
        'flags': {'other_flag': true},
      },
    ]) {
      expect(FeatureFlags.fromJson(input).iosChildModeEnabled, isFalse);
    }
    expect(
      FeatureFlags.fromJson({
        'flags': {'ios_child_mode_enabled': true},
      }).iosChildModeEnabled,
      isTrue,
    );
  });

  test(
    'iPhone has no local release or preview bypass; Android remains available',
    () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      expect(isChildModeAvailable, isFalse);
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      expect(isChildModeAvailable, isTrue);
    },
  );

  testWidgets('live flag closes and reopens an already mounted child gate', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    Object? next = {
      'flags': {'ios_child_mode_enabled': false},
    };
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) {
            expect(request.path, '/v1/system/feature-flags');
            handler.resolve(
              Response(requestOptions: request, data: next, statusCode: 200),
            );
          },
        ),
      );
    final service = FeatureFlagsService(FeatureFlagsClient(dio));
    GetIt.I.registerSingleton<FeatureFlagsService>(
      service,
      dispose: (value) => value.dispose(),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: ChildModeAvailability(
          builder: (context, available) =>
              Text(available ? 'child-open' : 'child-closed'),
        ),
      ),
    );
    expect(find.text('child-closed'), findsOneWidget);
    for (final enabled in [true, false, true]) {
      next = {
        'flags': {'ios_child_mode_enabled': enabled},
      };
      await tester.runAsync(service.refresh);
      await tester.pump();
      expect(isChildModeAvailable, enabled);
      expect(
        find.text(enabled ? 'child-open' : 'child-closed'),
        findsOneWidget,
      );
    }
    next = {
      'flags': {'ios_child_mode_enabled': 'true'},
    };
    await tester.runAsync(service.refresh);
    await tester.pump();
    expect(find.text('child-closed'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    debugDefaultTargetPlatformOverride = null;
  });

  test('failed refresh removes a previously enabled in-memory value', () async {
    var fail = false;
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (request, handler) {
            if (fail) {
              handler.reject(
                DioException.connectionError(
                  requestOptions: request,
                  reason: 'offline',
                ),
              );
            } else {
              handler.resolve(
                Response(
                  requestOptions: request,
                  data: {
                    'flags': {'ios_child_mode_enabled': true},
                  },
                  statusCode: 200,
                ),
              );
            }
          },
        ),
      );
    final service = FeatureFlagsService(FeatureFlagsClient(dio));
    await service.refresh();
    expect(service.value.iosChildModeEnabled, isTrue);
    fail = true;
    await service.refresh();
    expect(service.value.iosChildModeEnabled, isFalse);
    service.dispose();
  });

  test(
    'refreshes are coalesced and late results cannot notify a disposed service',
    () async {
      final complete = Completer<void>();
      var requests = 0;
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (request, handler) async {
              requests++;
              await complete.future;
              handler.resolve(
                Response(
                  requestOptions: request,
                  data: {
                    'flags': {'ios_child_mode_enabled': true},
                  },
                  statusCode: 200,
                ),
              );
            },
          ),
        );
      final service = FeatureFlagsService(FeatureFlagsClient(dio));
      final first = service.refresh();
      final second = service.refresh();
      expect(identical(first, second), isTrue);
      await Future<void>.delayed(Duration.zero);
      service.dispose();
      complete.complete();
      await first;
      expect(requests, 1);
      expect(service.value.iosChildModeEnabled, isFalse);
    },
  );

  test('config read has a bounded total deadline', () async {
    final dio = Dio()
      ..interceptors.add(InterceptorsWrapper(onRequest: (request, handler) {}));
    final client = FeatureFlagsClient(
      dio,
      timeout: const Duration(milliseconds: 20),
    );
    expect((await client.fetch()).iosChildModeEnabled, isFalse);
    dio.close(force: true);
  });
}

class _CountingFlagClient extends FeatureFlagsClient {
  _CountingFlagClient() : super(Dio());
  int requests = 0;
  @override
  Future<FeatureFlags> fetch() async {
    requests++;
    return const FeatureFlags();
  }
}
