import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:safini/features/subscription/revenuecat_paywall.dart';

void main() {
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
