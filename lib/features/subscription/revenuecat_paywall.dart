import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:safini/features/subscription/pro_store.dart';

/// A paywall built in RevenueCat's paywall editor (SAF-297), shown when a
/// placement's offering says `"paywall": "rc"`. It lets a new design be
/// tested against ours without an app release.
///
/// RevenueCat buys and restores on its own; the server still decides about
/// Pro, so [onPurchased] and [onRestored] only start waiting for it.
/// [variables] fill `{{ custom.<key> }}` in the editor's text, like the
/// child's name.
class RevenueCatPaywall extends StatelessWidget {
  const RevenueCatPaywall({
    super.key,
    required this.offering,
    required this.onPurchased,
    required this.onRestored,
    required this.onClose,
    required this.onError,
    required this.onPending,
    required this.onPurchaseStarted,
    required this.onPurchaseCancelled,
    required this.isCurrentSession,
    this.busy = false,
    this.variables = const {},
  });

  final Offering offering;
  final VoidCallback onPurchased;
  final void Function({required bool hasPro}) onRestored;
  final VoidCallback onError;
  final VoidCallback onPending;
  final VoidCallback onPurchaseStarted;
  final VoidCallback onPurchaseCancelled;
  final bool Function() isCurrentSession;
  final bool busy;
  /// Null on a hard paywall: RevenueCat shows no close button.
  final VoidCallback? onClose;
  final Map<String, String> variables;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AbsorbPointer(
          absorbing: busy,
          child: PaywallView(
            offering: offering,
            displayCloseButton: onClose != null,
            customVariables: {
              for (final MapEntry(:key, :value) in variables.entries)
                key: CustomVariableValue.string(value),
            },
            onPurchaseStarted: (_) {
              if (context.mounted && isCurrentSession()) onPurchaseStarted();
            },
            onPurchaseCancelled: () {
              if (context.mounted && isCurrentSession()) onPurchaseCancelled();
            },
            onPurchaseCompleted: (_, _) {
              if (context.mounted && isCurrentSession()) onPurchased();
            },
            onRestoreCompleted: (customer) {
              if (context.mounted && isCurrentSession()) {
                onRestored(hasPro: RevenueCatProStore.hasProEntitlement(customer));
              }
            },
            onPurchaseError: (error) {
              if (!context.mounted || !isCurrentSession()) return;
              if (error.code == PurchasesErrorCode.paymentPendingError) {
                onPending();
              } else {
                onError();
              }
            },
            onRestoreError: (_) {
              if (context.mounted && isCurrentSession()) onError();
            },
            onDismiss: () {
              if (context.mounted && isCurrentSession() && !busy) onClose?.call();
            },
          ),
        ),
        if (busy)
          const Positioned.fill(
            child: ColoredBox(
              color: Color(0x66FFFFFF),
              child: Center(child: CircularProgressIndicator.adaptive()),
            ),
          ),
      ],
    );
  }
}
