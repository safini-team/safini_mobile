// Dedicated 14 PM QA child only. Always use --keep-app-running.
// Config reads use a real localhost candidate backend; ordinary authenticated
// child APIs keep their normal endpoint. No feature writes exist in the app.
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:safini/core/config/platform_support.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/feature_flags/feature_flags_client.dart';
import 'package:safini/core/feature_flags/feature_flags_service.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/features/common/auth/presentation/pages/child_coming_soon_page.dart';
import 'package:safini/main.dart' as app;
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('backend opens and closes the authenticated iPhone child route', (
    tester,
  ) async {
    const qaUrl = String.fromEnvironment('SCREEN_TIME_FLAGS_QA_URL');
    final url = Uri.parse(qaUrl);
    expect(
      url.host,
      '127.0.0.1',
      reason: 'Refuse to toggle or test production config',
    );
    expect(url.port, 18079);
    expect(
      Platform.isIOS,
      isTrue,
    ); // Exact simulator identity is checked by the host driver.
    final flags = FeatureFlagsService(
      FeatureFlagsClient(Dio(BaseOptions(baseUrl: qaUrl))),
    );
    getIt.registerSingleton<FeatureFlagsService>(flags);
    await app.main();
    Future<void> until(bool Function() ready, String reason) async {
      final deadline = DateTime.now().add(const Duration(seconds: 120));
      while (!ready() && DateTime.now().isBefore(deadline)) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(ready(), isTrue, reason: reason);
    }

    await until(
      () => find.byType(ChildComingSoonPage).evaluate().isNotEmpty,
      'Default false did not close restored child route',
    );
    expect(
      Supabase.instance.client.auth.currentUser?.email,
      'safini.coder@gmail.com',
    );
    const child = 'a13cc2db-e4f1-4154-90c1-bce92a61034b';
    final native = getIt<ScreenTimeService>();
    var before = await native.releaseStatus();
    // AuthorizationCenter initially exposes its default before the simulator's
    // cached grant arrives. Never request a new permission in this flag test.
    final grantDeadline = DateTime.now().add(const Duration(seconds: 20));
    while (before['authorization'] == 'notDetermined' &&
        DateTime.now().isBefore(grantDeadline)) {
      await tester.pump(const Duration(milliseconds: 200));
      before = await native.releaseStatus();
    }
    expect(before['child_id'], child);
    expect(before['authorization'], 'approved');
    expect(flags.value.iosChildModeEnabled, isFalse);
    // The host's real 60-second polling observes the operator's DB changes.
    debugPrint('QA_FLAG_WAITING_FOR_TRUE');
    await until(
      () =>
          flags.value.iosChildModeEnabled &&
          find.byType(ChildComingSoonPage).evaluate().isEmpty,
      'Backend true did not open the child route',
    );
    expect(isChildModeAvailable, isTrue);
    await until(
      () =>
          getIt<IosScreenTimeCubit>().state.status['policy_loaded'] == true &&
          !getIt<IosScreenTimeCubit>().state.busy,
      'Enabled route did not load existing native policy',
    );
    debugPrint('QA_FLAG_WAITING_FOR_FALSE');
    await until(
      () =>
          !flags.value.iosChildModeEnabled &&
          find.byType(ChildComingSoonPage).evaluate().isNotEmpty,
      'Backend false did not close an already open child route',
    );
    expect(isChildModeAvailable, isFalse);
    expect(
      Supabase.instance.client.auth.currentUser?.email,
      'safini.coder@gmail.com',
    );
    final after = await native.releaseStatus();
    expect(after['child_id'], child);
    expect(after['authorization'], 'approved');
    expect(after['selected_applications'], before['selected_applications']);
    binding.reportData = {
      'passed': true,
      'public_config_from_local_candidate_backend': true,
      'default_false_closed_restored_child': true,
      'real_poll_opened_on_true': true,
      'real_poll_closed_on_false': true,
      'qa_child_id': child,
      'authorization_retained': true,
      'login_retained': true,
      'selected_applications_unchanged': true,
      'native_clear_called_by_flag': false,
      'production_flags_changed': false,
      'enforcement_proven': false,
    };
  }, timeout: const Timeout(Duration(minutes: 6)));
}
