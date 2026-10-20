enum IosBlockedAppReason { paused, dayCap, outOfTime, needCoins, available }

class IosBlockTask {
  const IosBlockTask({
    required this.id,
    required this.title,
    required this.coins,
  });
  final String id;
  final String title;
  final int coins;
  Map<String, Object> toNative() => {'id': id, 'title': title, 'coins': coins};
}

/// A policy/threshold observation, not a DeviceActivityReport export. A reached
/// allowance can fill its budget bar; exact unobserved usage stays unknown.
class IosBlockedApp {
  const IosBlockedApp({
    required this.childId,
    required this.slug,
    required this.name,
    this.iconUrl,
    this.paused = false,
    this.dayCap = false,
    this.limitReached = false,
    this.limited = true,
    this.allowanceMinutes,
    this.nextResetAt,
    this.balance,
    this.balanceUpdatedAt,
    this.canRedeem = false,
    this.cost,
    this.rewardMinutes,
    this.tasks = const [],
    this.currentStoreAvailable = false,
    this.nativePurchaseReady = false,
  });

  final String childId;
  final String slug;
  final String name;
  final String? iconUrl;
  final bool paused, dayCap, limitReached, limited;
  final int? allowanceMinutes;
  final DateTime? nextResetAt;
  final int? balance;
  final DateTime? balanceUpdatedAt;
  final bool canRedeem;
  final int? cost, rewardMinutes;
  final List<IosBlockTask> tasks;
  final bool currentStoreAvailable, nativePurchaseReady;

  factory IosBlockedApp.fromNative(Map<String, dynamic> value) {
    int? number(String key) => (value[key] as num?)?.toInt();
    final slug = value['app_slug'] as String? ?? '';
    final child = value['child_id'] as String? ?? '';
    if (slug.isEmpty || child.isEmpty) {
      throw const FormatException('Missing blocked-app identity');
    }
    final updated = value['content_updated_at'] as num?;
    return IosBlockedApp(
      childId: child,
      slug: slug,
      name: value['display_name'] as String? ?? slug,
      paused: value['is_blocked'] == true,
      dayCap: value['global_blocked'] == true,
      limited: value['is_limited'] == true,
      limitReached: value['limit_reached'] == true,
      allowanceMinutes: number('allowance_minutes'),
      nextResetAt: DateTime.tryParse(value['next_reset_at'] as String? ?? ''),
      balance: number('balance'),
      balanceUpdatedAt: updated == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(
              (updated * 1000).round(),
              isUtc: true,
            ),
      canRedeem: value['can_redeem'] == true,
      cost: number('redeem_coin_cost'),
      rewardMinutes: number('redeem_reward_minutes'),
      tasks: [
        for (final task in (value['tasks'] as List? ?? []).whereType<Map>())
          if (task['id'] is String &&
              task['title'] is String &&
              task['coins'] is num)
            IosBlockTask(
              id: task['id'],
              title: task['title'],
              coins: (task['coins'] as num).toInt(),
            ),
      ],
    );
  }

  bool get restricted => paused || dayCap || limitReached;
  bool get hasOffer =>
      limited &&
      canRedeem &&
      cost != null &&
      cost! >= 0 &&
      rewardMinutes != null &&
      rewardMinutes! > 0;
  int? get missingCoins => balance == null || cost == null
      ? null
      : (cost! - balance!).clamp(0, 999999);
  bool get canBuy =>
      restricted &&
      !paused &&
      !dayCap &&
      hasOffer &&
      currentStoreAvailable &&
      nativePurchaseReady &&
      missingCoins == 0;
  IosBlockedAppReason get reason {
    if (paused) return IosBlockedAppReason.paused;
    if (dayCap) return IosBlockedAppReason.dayCap;
    if (!restricted) return IosBlockedAppReason.available;
    if (hasOffer && (missingCoins ?? 0) > 0) {
      return IosBlockedAppReason.needCoins;
    }
    return IosBlockedAppReason.outOfTime;
  }

  /// Only a complete fresh store read enables a purchase. Offline content can
  /// still explain a block without presenting a cached balance as current.
  IosBlockedApp withContent({
    required int balance,
    required List<IosBlockTask> tasks,
    required bool nativeReady,
    required DateTime observedAt,
    bool canRedeem = false,
    int? cost,
    int? rewardMinutes,
    String? name,
    String? iconUrl,
  }) => IosBlockedApp(
    childId: childId,
    slug: slug,
    name: name ?? this.name,
    iconUrl: iconUrl ?? this.iconUrl,
    paused: paused,
    dayCap: dayCap,
    limited: limited,
    limitReached: limitReached,
    allowanceMinutes: allowanceMinutes,
    nextResetAt: nextResetAt,
    balance: balance,
    balanceUpdatedAt: observedAt,
    canRedeem: canRedeem,
    cost: cost,
    rewardMinutes: rewardMinutes,
    tasks: tasks,
    currentStoreAvailable: true,
    nativePurchaseReady: nativeReady,
  );
}

class IosBlockPurchaseResult {
  const IosBlockPurchaseResult({
    required this.granted,
    this.applied = false,
    this.message,
  });
  final bool granted;
  final bool applied;
  final String? message;
}
