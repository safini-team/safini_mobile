/// A moment worth sharing: what a child did, as a parent would brag about it.
///
/// The parent sees one at a time on Today and may turn it into a picture for
/// the share sheet. Nothing here leaves the phone unless they do.
library;

enum WinKind {
  /// The first task a parent ever approved for this child.
  firstTask,

  /// Days in a row with a task done, at a milestone in [streakMilestones].
  streak,

  /// Tasks done in the last seven days, offered on the family's Sunday.
  week,
}

/// Streak lengths that earn a card. Past the last one, every 50 days more.
const streakMilestones = [3, 7, 14, 30, 60, 100];

/// Fewer tasks than this in a week is not a week to brag about.
const weekMinTasks = 3;

class Win {
  const Win({
    required this.kind,
    required this.childId,
    required this.childName,
    required this.count,
    this.coins = 0,
    required this.key,
  });

  final WinKind kind;
  final String childId;
  final String childName;

  /// Days for [WinKind.streak], tasks for [WinKind.week], 1 for
  /// [WinKind.firstTask].
  final int count;

  /// Coins earned in the week; 0 for the other kinds.
  final int coins;

  /// Stable per child and occasion, so a card the parent has seen or closed
  /// never comes back.
  final String key;

  @override
  bool operator ==(Object other) =>
      other is Win &&
      other.kind == kind &&
      other.childId == childId &&
      other.childName == childName &&
      other.count == count &&
      other.coins == coins &&
      other.key == key;

  @override
  int get hashCode => Object.hash(kind, childId, childName, count, coins, key);

  @override
  String toString() => 'Win($key, $count, coins: $coins)';
}

/// A coin ledger row, as `GET /v1/children/{id}/wallet` returns it.
class LedgerEntry {
  const LedgerEntry({
    required this.type,
    required this.amount,
    required this.createdAt,
  });

  final String type;
  final int amount;
  final DateTime createdAt;

  bool get isTaskReward => type == 'task_reward';

  static LedgerEntry? fromJson(Object? json) {
    if (json is! Map) return null;
    final at = DateTime.tryParse(json['created_at']?.toString() ?? '');
    if (at == null) return null;
    return LedgerEntry(
      type: json['entry_type']?.toString() ?? '',
      amount: (json['amount'] as num?)?.toInt() ?? 0,
      createdAt: at.toUtc(),
    );
  }
}

/// The wallet endpoint returns at most this many rows, newest first.
const walletPageSize = 50;

/// The streak milestone [days] has reached, or null below the first one.
int? streakMilestone(int days) {
  if (days < streakMilestones.first) return null;
  final last = streakMilestones.last;
  if (days >= last) return last + (days - last) ~/ 50 * 50;
  return streakMilestones.lastWhere((m) => m <= days);
}

/// The win to offer for one child now, or null.
///
/// [ledger] is the wallet history, newest first, as the server sends it.
/// [today] is the family's local calendar date (only its date is read), and
/// [now] the current instant. [seen] holds keys of wins already shown.
///
/// The first task wins over a streak, which wins over the week: a family gets
/// one card at a time and the rarest moment first.
Win? pickWin({
  required String childId,
  required String childName,
  required int streakDays,
  required List<LedgerEntry> ledger,
  required DateTime today,
  required DateTime now,
  required Set<String> seen,
}) {
  final rewards = ledger.where((e) => e.isTaskReward).toList();
  final weekAgo = now.subtract(const Duration(days: 7));

  // The whole history fits in one page, so "one reward" really is the first.
  // Older than a week and it is no news any more.
  final wholeHistory = ledger.length < walletPageSize;
  if (wholeHistory &&
      rewards.length == 1 &&
      rewards.single.createdAt.isAfter(weekAgo)) {
    final win = Win(
      kind: WinKind.firstTask,
      childId: childId,
      childName: childName,
      count: 1,
      key: 'first.$childId',
    );
    if (!seen.contains(win.key)) return win;
  }

  final milestone = streakMilestone(streakDays);
  if (milestone != null) {
    final win = Win(
      kind: WinKind.streak,
      childId: childId,
      childName: childName,
      count: streakDays,
      key: 'streak.$childId.$milestone',
    );
    if (!seen.contains(win.key)) return win;
  }

  if (today.weekday == DateTime.sunday) {
    // A full page that does not reach back a week would undercount.
    final reachesBack = wholeHistory || ledger.last.createdAt.isBefore(weekAgo);
    final week = rewards.where((e) => e.createdAt.isAfter(weekAgo)).toList();
    if (reachesBack && week.length >= weekMinTasks) {
      final day = '${today.year}-${today.month}-${today.day}';
      final win = Win(
        kind: WinKind.week,
        childId: childId,
        childName: childName,
        count: week.length,
        coins: week.fold(0, (sum, e) => sum + e.amount),
        key: 'week.$childId.$day',
      );
      if (!seen.contains(win.key)) return win;
    }
  }
  return null;
}
