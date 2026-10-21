// Dedicated 14 PM only; use the guarded host driver and --keep-app-running.
// Credentials are supplied from a local QA file, never committed or reported.
// This test observes real native inventory and never grants Apple permissions.
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/main.dart' as app;
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('observe actual authorized iPhone app inventory', (tester) async {
    const email = String.fromEnvironment('SCREEN_TIME_QA_EMAIL');
    const password = String.fromEnvironment('SCREEN_TIME_QA_PASSWORD');
    expect(email, 'safini.coder@gmail.com');
    expect(password.isNotEmpty, isTrue);
    await app.main();
    final client = Supabase.instance.client;
    if (client.auth.currentUser != null) {
      expect(
        client.auth.currentUser?.email,
        email,
        reason: 'Refuse to replace another account',
      );
    }
    // Use Safini's normal SDK/API login path because Device Hub cannot forward
    // keyboard input on this host. This never grants OS data-access permission.
    if (client.auth.currentUser == null) {
      await getIt<AuthSessionCubit>().signInWithEmail(
        email: email,
        password: password,
      );
    }
    expect(client.auth.currentUser?.email, email);
    const child = 'a13cc2db-e4f1-4154-90c1-bce92a61034b';
    final native = getIt<ScreenTimeService>();
    var status = await native.releaseStatus();
    final deadline = DateTime.now().add(const Duration(seconds: 30));
    while (DateTime.now().isBefore(deadline) &&
        (status['child_id'] != child ||
            status['authorization'] == 'notDetermined')) {
      await tester.pump(const Duration(milliseconds: 200));
      status = await native.releaseStatus();
    }
    expect(status['child_id'], child);
    final inventory = await native.installedAppInventory(child);
    binding.reportData = {
      'passed': true,
      'qa_child_id': child,
      'qa_login_present': client.auth.currentUser?.email == email,
      'native_authorization': status['authorization'],
      'inventory_availability': inventory.availability,
      'actual_app_count': inventory.apps.length,
      'complete_inventory_observed': inventory.available,
      'os_permission_requested': false,
      'apple_tokens_exported': false,
      'enforcement_proven': false,
    };
  }, timeout: const Timeout(Duration(minutes: 3)));
}
