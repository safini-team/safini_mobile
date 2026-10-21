// Run only with disposable users from tool/payments/accounts.py and a test_ key.
// Native Test Store sheets are driven by tool/payments/run.py.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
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

  testWidgets(
    'disposable accounts: real RevenueCat purchase and backend access',
    (tester) async {
      await dotenv.load(fileName: 'assets/env/app.env');
      expect(SupabaseConfig.revenueCatIosKey, startsWith('test_'));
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

      Future<void> signIn(int index, {bool family = false}) async {
        pro.reset();
        await auth.signOut(scope: SignOutScope.local);
        await auth.signInWithPassword(
          email: emails[index],
          password: passwords[index],
        );
        await dio.get('/v1/me');
        if (family) {
          await dio.post(
            '/v1/families',
            data: {
              'name': 'Payment E2E ${index + 1}',
              'timezone': 'Asia/Bishkek',
            },
          );
        }
        await pro.refresh();
        await pro.loadOffers();
      }

      Future<void> showPaywall(String language) async {
        await tester.pumpWidget(
          MaterialApp(
            key: ValueKey(language),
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
          ),
        );
        await tester.pumpAndSettle();
        // Network work completes on real time, outside the widget clock.
        final end = DateTime.now().add(const Duration(seconds: 30));
        while (pro.state.loadingOffers && DateTime.now().isBefore(end)) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(pro.state.offersFailed, isFalse);
        expect(pro.state.offers, isNotEmpty);
        await tester.pumpAndSettle();
      }

      Future<void> buy(String response) async {
        // The runner waits for this marker, then handles the native SDK sheet.
        debugPrint('PAYMENT_E2E_SHEET $response');
        final button = find.byKey(const ValueKey('paywall.continue')).first;
        await tester.ensureVisible(button);
        await tester.tap(button);
        final end = DateTime.now().add(const Duration(seconds: 100));
        while (pro.state.busy && DateTime.now().isBefore(end)) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(pro.state.busy, isFalse);
        await tester.pumpAndSettle();
      }

      try {
        await signIn(0, family: true);
        expect(pro.state.plan?.isPro, isFalse);
        await showPaywall('en');
        debugPrint('PAYMENT_E2E_CHECK free_account');
        await buy('cancel');
        expect(pro.state.isPro, isFalse);
        expect(pro.state.notice, ProNotice.none);
        debugPrint('PAYMENT_E2E_CHECK canceled');
        await buy('failure');
        expect(pro.state.notice, ProNotice.failed);
        expect(pro.state.isPro, isFalse);
        debugPrint('PAYMENT_E2E_CHECK failed');
        await buy('success');
        // This requires a real RevenueCat webhook and a real API plan, not
        // merely a success response from the SDK.
        final deadline = DateTime.now().add(const Duration(seconds: 90));
        while (!pro.state.isPro && DateTime.now().isBefore(deadline)) {
          await tester.runAsync(() => pro.refresh());
          await tester.pump(const Duration(seconds: 1));
        }
        expect(pro.state.plan?.source, 'test_store');
        expect(pro.state.isPro, isTrue);
        expect(pro.state.plan?.isTrial, isTrue);
        debugPrint('PAYMENT_E2E_CHECK purchased_trial_webhook');
        if (const bool.fromEnvironment('E2E_WAIT_RENEWAL')) {
          debugPrint('PAYMENT_E2E_WAIT accelerated_trial_renewal');
          final renewalDeadline = DateTime.now().add(
            const Duration(minutes: 6),
          );
          final trialExpiration = pro.state.plan!.expiresAt;
          bool renewed() =>
              pro.state.isPro &&
              !pro.state.plan!.isTrial &&
              (pro.state.plan!.expiresAt?.isAfter(trialExpiration!) ?? false);
          // At the boundary the API may briefly return Free while the renewal
          // webhook is still travelling. That is not a completed renewal.
          while (!renewed() && DateTime.now().isBefore(renewalDeadline)) {
            await tester.runAsync(() async {
              await Future<void>.delayed(const Duration(seconds: 10));
              await Purchases.invalidateCustomerInfoCache();
              await Purchases.getCustomerInfo();
              await pro.refresh();
            });
            await tester.pump();
          }
          expect(pro.state.isPro, isTrue);
          expect(pro.state.plan!.isTrial, isFalse);
          expect(pro.state.plan!.willRenew, isTrue);
          expect(pro.state.plan!.expiresAt!.isAfter(trialExpiration!), isTrue);
          debugPrint('PAYMENT_E2E_CHECK trial_renewed_to_paid');
        }
        await showPaywall('ru');
        expect(find.byKey(const ValueKey('paywall.continue')), findsNothing);
        debugPrint('PAYMENT_E2E_CHECK russian_active_plan');
        final invite = await dio.post(
          '/v1/families/current/parent-invite-code',
        );
        final code = invite.data['invite_code'];

        await signIn(1);
        expect(pro.state.isPro, isFalse);
        await dio.post('/v1/families/join', data: {'invite_code': code});
        await pro.refresh();
        expect(pro.state.isPro, isTrue);
        expect(pro.state.plan?.paidByOtherParent, isTrue);
        await showPaywall('en');
        expect(find.byKey(const ValueKey('paywall.continue')), findsNothing);
        debugPrint('PAYMENT_E2E_CHECK second_parent_no_upsell');

        await signIn(0);
        await dio.delete('/v1/me');
        deleted.add(0);
        pro.reset();
        expect(pro.state.plan, isNull);
        await signIn(2, family: true);
        expect(pro.state.isPro, isFalse);
        // Test Store restores are scoped to its App User ID; unlike Apple it
        // has no shared Apple ID receipt to transfer to the new account.
        await pro.restore();
        expect(pro.state.notice, ProNotice.nothingToRestore);
        expect(pro.state.isPro, isFalse);
        debugPrint('PAYMENT_E2E_CHECK delete_new_account_empty_restore');
      } finally {
        await tester.pumpWidget(const SizedBox());
        for (var i = 0; i < emails.length; i++) {
          if (deleted.contains(i)) continue;
          await auth.signInWithPassword(
            email: emails[i],
            password: passwords[i],
          );
          await dio.get('/v1/me');
          await dio.delete('/v1/me');
          deleted.add(i);
        }
        await pro.close();
        await auth.signOut(scope: SignOutScope.local);
        dio.close();
        debugPrint('PAYMENT_E2E_CHECK all_disposable_accounts_deleted');
      }
    },
    timeout: const Timeout(Duration(minutes: 12)),
  );
}
