import 'package:safini/features/parent/domain/models/screen_time_model.dart';

/// One `GET /v1/children/{child_id}/app-usage` response: the per-app rows and
/// the whole-device budget they sit under. They arrive together because the
/// remaining minutes on a row are already capped by the global budget - reading
/// one without the other gives a number the child cannot actually spend.
class ChildAppUsageSnapshot {
  final List<ChildAppUsageModel> apps;
  final ScreenTimeModel screenTime;

  const ChildAppUsageSnapshot({required this.apps, required this.screenTime});

  static const ChildAppUsageSnapshot empty = ChildAppUsageSnapshot(
    apps: [],
    screenTime: ScreenTimeModel.none,
  );
}

/// One app's usage + redemption rule for a child, as returned by
/// `GET /v1/children/{child_id}/app-usage`.
class ChildAppUsageModel {
  final String appSlug;
  final String displayName;

  /// Manual block. The server reports no minutes left, purchased ones
  /// included, whatever [isLimited] and [dailyLimitMinutes] say.
  final bool isBlocked;

  /// Does `dailyLimitMinutes` apply at all. False means the app is never
  /// capped, which is what a parent means by "no limit".
  final bool isLimited;

  /// May the child spend coins on extra minutes for this app.
  final bool canRedeem;

  final int dailyLimitMinutes;
  final int usedMinutes;

  /// Null when the app is uncapped and no global cap is set, so there is no
  /// finite number to show.
  final int? remainingMinutesToday;

  /// Minutes bought with coins for today and not spent yet.
  final int bonusMinutesRemaining;
  final int redeemCoinCost;
  final int redeemRewardMinutes;

  /// The icon the child's phone uploaded for this app, as a path on the API.
  /// `null` until it has, or when the app is not on that phone.
  final String? iconUrl;

  const ChildAppUsageModel({
    required this.appSlug,
    required this.displayName,
    this.isBlocked = false,
    required this.isLimited,
    required this.canRedeem,
    required this.dailyLimitMinutes,
    required this.usedMinutes,
    required this.remainingMinutesToday,
    this.bonusMinutesRemaining = 0,
    required this.redeemCoinCost,
    required this.redeemRewardMinutes,
    this.iconUrl,
  });

  factory ChildAppUsageModel.fromJson(Map<String, dynamic> json) {
    int asInt(dynamic v) => v is num ? v.toInt() : 0;
    int? asNullableInt(dynamic v) => v is num ? v.toInt() : null;
    final iconUrl = json['icon_url'];
    return ChildAppUsageModel(
      appSlug: (json['app_slug'] ?? '').toString(),
      displayName: (json['display_name'] ?? '').toString(),
      // `is_limited` is the newer field; fall back to the deprecated
      // `is_enabled` alias so a build talking to an older API still reads.
      isBlocked: json['is_blocked'] == true,
      isLimited: json['is_limited'] as bool? ?? true,
      canRedeem: (json['can_redeem'] ?? json['is_enabled']) == true,
      dailyLimitMinutes: asInt(json['daily_limit_minutes']),
      usedMinutes: asInt(json['used_minutes']),
      remainingMinutesToday: asNullableInt(json['remaining_minutes_today']),
      bonusMinutesRemaining: asInt(json['bonus_minutes_remaining']),
      redeemCoinCost: asInt(json['redeem_coin_cost']),
      redeemRewardMinutes: asInt(json['redeem_reward_minutes']),
      iconUrl: iconUrl is String && iconUrl.isNotEmpty ? iconUrl : null,
    );
  }

  /// Body for `PUT /v1/children/{child_id}/app-rules/{app_slug}`.
  /// The endpoint requires the whole rule, so we always send all of it.
  Map<String, dynamic> toRuleJson() {
    return {
      // `is_enabled` used to carry both meanings at once. The server split it
      // into these two and keeps the old key as an alias for one release.
      'is_blocked': isBlocked,
      'is_limited': isLimited,
      'can_redeem': canRedeem,
      'daily_limit_minutes': dailyLimitMinutes,
      'redeem_coin_cost': redeemCoinCost,
      'redeem_reward_minutes': redeemRewardMinutes,
    };
  }

  ChildAppUsageModel copyWith({
    String? displayName,
    String? iconUrl,
    bool? isBlocked,
    bool? isLimited,
    bool? canRedeem,
    int? dailyLimitMinutes,
    int? redeemCoinCost,
    int? redeemRewardMinutes,
  }) {
    return ChildAppUsageModel(
      appSlug: appSlug,
      displayName: displayName ?? this.displayName,
      isBlocked: isBlocked ?? this.isBlocked,
      isLimited: isLimited ?? this.isLimited,
      canRedeem: canRedeem ?? this.canRedeem,
      dailyLimitMinutes: dailyLimitMinutes ?? this.dailyLimitMinutes,
      usedMinutes: usedMinutes,
      remainingMinutesToday: remainingMinutesToday,
      bonusMinutesRemaining: bonusMinutesRemaining,
      redeemCoinCost: redeemCoinCost ?? this.redeemCoinCost,
      redeemRewardMinutes: redeemRewardMinutes ?? this.redeemRewardMinutes,
      iconUrl: iconUrl ?? this.iconUrl,
    );
  }
}
