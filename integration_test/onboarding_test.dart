// Full app, real disposable sign-in and deployed family/Fini API.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:safini/core/app/locale_cubit.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/network/dio_network.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/qa_ids.dart';
import 'package:safini/features/fini/data/fini_repository.dart';
import 'package:safini/features/intro/intro_answers.dart';
import 'package:safini/features/intro/intro_page.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/intro/trial_flow_page.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/subscription/paywall_screen.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:safini/main.dart' as app;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _WebReturn extends WidgetsBindingObserver {
  final returned = Completer<void>();
  var left = false;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      left = true;
    }
    if (left && state == AppLifecycleState.resumed && !returned.isCompleted) {
      returned.complete();
    }
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const email = String.fromEnvironment('E2E_EMAIL_A');
  const password = String.fromEnvironment('E2E_PASSWORD_A');

  testWidgets('onboarding saves the real plan and opens the correct paywall', (
    tester,
  ) async {
    expect(email, startsWith('qa.paywall.'));
    expect(password, isNotEmpty);
    final output = const bool.fromEnvironment('E2E_DEVICE_REPORT')
        ? Directory('${Directory.systemTemp.path}/payment-e2e')
        : null;
    final checks = <String>[];
    var passed = false;
    var cleaned = false;
    Future<void> report({bool finished = false}) async {
      final result = {
        'platform': Platform.operatingSystem,
        'passed': passed,
        'finished': finished,
        'account_deleted': cleaned,
        'checks': checks.toList(),
      };
      (binding.reportData ??= {})['onboarding'] = result;
      if (output == null) return;
      await output.create(recursive: true);
      await File(
        '${output.path}/results.json',
      ).writeAsString(jsonEncode(result));
    }

    Future<void> checkpoint(String name) async {
      checks.add(name);
      debugPrint('ONBOARDING_E2E_CHECK $name');
      await report();
    }

    await report();
    if (kProfileMode) {
      // Profile builds reject the debug-only "any client" IME identifier.
      // Register the test keyboard so updates carry the actual input client ID.
      binding.testTextInput.register();
      addTearDown(binding.testTextInput.unregister);
    }
    final prefs = await SharedPreferences.getInstance();
    // This test is run only on the dedicated QA install with disposable users.
    for (final key in [
      'intro_answers_v1',
      'intro_hard_paywall_due',
      'intro_wants_child',
    ]) {
      await prefs.remove(key);
    }
    await app.main();
    var lostGoalResponse = false;
    final lostResponse = InterceptorsWrapper(
      onResponse: (response, handler) {
        final request = response.requestOptions;
        if (const bool.fromEnvironment('E2E_LOST_GOAL_RESPONSE') &&
            !lostGoalResponse &&
            request.method == 'POST' &&
            request.path.endsWith('/fini/goals')) {
          // The deployed API committed the goal, but the handset lost its
          // response. Retry must discover it rather than create a duplicate.
          lostGoalResponse = true;
          handler.reject(
            DioException(
              requestOptions: request,
              type: DioExceptionType.connectionError,
              error: 'QA response lost after commit',
            ),
          );
          return;
        }
        handler.next(response);
      },
    );
    DioNetwork.appAPI.interceptors.add(lostResponse);

    Finder key(String value) => find.byKey(ValueKey(value));
    Finder semantics(String id) => find.byWidgetPredicate(
      (widget) => widget is Semantics && widget.properties.identifier == id,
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
      // Fini and the app shell have continuing animations. Wait for the
      // transition, then let each assertion wait for its own target.
      await tester.pump(const Duration(milliseconds: 350));
    }

    Future<void> step(IntroStep value) async {
      await until(
        () => find.byKey(ValueKey(value)).evaluate().isNotEmpty,
        'Onboarding did not reach ${value.name}',
      );
    }

    var imageSurface = false;
    Future<void> screenshot(String name) async {
      if (!const bool.fromEnvironment('E2E_SCREENSHOTS')) return;
      if (Platform.isAndroid && !imageSurface) {
        await binding.convertFlutterSurfaceToImage();
        imageSurface = true;
      }
      await tester.pump(const Duration(milliseconds: 350));
      final fullName = '${Platform.operatingSystem}_$name';
      final bytes = await binding.takeScreenshot(fullName);
      if (output != null) {
        await File('${output.path}/$fullName.png').writeAsBytes(bytes);
      }
    }

    try {
      await until(() => key('intro.start').evaluate().isNotEmpty, 'No welcome');
      final context = tester.element(find.byType(IntroPage));
      await context.read<LocaleCubit>().setLocale(const Locale('en'));
      await tester.pump(const Duration(milliseconds: 350));
      await checkpoint('welcome');
      await screenshot('welcome_en');
      await tap(key('intro.start'));
      await step(IntroStep.child);
      await tester.enterText(key('intro.name'), 'Mark');
      await tap(key('intro.age.middle'));
      await tap(key('intro.next'));
      await step(IntroStep.screenTime);
      await tap(key('intro.time.fourToSix'));
      await tap(key('intro.next'));
      await step(IntroStep.pain);
      await tap(key('goal-tile-games'));
      await tap(key('goal-tile-homework'));
      await tap(key('intro.next'));
      await step(IntroStep.truth);
      await tap(key('intro.next'));
      await step(IntroStep.goals);
      await tap(key('intro.next'));
      await step(IntroStep.pace);
      await tap(key('intro.pace.gentle'));
      await tap(key('intro.next'));
      await step(IntroStep.building);
      await tester.pump(const Duration(seconds: 5));
      await tap(key('intro.next'));
      await step(IntroStep.plan);
      expect(getIt<IntroStore>().pending?.trimmedName, 'Mark');
      await checkpoint('personal_plan');
      await screenshot('personal_plan_en');
      await tap(key('intro.next'));
      await step(IntroStep.howItWorks);
      await tap(key('intro.next'));
      await step(IntroStep.signIn);
      await tap(semantics('intro.email'));
      await tap(key('login-email'));
      final fields = find.byType(TextFormField);
      await until(() => fields.evaluate().length == 2, 'No email sign-in form');
      await tester.enterText(fields.at(0), email);
      await tester.enterText(fields.at(1), password);
      await tap(semantics(QaIds.signIn));
      if (const bool.fromEnvironment('E2E_LOST_GOAL_RESPONSE')) {
        await until(
          () => semantics('intro.retry').evaluate().isNotEmpty,
          'Setup did not offer retry after the lost response',
        );
        expect(lostGoalResponse, isTrue);
        expect(getIt<IntroStore>().pending, isNotNull);
        await screenshot('setup_retry_en');
        await tap(semantics('intro.retry'));
        await checkpoint('lost_response_retry');
      }

      final family = getIt<ParentFamilyCubit>();
      await until(
        () => getIt<IntroStore>().pending == null && family.state.hasFamily,
        'Setup did not finish',
      );
      final children = family.state.family!.children;
      expect(children, hasLength(1));
      expect(children.single.nickname, 'Mark');
      final fini = getIt<FiniRepository>();
      final goals = await fini.goals(children.single.id);
      expect(goals, hasLength(2));
      expect(
        goals.map((goal) => goal.intent.name),
        containsAll(['games', 'homework']),
      );
      final trial = await fini.trial();
      final pro = getIt<ProCubit>();
      if (Platform.isIOS) {
        expect(pro.canSell, isTrue);
        expect(trial.notStarted, isTrue);
        await until(
          () =>
              find.byType(TrialFlowPage).evaluate().isNotEmpty &&
              !pro.state.loadingOffers,
          'No iOS trial/paywall',
        );
        while (semantics('trial.next').evaluate().isNotEmpty) {
          await tap(semantics('trial.next'));
        }
        await until(
          () => key('paywall.continue').evaluate().isNotEmpty,
          'No purchasable iOS paywall',
        );
        expect(pro.state.offers, isNotEmpty);
        final due = getIt<IntroStore>().paywallDue;
        expect(due, pro.state.config.hard);
        await screenshot('paywall_en');
        await tester
            .element(find.byType(TrialFlowPage))
            .read<LocaleCubit>()
            .setLocale(const Locale('ru'));
        await tester.pump(const Duration(milliseconds: 350));
        await screenshot('paywall_ru');
        await checkpoint('ios_store_trial_no_fini_trial');
      } else {
        expect(pro.canSell, isFalse);
        expect(trial.inTrial, isTrue);
        expect(find.byType(TrialFlowPage), findsNothing);
        Widget paywallHost(String language) => MaterialApp(
          key: ValueKey(language),
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          locale: Locale(language),
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: PaywallScreen(cubit: pro),
        );
        await tester.pumpWidget(paywallHost('en'));
        await tester.pump(const Duration(milliseconds: 350));
        expect(key('paywall.continue'), findsNothing);
        expect(find.text(S.current.proBuyOnWeb), findsOneWidget);
        final link = await pro.webLink(manage: false, lang: 'en');
        expect(link, isNotNull);
        expect(Uri.parse(link!).scheme, 'https');
        expect(Uri.parse(link).host, 'safini.fun');
        final web = Dio(
          BaseOptions(
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 30),
            responseType: ResponseType.plain,
          ),
        );
        try {
          final response = await web.get<String>(link);
          expect(response.statusCode, 200);
          expect(response.data, contains('<html'));
        } finally {
          web.close(force: true);
        }
        await checkpoint('android_web_handoff_page');
        await screenshot('paywall_en');
        await tester.pumpWidget(paywallHost('ru'));
        await tester.pump(const Duration(milliseconds: 350));
        await screenshot('paywall_ru');
        if (const bool.fromEnvironment('E2E_OPEN_WEB')) {
          await tester.pumpWidget(paywallHost('en'));
          await tester.pump(const Duration(milliseconds: 350));
          final lifecycle = _WebReturn();
          WidgetsBinding.instance.addObserver(lifecycle);
          try {
            debugPrint('ANDROID_WEB_E2E_ACTION inspect_checkout_then_return');
            await tester.tap(find.text(S.current.proBuyOnWeb));
            await tester.runAsync(
              () =>
                  lifecycle.returned.future.timeout(const Duration(minutes: 3)),
            );
            await pro.refresh();
            expect(pro.state.isPro, isFalse);
            await checkpoint('android_browser_return_without_purchase');
          } finally {
            WidgetsBinding.instance.removeObserver(lifecycle);
          }
        }
        await checkpoint('android_fini_trial_no_apple_paywall');
      }
      await checkpoint('real_family_child_goals');
      passed = true;
    } finally {
      DioNetwork.appAPI.interceptors.remove(lostResponse);
      final auth = Supabase.instance.client.auth;
      if (auth.currentUser?.email == email) {
        await DioNetwork.appAPI.delete('/v1/me');
        await auth.signOut(scope: SignOutScope.local);
        getIt<ProCubit>().reset();
        cleaned = true;
      }
      await tester.pumpWidget(const SizedBox());
      await checkpoint('disposable_account_deleted');
      await report(finished: true);
    }
  }, timeout: const Timeout(Duration(minutes: 8)));
}
