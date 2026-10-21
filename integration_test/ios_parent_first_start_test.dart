// Dedicated fresh parent simulator only. Run with --keep-app-running.
// Writes only the named QA child rule and restores every original field.
// Run only on a dedicated QA install with explicitly authorized demo credentials.
// Signs in, verifies the full server catalog, saves block/unblock for the
// named QA child, and restores its original rule. No purchase or pairing mutation.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_state.dart';
import 'package:safini/features/parent/data/services/parent_app_blocking_service.dart';
import 'package:safini/features/parent/domain/repositories/i_parent_app_usage_repository.dart';
import 'package:safini/features/parent/domain/models/catalog_app_model.dart';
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

  testWidgets(
    'fresh iPhone parent browses catalog and saves block and unblock',
    (tester) async {
      expect(email, 'safini.team@gmail.com');
      expect(password, isNotEmpty);
      await app.main();

      Finder id(String value) => find.byWidgetPredicate(
        (widget) =>
            widget is Semantics && widget.properties.identifier == value,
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
        await until(
          () => target.hitTestable().evaluate().isNotEmpty,
          'Target is covered during a transition: $target',
        );
        await tester.tap(target.hitTestable().first);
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
        current,
        isNull,
        reason:
            'This first-start test requires a fresh dedicated parent install',
      );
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
          find
              .ancestor(of: screen, matching: find.byType(RepaintBoundary))
              .first,
        );
        final image = await boundary.toImage(pixelRatio: 1);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        image.dispose();
        expect(png, isNotNull);
        return base64Encode(png!.buffer.asUint8List());
      }

      const qaChild = 'a13cc2db-e4f1-4154-90c1-bce92a61034b';
      final s = S.of(tester.element(find.byType(ParentAppsScreen)));
      await until(
        () => find.text(s.addAnAppLimit).evaluate().isNotEmpty,
        'App catalog entry missing',
      );
      final apps = tester
          .element(find.text(s.addAnAppLimit).first)
          .read<ParentAppsCubit>();
      await until(() => apps.state is ParentAppsLoaded, 'Rules did not load');
      expect(apps.childId, qaChild, reason: 'Refuse writes for another child');
      final original = apps.ruleForSlug('youtube');
      expect(original, isNotNull);
      final service = getIt<ParentAppBlockingService>();
      final catalogResult = await getIt<IParentAppUsageRepository>()
          .fetchCatalog();
      final catalog = catalogResult.fold(
        (failure) => throw StateError('Catalog unavailable'),
        (items) => items.where((a) => a.appSlug.isNotEmpty).toList(),
      );
      final unique = <String, CatalogAppModel>{
        for (final app in catalog) app.appSlug: app,
      };
      expect(unique, isNotEmpty);
      await tap(find.text(s.addAnAppLimit));
      final search = find.byKey(const ValueKey('ios-app-catalog-search'));
      await until(
        () => search.evaluate().isNotEmpty,
        'iPhone catalog did not load',
      );
      for (final item in unique.values) {
        await tester.enterText(search, item.appSlug);
        await tester.pump(const Duration(milliseconds: 100));
        expect(
          find.byKey(ValueKey('ios-app-catalog-${item.appSlug}')),
          findsOneWidget,
          reason: 'Catalog entry is unreachable: ${item.appSlug}',
        );
      }
      await tester.enterText(search, 'youtube');
      await tester.pump(const Duration(milliseconds: 100));
      final save = find.text(s.saveForName('iOS Campaign QA 1019'));
      var blockedSaved = false;
      var unblockedSaved = false;
      try {
        await tap(find.byKey(const ValueKey('ios-app-catalog-youtube')));
        await tap(find.text(s.blockSegment));
        await tap(save);
        await until(() => save.evaluate().isEmpty, 'Block save did not finish');
        final blocked = (await service.fetchAppRules(qaChild)).fold(
          (failure) => throw StateError('Cannot verify block'),
          (items) => items.singleWhere((a) => a.appSlug == 'youtube'),
        );
        expect(blocked.isBlocked, isTrue);
        expect(blocked.dailyLimitMinutes, original!.dailyLimitMinutes);
        blockedSaved = true;
        await tap(find.byKey(const ValueKey('ios-app-catalog-youtube')));
        await tap(find.text(s.dailyLimit));
        await tap(save);
        await until(
          () => save.evaluate().isEmpty,
          'Unblock save did not finish',
        );
        final unblocked = (await service.fetchAppRules(qaChild)).fold(
          (failure) => throw StateError('Cannot verify unblock'),
          (items) => items.singleWhere((a) => a.appSlug == 'youtube'),
        );
        expect(unblocked.isBlocked, isFalse);
        expect(unblocked.dailyLimitMinutes, original.dailyLimitMinutes);
        unblockedSaved = true;
      } finally {
        final restored = await service.upsertRule(qaChild, original!);
        expect(restored.isRight(), isTrue, reason: 'QA rule cleanup failed');
      }
      final finalRule = (await service.fetchAppRules(qaChild)).fold(
        (failure) => throw StateError('Cannot verify cleanup'),
        (items) => items.singleWhere((a) => a.appSlug == 'youtube'),
      );
      expect(finalRule.toRuleJson(), original.toRuleJson());
      binding.reportData = {
        'fresh_parent_login': true,
        'catalog_count': unique.length,
        'catalog_slugs': unique.keys.toList()..sort(),
        'every_catalog_entry_searchable': true,
        'parent_ui_block_saved': blockedSaved,
        'parent_ui_unblock_saved': unblockedSaved,
        'qa_rule_restored': true,
        'final_rule': finalRule.toRuleJson(),
        'installed_ios_inventory_proven': false,
        'native_enforcement_proven': false,
      };
      Navigator.of(tester.element(search)).pop();
      await tester.pump(const Duration(milliseconds: 400));

      final limitsImage = await screenshot(find.byType(ParentAppsScreen));
      await tap(find.text(s.tabFamily));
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
        'rules_changed': true,
        'original_rules_restored': true,
      };
    },
  );
}
