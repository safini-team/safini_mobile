import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';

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
    this.variables = const {},
  });

  final Offering offering;
  final VoidCallback onPurchased;
  final VoidCallback onRestored;
  /// Null on a hard paywall: RevenueCat shows no close button.
  final VoidCallback? onClose;
  final Map<String, String> variables;

  @override
  Widget build(BuildContext context) {
    return PaywallView(
      offering: offering,
      displayCloseButton: onClose != null,
      customVariables: {
        for (final MapEntry(:key, :value) in variables.entries)
          key: CustomVariableValue.string(value),
      },
      onPurchaseCompleted: (_, _) => onPurchased(),
      onRestoreCompleted: (_) => onRestored(),
      onDismiss: onClose,
    );
  }
}
