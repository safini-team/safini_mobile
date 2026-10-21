// Run only on a dedicated QA install with explicitly authorized demo credentials.
// This signs in and reads parent screens. It never changes rules, buys anything,
// creates/deletes accounts, or reconnects a child's device.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/utils/qa_ids.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/common/auth/presentation/pages/login_page.dart';
import 'package:safini/features/intro/intro_page.dart';
import 'package:safini/features/parent/presentation/screens/apps/parent_apps_screen.dart';
import 'package:safini/features/parent/presentation/screens/family/parent_family_screen.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/app_lock/parent_app_lock_cubit.dart';
import 'package:safini/features/parent/presentation/screens/app_lock/parent_app_lock_gate.dart';
import 'package:safini/features/parent/presentation/screens/main/parent_main_screen.dart';
import 'package:safini/main.dart' as app;
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const email = String.fromEnvironment('SCREEN_TIME_QA_EMAIL');
  const password = String.fromEnvironment('SCREEN_TIME_QA_PASSWORD');

  testWidgets('demo parent signs in and opens Limits', (tester) async {
    expect(email, 'safini.team@gmail.com');
    expect(password, isNotEmpty);
    await app.main();

    Finder id(String value) => find.byWidgetPredicate(
      (widget) => widget is Semantics && widget.properties.identifier == value,
    );
    Future<void> until(bool Function() ready, String reason) async {
      final deadline = DateTime.now().add(const Duration(seconds: 90));
      while (!ready() && DateTime.now().isBefore(deadline)) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(ready(), isTrue, reason: reason);
    }

    Future<void> tap(Finder target) async {
      await until(() => target.evaluate().isNotEmpty, 'Missing $target');
      await tester.ensureVisible(target.first);
      await tester.tap(target.first);
      await tester.pump(const Duration(milliseconds: 400));
    }

    await until(
      () =>
          find.byType(IntroPage).evaluate().isNotEmpty ||
          find.byType(LoginPage).evaluate().isNotEmpty ||
          find.byType(ParentMainScreen).evaluate().isNotEmpty,
      'No account entry screen',
    );
    final current = Supabase.instance.client.auth.currentUser?.email;
    expect(
      current == null || current == email,
      isTrue,
      reason: 'Refuse to replace another user on this install',
    );
    if (find.byType(ParentMainScreen).evaluate().isEmpty) {
      if (find.byType(IntroPage).evaluate().isNotEmpty) {
        await tap(id('intro.signIn'));
      }
      await tap(id(QaIds.loginWithEmail));
      await until(
        () => find.byType(TextField).evaluate().length == 2,
        'Email fields did not open',
      );
      await tester.enterText(find.byType(TextField).at(0), email);
      await tester.enterText(find.byType(TextField).at(1), password);
      await tap(id(QaIds.signIn));
      await until(
        () => find.byType(ParentMainScreen).evaluate().isNotEmpty,
        'Demo account did not reach parent mode',
      );
    }
    final session = getIt<AuthSessionCubit>().state;
    expect(session.status, AuthSessionStatus.authenticated);
    expect(session.accountType, 'parent');
    expect(Supabase.instance.client.auth.currentUser?.email, email);
    await until(
      () => getIt<ParentAppLockCubit>().state.ready,
      'Parent secure storage did not initialize',
    );
    expect(getIt<ParentAppLockCubit>().state.blocksParent, isFalse);
    expect(find.byType(ParentAppLockGate), findsNothing);
    if (id(QaIds.tourSkip).evaluate().isNotEmpty) {
      await tap(id(QaIds.tourSkip));
    }
    await tap(id(QaIds.navLimits));
    await until(
      () => find.byType(ParentAppsScreen).evaluate().isNotEmpty,
      'Parent Limits did not open',
    );
    await tester.pump(const Duration(seconds: 3));
    Future<String> screenshot(Finder screen) async {
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.ancestor(of: screen, matching: find.byType(RepaintBoundary)).first,
      );
      final image = await boundary.toImage(pixelRatio: 1);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      expect(png, isNotNull);
      return base64Encode(png!.buffer.asUint8List());
    }

    final limitsImage = await screenshot(find.byType(ParentAppsScreen));
    await tap(id(QaIds.navFamily));
    await until(
      () =>
          find.byType(ParentFamilyScreen).evaluate().isNotEmpty &&
          !getIt<ParentFamilyCubit>().state.isLoading,
      'Parent Family did not finish loading',
    );
    await tester.pump(const Duration(seconds: 2));
    final familyState = getIt<ParentFamilyCubit>().state;
    final familyImage = await screenshot(find.byType(ParentFamilyScreen));
    binding.reportData = {
      ...?binding.reportData,
      'screenshot_png': limitsImage,
      'family_screenshot_png': familyImage,
      'family_present': familyState.hasFamily,
      'family_child_count': familyState.family?.children.length ?? 0,
      'family_error': familyState.errorMessage,
      'parent_mode': true,
      'limits_open': true,
      'platform': Platform.operatingSystem,
      'rules_changed': false,
    };
  });
}
