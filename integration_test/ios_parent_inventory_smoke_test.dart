// Dedicated parent simulator only; never grants OS access. Read-only by default.
// SCREEN_TIME_QA_BLOCK_PLAYGROUND=true leaves only the named QA app blocked for
// the next child-device observation. Restore that QA rule after the observation.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:safini/core/app_icons/app_icon_tile.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/qa_ids.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/parent/data/services/parent_app_blocking_service.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_state.dart';
import 'package:safini/features/parent/presentation/screens/apps/parent_apps_screen.dart';
import 'package:safini/features/parent/presentation/screens/main/parent_main_screen.dart';
import 'package:safini/main.dart' as app;
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('parent can search every actual authorized iPhone app', (
    tester,
  ) async {
    const email = String.fromEnvironment('SCREEN_TIME_QA_EMAIL');
    const password = String.fromEnvironment('SCREEN_TIME_QA_PASSWORD');
    expect(email, 'safini.team@gmail.com');
    expect(password.isNotEmpty, isTrue);
    await app.main();
    final client = Supabase.instance.client;
    expect(
      client.auth.currentUser?.email == null ||
          client.auth.currentUser?.email == email,
      isTrue,
      reason: 'Refuse to replace another account',
    );
    if (client.auth.currentUser == null) {
      await getIt<AuthSessionCubit>().signInWithEmail(
        email: email,
        password: password,
      );
    }
    Future<void> until(bool Function() ready, String reason) async {
      final deadline = DateTime.now().add(const Duration(seconds: 90));
      while (!ready() && DateTime.now().isBefore(deadline)) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(ready(), isTrue, reason: reason);
    }

    Finder id(String value) => find.byWidgetPredicate(
      (widget) => widget is Semantics && widget.properties.identifier == value,
    );
    Future<void> tap(Finder target) async {
      await until(() => target.evaluate().isNotEmpty, 'Missing $target');
      await tester.ensureVisible(target.first);
      await until(
        () => target.hitTestable().evaluate().isNotEmpty,
        'Covered target: $target',
      );
      await tester.tap(target.hitTestable().first);
      await tester.pump(const Duration(milliseconds: 400));
    }

    await until(
      () => find.byType(ParentMainScreen).evaluate().isNotEmpty,
      'Parent mode did not open',
    );
    if (id(QaIds.tourSkip).evaluate().isNotEmpty) {
      await tap(id(QaIds.tourSkip));
    }
    await tap(id(QaIds.navLimits));
    await until(
      () => find.byType(ParentAppsScreen).evaluate().isNotEmpty,
      'Limits did not open',
    );
    final s = S.of(tester.element(find.byType(ParentAppsScreen)));
    await until(
      () => find.text(s.addAnAppLimit).evaluate().isNotEmpty,
      'Installed-app entry missing',
    );
    final rules = tester
        .element(find.text(s.addAnAppLimit).first)
        .read<ParentAppsCubit>();
    await until(() => rules.state is ParentAppsLoaded, 'Rules did not load');
    const child = 'a13cc2db-e4f1-4154-90c1-bce92a61034b';
    expect(rules.childId, child);
    final inventory =
        (await getIt<ParentAppBlockingService>().fetchIosInstalledApps(
          child,
        )).fold(
          (failure) =>
              throw StateError('Authorized iPhone inventory unavailable'),
          (value) => value,
        );
    expect(inventory.available, isTrue);
    expect(inventory.apps.length, greaterThan(8));
    const blockPlayground = bool.fromEnvironment(
      'SCREEN_TIME_QA_BLOCK_PLAYGROUND',
    );
    // A physical child can have its own installed apps without our simulator's
    // disposable Playground. Only require that app for the opt-in block test.
    final playgrounds = inventory.apps.where(
      (item) => item.packageName == 'com.safini.qa.Playground',
    );
    final playground = playgrounds.isEmpty ? null : playgrounds.single;
    if (blockPlayground) {
      expect(playground, isNotNull);
      expect(playground!.alwaysAllowed, isFalse);
      expect(playground.appSlug, startsWith('ios:'));
    }
    await tap(find.text(s.addAnAppLimit));
    final search = find.byKey(const ValueKey('installed-app-search'));
    await until(
      () => search.evaluate().isNotEmpty,
      'Actual installed list did not open',
    );
    for (final item in inventory.apps) {
      await tester.enterText(search, item.packageName);
      await tester.pump(const Duration(milliseconds: 150));
      expect(
        find.byWidgetPredicate(
          (widget) => widget is Text && widget.data == item.packageName,
        ),
        findsWidgets,
        reason: 'An enumerated app is missing from parent UI',
      );
    }
    final artworkApps = inventory.apps.where((item) => item.iconUrl != null);
    // The simulator-only inventory may contain only system/sideloaded apps.
    if (artworkApps.isNotEmpty) {
      final artworkApp = artworkApps.first;
      await tester.enterText(search, artworkApp.packageName);
      await until(
        () => find
            .descendant(
              of: find.byType(AppIconTile),
              matching: find.byType(Image),
            )
            .evaluate()
            .isNotEmpty,
        'The real app artwork did not render in the parent row',
      );
    }
    await tester.enterText(
      search,
      playground?.packageName ?? 'com.apple.mobilesafari',
    );
    await tester.pump(const Duration(milliseconds: 300));
    if (blockPlayground) {
      final target = playground!;
      await tap(
        find.byWidgetPredicate(
          (widget) => widget is Text && widget.data == target.appName,
        ),
      );
      await tap(find.text(s.blockSegment));
      final save = find.text(s.saveForName('iOS Campaign QA 1019'));
      await tap(save);
      await until(
        () => save.evaluate().isEmpty,
        'QA block save did not finish',
      );
      final saved =
          (await getIt<ParentAppBlockingService>().fetchAppRules(child)).fold(
            (failure) => throw StateError('Cannot read back the QA rule'),
            (items) =>
                items.singleWhere((item) => item.appSlug == target.appSlug),
          );
      expect(saved.isBlocked, isTrue);
    }
    binding.reportData = {
      'passed': true,
      'qa_child_id': child,
      'actual_parent_inventory_count': inventory.apps.length,
      'comparison_bundle_identifiers': inventory.apps
          .map((item) => item.packageName)
          .toList(),
      'every_reported_app_searchable': true,
      'friendly_name_count': inventory.apps
          .where((item) => item.appName != item.packageName)
          .length,
      'public_artwork_count': artworkApps.length,
      'real_artwork_rendered_in_parent_ui': artworkApps.isNotEmpty,
      'outside_catalog_app_visible': inventory.apps.any(
        (item) => item.appSlug?.startsWith('ios:') == true,
      ),
      'qa_playground_slug': playground?.appSlug,
      'rules_changed': blockPlayground,
      'qa_playground_block_saved': blockPlayground,
      'enforcement_proven': false,
    };
  }, timeout: const Timeout(Duration(minutes: 4)));
}
