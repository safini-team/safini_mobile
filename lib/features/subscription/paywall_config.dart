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
/// {"layout": "short", "paywall": "native", "close_delay_s": 5,
///  "default_period": "year", "hard": false, "promo": "BLOGGER20",
///  "exit_gift_days": 14}
/// ```
///
/// `"hard": true` is the hard paywall (SAF-302): no close button, and it
/// comes back on the next launch until the family has Pro. RevenueCat serves
/// it by App Store country, never by the app's language.
///
/// `"exit_gift_days"` above 0 offers that many days of free Pro to a parent
/// who closes the onboarding paywall without buying (`POST
/// /v1/billing/pro-gift`). RevenueCat serves it by country like `hard`; the
/// server gives it once, to a family that never had Pro.
///
/// `"promo"` marks a discount offering, served by a targeting rule on the
/// `promo_code` customer attribute to parents who typed one of its codes in
/// the promo box. Its value is the code, upper case, as the paywall shows it
/// ("Code BLOGGER20 applied"); an offering without it tells the box the code
/// is unknown.
class PaywallConfig {
  const PaywallConfig({
    this.layout = PaywallLayout.long,
    this.renderer = PaywallRenderer.native,
    this.closeDelay = const Duration(seconds: 5),
    this.defaultPeriod = ProPeriod.year,
    this.hard = false,
    this.promo,
    this.exitGiftDays = 0,
  });

  static const PaywallConfig defaults = PaywallConfig();

  /// The longest the close button may stay hidden.
  static const Duration maxCloseDelay = Duration(seconds: 30);

  /// The longest paywall gift; the server refuses more.
  static const int maxExitGiftDays = 30;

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
      hard: metadata['hard'] == true,
      promo: switch (metadata['promo']) {
        final String promo when promo.trim().isNotEmpty => promo.trim(),
        _ => null,
      },
      exitGiftDays: switch (metadata['exit_gift_days']) {
        final num days when days >= 1 => days.round().clamp(1, maxExitGiftDays),
        _ => 0,
      },
    );
  }

  final PaywallLayout layout;
  final PaywallRenderer renderer;

  /// How long the close button stays hidden on the onboarding paywall.
  final Duration closeDelay;

  /// The plan the paywall selects first.
  final ProPeriod defaultPeriod;

  /// No way out but buying or restoring (SAF-302).
  final bool hard;

  /// The code this discount offering was served for; null on every other
  /// offering.
  final String? promo;

  /// Days of free Pro offered when the onboarding paywall is closed; 0 for
  /// no offer.
  final int exitGiftDays;
}
