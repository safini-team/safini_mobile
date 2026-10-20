// Run with flutter drive --keep-app-running; the default uninstalls the app.
// Dedicated QA child install only. Uses the app's existing authenticated client;
// never reads, prints or exports credentials, Apple tokens or activity history.
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/main.dart' as app;
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('authorized QA child reports actual setup and policy state', (
    tester,
  ) async {
    await app.main();
    final deadline = DateTime.now().add(const Duration(seconds: 90));
    while (DateTime.now().isBefore(deadline)) {
      await tester.pump(const Duration(milliseconds: 100));
      if (getIt.isRegistered<IosScreenTimeCubit>() &&
          getIt<IosScreenTimeCubit>().state.status['policy_loaded'] == true &&
          !getIt<IosScreenTimeCubit>().state.busy) {
        break;
      }
    }
    expect(
      Supabase.instance.client.auth.currentUser?.email,
      'safini.coder@gmail.com',
      reason: 'Refuse to inspect another account on this install',
    );
    const child = 'a13cc2db-e4f1-4154-90c1-bce92a61034b';
    final cubit = getIt<IosScreenTimeCubit>();
    final status = await cubit.native.releaseStatus();
    expect(status['child_id'], child);
    expect(status['authorization'], 'approved');
    final policy = (await getIt<Dio>().get<Map<String, dynamic>>(
      '/v1/children/$child/screen-time-policy',
    )).data!;
    expect(policy['child_id'], child);
    // Reapplying an unlinked child's existing policy must not synchronously
    // contact DeviceActivity to stop a monitor that was never registered.
    // On a failing OS agent that used to freeze the platform main thread.
    final reapply = Stopwatch()..start();
    final reapplied = await cubit.native
        .configurePolicy(policy)
        .timeout(const Duration(seconds: 10));
    reapply.stop();
    expect(reapplied['child_id'], child);
    expect(reapplied['authorization'], 'approved');
    expect(cubit.state.syncFailed, isFalse);
    final inactive =
        policy['global_limit_minutes'] == null &&
        (policy['apps'] as List).every(
          (r) => (r as Map)['is_blocked'] == false && r['is_limited'] == false,
        );
    if (inactive) {
      expect(
        cubit.state.ready,
        isTrue,
        reason: 'Retained inactive metadata must not strand the child in setup',
      );
      expect(status['monitoring_active'], isFalse);
    } else if (status['selected_applications'] == 0) {
      expect(
        cubit.state.ready,
        isFalse,
        reason: 'An active unmapped rule must require setup again',
      );
      expect(status['all_mapped'], isFalse);
      expect(status['monitoring_active'], isFalse);
    }
    binding.reportData = {
      'passed': true,
      'child_id': child,
      'native_status': {
        for (final key in [
          'authorization',
          'policy_loaded',
          'all_mapped',
          'selected_applications',
          'selected_categories',
          'shield_active',
          'monitoring_active',
          'global_blocked',
        ])
          key: status[key],
      },
      'setup_ready': cubit.state.ready,
      'sync_failed': cubit.state.syncFailed,
      'family_timezone': policy['family_timezone'],
      'global_limit_minutes': policy['global_limit_minutes'],
      'rules': [
        for (final raw in policy['apps'] as List)
          {
            for (final key in [
              'app_slug',
              'is_blocked',
              'is_limited',
              'daily_limit_minutes',
              'bonus_minutes',
            ])
              key: (raw as Map)[key],
          },
      ],
      'policy_reapply_complete': true,
      'policy_reapply_ms': reapply.elapsedMilliseconds,
      'rule_writes': false,
      'enforcement_proven': false,
    };
  });
}
