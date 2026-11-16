import 'package:flutter_test/flutter_test.dart';
import 'package:safini/features/share_win/win.dart';
import 'package:safini/features/share_win/win_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // A Sunday, and a Monday, both at noon UTC.
  final sunday = DateTime.utc(2026, 11, 15, 12);
  final monday = DateTime.utc(2026, 11, 16, 12);

  LedgerEntry reward(DateTime at, [int amount = 10]) =>
      LedgerEntry(type: 'task_reward', amount: amount, createdAt: at);
  LedgerEntry spend(DateTime at) =>
      LedgerEntry(type: 'app_time_redeem', amount: -5, createdAt: at);

  Win? pick({
    int streak = 0,
    List<LedgerEntry> ledger = const [],
    DateTime? now,
    Set<String> seen = const {},
  }) {
    final at = now ?? monday;
    return pickWin(
      childId: 'c1',
      childName: 'Ali',
      streakDays: streak,
      ledger: ledger,
      today: at,
      now: at,
      seen: seen,
    );
  }

  group('streakMilestone', () {
    test('is null below three days', () {
      expect(streakMilestone(0), isNull);
      expect(streakMilestone(2), isNull);
    });

    test('is the last milestone reached', () {
      expect(streakMilestone(3), 3);
      expect(streakMilestone(6), 3);
      expect(streakMilestone(7), 7);
      expect(streakMilestone(29), 14);
      expect(streakMilestone(100), 100);
    });

    test('keeps going every 50 days past 100', () {
      expect(streakMilestone(149), 100);
      expect(streakMilestone(150), 150);
      expect(streakMilestone(260), 250);
    });
  });

  group('first task', () {
    test('is offered for the only reward, this week', () {
      final win = pick(
        ledger: [reward(monday.subtract(const Duration(hours: 2)))],
      );
      expect(win?.kind, WinKind.firstTask);
      expect(win?.key, 'first.c1');
    });

    test('is not offered once a second task is paid', () {
      final win = pick(
        ledger: [
          reward(monday.subtract(const Duration(hours: 1))),
          reward(monday.subtract(const Duration(hours: 3))),
        ],
      );
      expect(win, isNull);
    });

    test('is not offered when the reward is over a week old', () {
      expect(
        pick(ledger: [reward(monday.subtract(const Duration(days: 8)))]),
        isNull,
      );
    });

    test('is not offered when the history may go back further', () {
      final ledger = [
        reward(monday.subtract(const Duration(hours: 1))),
        for (var i = 0; i < walletPageSize - 1; i++)
          spend(monday.subtract(Duration(hours: 2 + i))),
      ];
      expect(pick(ledger: ledger), isNull);
    });

    test('gives way to the streak once seen', () {
      final win = pick(
        streak: 3,
        ledger: [reward(monday.subtract(const Duration(hours: 1)))],
        seen: {'first.c1'},
      );
      expect(win?.kind, WinKind.streak);
    });
  });

  group('streak', () {
    test('is offered at a milestone with the live count', () {
      final win = pick(streak: 9);
      expect(win?.kind, WinKind.streak);
      expect(win?.count, 9);
      expect(win?.key, 'streak.c1.7');
    });

    test('is not offered again for the same milestone', () {
      expect(pick(streak: 10, seen: {'streak.c1.7'}), isNull);
    });

    test('comes back at the next milestone', () {
      expect(pick(streak: 14, seen: {'streak.c1.7'})?.key, 'streak.c1.14');
    });
  });

  group('week', () {
    List<LedgerEntry> tasks(int n, DateTime now) => [
      for (var i = 0; i < n; i++) reward(now.subtract(Duration(days: i)), 20),
    ];

    test('is offered on Sunday with the tasks and coins of seven days', () {
      final ledger = [
        ...tasks(4, sunday),
        reward(sunday.subtract(const Duration(days: 9)), 99),
      ];
      final win = pick(ledger: ledger, now: sunday, seen: {'first.c1'});
      expect(win?.kind, WinKind.week);
      expect(win?.count, 4);
      expect(win?.coins, 80);
      expect(win?.key, 'week.c1.2026-11-15');
    });

    test('is not offered on other days', () {
      expect(pick(ledger: tasks(5, monday), now: monday), isNull);
    });

    test('needs at least three tasks', () {
      expect(pick(ledger: tasks(2, sunday), now: sunday), isNull);
    });

    test('is not offered when a full page stops short of a week', () {
      final ledger = [
        ...tasks(3, sunday),
        for (var i = 0; i < walletPageSize - 3; i++)
          spend(sunday.subtract(Duration(minutes: 10 + i))),
      ];
      expect(pick(ledger: ledger, now: sunday), isNull);
    });

    test('loses to a streak the same day', () {
      final win = pick(streak: 7, ledger: tasks(5, sunday), now: sunday);
      expect(win?.kind, WinKind.streak);
    });
  });

  group('LedgerEntry.fromJson', () {
    test('reads a wallet row', () {
      final entry = LedgerEntry.fromJson({
        'entry_type': 'task_reward',
        'amount': 20,
        'created_at': '2026-03-26T12:00:00Z',
      });
      expect(entry?.isTaskReward, isTrue);
      expect(entry?.amount, 20);
      expect(entry?.createdAt, DateTime.utc(2026, 3, 26, 12));
    });

    test('skips a row without a date', () {
      expect(LedgerEntry.fromJson({'entry_type': 'task_reward'}), isNull);
      expect(LedgerEntry.fromJson('nope'), isNull);
    });
  });

  group('WinStore', () {
    test('remembers seen keys', () async {
      SharedPreferences.setMockInitialValues({});
      final store = WinStore(await SharedPreferences.getInstance());
      expect(store.seen(), isEmpty);
      await store.markSeen('streak.c1.7');
      await store.markSeen('streak.c1.7');
      expect(store.seen(), {'streak.c1.7'});
    });

    test('does nothing without prefs', () async {
      final store = WinStore(null);
      await store.markSeen('x');
      expect(store.seen(), isEmpty);
    });
  });
}
