// Interactive Apple sandbox test. Use only disposable accounts provisioned by
// tool/payments/accounts.py. Confirm native sandbox sheets on the test iPhone.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:safini/core/config/supabase_config.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/subscription/family_plan.dart';
import 'package:safini/features/subscription/paywall_screen.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:safini/features/subscription/pro_store.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const emails = [
    String.fromEnvironment('E2E_EMAIL_A'),
    String.fromEnvironment('E2E_EMAIL_B'),
    String.fromEnvironment('E2E_EMAIL_C'),
  ];
  const passwords = [
    String.fromEnvironment('E2E_PASSWORD_A'),
    String.fromEnvironment('E2E_PASSWORD_B'),
    String.fromEnvironment('E2E_PASSWORD_C'),
  ];

  testWidgets('Apple sandbox: transfer receipt after deletion and cancel', (
    tester,
  ) async {
    expect(const bool.fromEnvironment('E2E_APPLE_SANDBOX'), isTrue);
    await dotenv.load(fileName: 'assets/env/app.env');
    expect(SupabaseConfig.revenueCatIosKey, startsWith('appl_'));
    expect(emails, everyElement(startsWith('qa.paywall.')));
    await Supabase.initialize(
      url: SupabaseConfig.url,
      anonKey: SupabaseConfig.anonKey,
      authOptions: const FlutterAuthClientOptions(autoRefreshToken: false),
    );
    final auth = Supabase.instance.client.auth;
    final dio = Dio(BaseOptions(baseUrl: SupabaseConfig.apiBaseUrl));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Authorization'] =
              'Bearer ${auth.currentSession?.accessToken}';
          handler.next(options);
        },
      ),
    );
    final pro = ProCubit(
      api: PlanApi(dio),
      store: RevenueCatProStore(SupabaseConfig.revenueCatIosKey),
      currentUserId: () => auth.currentUser?.id,
    );
    final deleted = <int>{};

    Future<void> signIn(int index) async {
      pro.reset();
      await auth.signOut(scope: SignOutScope.local);
      await auth.signInWithPassword(
        email: emails[index],
        password: passwords[index],
      );
      await dio.get('/v1/me');
      await dio.post(
        '/v1/families',
        data: {'name': 'Apple payment QA', 'timezone': 'Asia/Bishkek'},
      );
      await pro.refresh();
      await pro.loadOffers();
    }

    Future<void> showPaywall() async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          locale: const Locale('en'),
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: PaywallScreen(cubit: pro),
        ),
      );
      final deadline = DateTime.now().add(const Duration(seconds: 40));
      while (pro.state.loadingOffers && DateTime.now().isBefore(deadline)) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pumpAndSettle();
      expect(pro.state.offersFailed, isFalse);
      expect(pro.state.offers, isNotEmpty);
    }

    Future<void> waitFor(Future<void> operation) async {
      var finished = false;
      Object? failure;
      operation.then(
        (_) => finished = true,
        onError: (Object error) {
          failure = error;
          finished = true;
        },
      );
      final deadline = DateTime.now().add(const Duration(minutes: 4));
      while (!finished && DateTime.now().isBefore(deadline)) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(finished, isTrue, reason: 'Native Apple sheet did not complete');
      if (failure != null) throw failure!;
      await tester.pumpAndSettle();
    }

    Future<void> confirmPlan(bool Function(FamilyPlan) matches) async {
      final deadline = DateTime.now().add(const Duration(minutes: 2));
      while (!(pro.state.plan != null && matches(pro.state.plan!)) &&
          DateTime.now().isBefore(deadline)) {
        await tester.runAsync(() async {
          await Future<void>.delayed(const Duration(seconds: 2));
          await pro.refresh();
        });
        await tester.pump();
      }
      expect(pro.state.plan, isNotNull);
      expect(matches(pro.state.plan!), isTrue);
    }

    try {
      await signIn(0);
      await showPaywall();
      expect(pro.state.isPro, isFalse);
      debugPrint('APPLE_E2E_ACTION confirm_sandbox_purchase');
      final button = find.byKey(const ValueKey('paywall.continue')).first;
      await tester.ensureVisible(button);
      await tester.tap(button);
      final purchaseDeadline = DateTime.now().add(const Duration(minutes: 4));
      while (pro.state.busy && DateTime.now().isBefore(purchaseDeadline)) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await confirmPlan((plan) => plan.isPro && plan.source == 'apple');
      debugPrint('APPLE_E2E_CHECK purchase_webhook');

      await waitFor(pro.restore());
      expect(pro.state.notice, ProNotice.restored);
      expect(pro.state.isPro, isTrue);
      debugPrint('APPLE_E2E_CHECK same_account_restore');

      await dio.delete('/v1/me');
      deleted.add(0);
      await signIn(1);
      expect(pro.state.isPro, isFalse);
      await showPaywall();
      await waitFor(pro.restore());
      await confirmPlan((plan) => plan.isPro && plan.source == 'apple');
      expect(pro.state.notice, ProNotice.restored);
      debugPrint('APPLE_E2E_CHECK deleted_account_receipt_transferred');

      await tester.pumpAndSettle();
      expect(find.text('Manage subscription'), findsOneWidget);
      debugPrint('APPLE_E2E_ACTION cancel_subscription_then_dismiss_manage');
      await tester.tap(find.text('Manage subscription'));
      await confirmPlan((plan) => plan.isPro && !plan.willRenew);
      expect(pro.state.plan!.expiresAt!.isAfter(DateTime.now()), isTrue);
      debugPrint('APPLE_E2E_CHECK canceled_but_access_retained');

      await signIn(2);
      expect(pro.state.isPro, isFalse);
      debugPrint('APPLE_E2E_CHECK unrelated_account_stays_free');
    } finally {
      await tester.pumpWidget(const SizedBox());
      for (var i = 0; i < emails.length; i++) {
        if (deleted.contains(i)) continue;
        await auth.signInWithPassword(email: emails[i], password: passwords[i]);
        await dio.get('/v1/me');
        await dio.delete('/v1/me');
      }
      await pro.close();
      await auth.signOut(scope: SignOutScope.local);
      dio.close();
      debugPrint('APPLE_E2E_CHECK all_disposable_accounts_deleted');
    }
  }, timeout: const Timeout(Duration(minutes: 15)));
}
