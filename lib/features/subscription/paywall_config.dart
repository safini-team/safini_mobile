import 'package:safini/features/subscription/pro_store.dart';

/// Where a paywall opens (SAF-297). RevenueCat can serve a different offering,
/// and so a different paywall, to each one, and run experiments on any of
/// them. The id is the placement identifier in RevenueCat's dashboard.
enum ProPlacement {
  onboarding('onboarding'),
  freeLimit('free_limit'),
  settings('settings'),
  finiPaused('fini_paused');

  const ProPlacement(this.id);

  final String id;
}

/// 14A, the long paywall with the trial timeline, reviews and FAQ, or 14B,
/// the short one with the Free vs Pro table (SAF-294 canvas).
enum PaywallLayout { long, short }

/// Our own paywall, or one built in RevenueCat's paywall editor.
enum PaywallRenderer { native, revenueCat }

/// What RevenueCat says about one placement's paywall, read from the
/// offering's metadata. Only the paywall is remote; onboarding is built in.
/// Every key is optional: a missing or unknown value keeps the default, so a
/// typo in the dashboard never breaks a paywall, and no network means the
/// defaults.
///
/// ```json
/// {"layout": "short", "paywall": "native", "close_delay_s": 3,
///  "default_period": "year"}
/// ```
class PaywallConfig {
  const PaywallConfig({
    this.layout = PaywallLayout.long,
    this.renderer = PaywallRenderer.native,
    this.closeDelay = const Duration(seconds: 3),
    this.defaultPeriod = ProPeriod.year,
  });

  static const PaywallConfig defaults = PaywallConfig();

  /// The longest the close button may stay hidden.
  static const Duration maxCloseDelay = Duration(seconds: 30);

  factory PaywallConfig.fromMetadata(Map<String, Object?> metadata) {
    const fallback = PaywallConfig.defaults;
    final delay = metadata['close_delay_s'];
    return PaywallConfig(
      layout: switch (metadata['layout']) {
        'long' => PaywallLayout.long,
        'short' => PaywallLayout.short,
        _ => fallback.layout,
      },
      renderer: switch (metadata['paywall']) {
        'native' => PaywallRenderer.native,
        'rc' => PaywallRenderer.revenueCat,
        _ => fallback.renderer,
      },
      closeDelay: delay is num && delay >= 0
          ? Duration(
              milliseconds: (delay * 1000).round().clamp(
                0,
                maxCloseDelay.inMilliseconds,
              ),
            )
          : fallback.closeDelay,
      defaultPeriod: switch (metadata['default_period']) {
        'year' => ProPeriod.year,
        'month' => ProPeriod.month,
        _ => fallback.defaultPeriod,
      },
    );
  }

  final PaywallLayout layout;
  final PaywallRenderer renderer;

  /// How long the close button stays hidden on the onboarding paywall.
  final Duration closeDelay;

  /// The plan the paywall selects first.
  final ProPeriod defaultPeriod;
}
