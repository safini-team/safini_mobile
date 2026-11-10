import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:safini/features/subscription/revenuecat_paywall.dart';
import 'package:safini/core/analytics/meta_app_events.dart';

void main() {
  testWidgets(
    'only successful current-session purchases request verified Meta revenue',
    (tester) async {
      const channel = MethodChannel('com.safini.app/meta_app_events');
      final calls = <MethodCall>[];
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      final measurement = MetaAppEvents();
      MetaAppEvents.shared = measurement;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            return null;
          });
      addTearDown(() {
        MetaAppEvents.shared = null;
        debugDefaultTargetPlatformOverride = null;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);
      });
      await measurement.setParentMode(true);
      calls.clear();
      var currentSession = true;
      late PaywallView native;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              final bridge =
                  RevenueCatPaywall(
                        offering: const Offering('qa', 'QA', {}, []),
                        onPurchased: () {},
                        onRestored: ({required hasPro}) {},
                        onClose: () {},
                        onError: () {},
                        onPending: () {},
                        onPurchaseStarted: () {},
                        onPurchaseCancelled: () {},
                        isCurrentSession: () => currentSession,
                      ).build(context)
                      as Stack;
              native =
                  (bridge.children.first as AbsorbPointer).child!
                      as PaywallView;
              return const SizedBox();
            },
          ),
        ),
      );
      const customer = CustomerInfo(
        EntitlementInfos({}, {}),
        {},
        [],
        [],
        [],
        '2026-10-24',
        'qa',
        {},
        '2026-10-24',
      );
      const transaction = StoreTransaction('123', 'pro.yearly', '2026-10-24');
      native.onPurchaseCancelled!();
      native.onRestoreCompleted!(customer);
      native.onPurchaseCompleted!(customer, transaction);
      await tester.pump();
      expect(
        calls
            .where((call) => call.method == 'reportTransaction')
            .single
            .arguments,
        {'productId': 'pro.yearly', 'transactionId': '123'},
      );
      expect(
        calls.where((call) => call.method == 'reportTransaction'),
        hasLength(1),
      );
      calls.clear();
      currentSession = false;
      native.onPurchaseCompleted!(customer, transaction);
      await tester.pump();
      expect(calls, isEmpty);
      debugDefaultTargetPlatformOverride = null;
    },
  );
  testWidgets('RevenueCat pending, errors and empty restores stay distinct', (
    tester,
  ) async {
    final events = <String>[];
    var currentSession = true;
    late PaywallView native;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            // Inspect the bridge without mounting an actual platform view in a
            // widget test. Native SDK/API behavior has separate integration tests.
            final bridge =
                RevenueCatPaywall(
                      offering: const Offering('qa', 'QA', {}, []),
                      onPurchased: () => events.add('purchased'),
                      onRestored: ({required hasPro}) =>
                          events.add('restored:$hasPro'),
                      onClose: () => events.add('closed'),
                      onError: () => events.add('failed'),
                      onPending: () => events.add('pending'),
                      onPurchaseStarted: () => events.add('started'),
                      onPurchaseCancelled: () => events.add('canceled'),
                      isCurrentSession: () => currentSession,
                    ).build(context)
                    as Stack;
            native =
                (bridge.children.first as AbsorbPointer).child! as PaywallView;
            return const SizedBox();
          },
        ),
      ),
    );
    native.onPurchaseError!(
      const PurchasesError(
        PurchasesErrorCode.paymentPendingError,
        'Ask to Buy',
        '',
        '',
      ),
    );
    native.onPurchaseError!(
      const PurchasesError(
        PurchasesErrorCode.storeProblemError,
        'Unavailable',
        '',
        '',
      ),
    );
    native.onRestoreCompleted!(
      const CustomerInfo(
        EntitlementInfos({}, {}),
        {},
        [],
        [],
        [],
        '2026-10-19',
        'qa',
        {},
        '2026-10-19',
      ),
    );
    native.onPurchaseCancelled!();
    expect(events, ['pending', 'failed', 'restored:false', 'canceled']);

    currentSession = false;
    native.onPurchaseCancelled!();
    expect(events, hasLength(4));
    await tester.pumpWidget(const SizedBox());
    native.onPurchaseError!(
      const PurchasesError(
        PurchasesErrorCode.storeProblemError,
        'Late old-account callback',
        '',
        '',
      ),
    );
    native.onDismiss!();
    expect(events, hasLength(4));
  });
}
