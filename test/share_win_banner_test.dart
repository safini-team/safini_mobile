import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/share_win/win.dart';
import 'package:safini/features/share_win/win_banner.dart';
import 'package:safini/features/share_win/win_cubit.dart';
import 'package:safini/features/share_win/win_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Api extends WinApi {
  _Api([this.rows = const []]) : super(Dio());

  List<LedgerEntry> rows;
  int calls = 0;
  bool fail = false;

  @override
  Future<List<LedgerEntry>> ledger(String childId) async {
    calls++;
    if (fail) throw Exception('offline');
    return rows;
  }
}

// A Monday, so no week card gets in the way.
final _monday = DateTime(2026, 11, 16, 12);

Future<WinStore> _store() async {
  SharedPreferences.setMockInitialValues({});
  return WinStore(await SharedPreferences.getInstance());
}

void main() {
  group('WinCubit', () {
    test('offers the streak milestone for the child on screen', () async {
      final cubit = WinCubit(_Api(), await _store(), now: () => _monday);
      await cubit.observe(childId: 'c1', childName: 'Ali', streakDays: 7);
      expect(cubit.state?.key, 'streak.c1.7');
      expect(cubit.state?.childName, 'Ali');
    });

    test('offers the first task from the wallet', () async {
      final api = _Api([
        LedgerEntry(
          type: 'task_reward',
          amount: 10,
          createdAt: _monday.toUtc().subtract(const Duration(hours: 2)),
        ),
      ]);
      final cubit = WinCubit(api, await _store(), now: () => _monday);
      await cubit.observe(childId: 'c1', childName: 'Ali', streakDays: 0);
      expect(cubit.state?.kind, WinKind.firstTask);
    });

    test('reads the wallet once per child until it is stale', () async {
      var now = _monday;
      final api = _Api();
      final cubit = WinCubit(api, await _store(), now: () => now);
      await cubit.observe(childId: 'c1', childName: 'Ali', streakDays: 0);
      await cubit.observe(childId: 'c1', childName: 'Ali', streakDays: 0);
      expect(api.calls, 1);
      now = now.add(const Duration(minutes: 11));
      await cubit.observe(childId: 'c1', childName: 'Ali', streakDays: 0);
      expect(api.calls, 2);
    });

    test('reads the wallet again at once when the balance moved', () async {
      final api = _Api();
      final cubit = WinCubit(api, await _store(), now: () => _monday);
      await cubit.observe(
        childId: 'c1',
        childName: 'Ali',
        streakDays: 0,
        coins: 0,
      );
      expect(cubit.state, isNull);

      // The parent approves the first task: 10 coins land.
      api.rows = [
        LedgerEntry(
          type: 'task_reward',
          amount: 10,
          createdAt: _monday.toUtc(),
        ),
      ];
      await cubit.observe(
        childId: 'c1',
        childName: 'Ali',
        streakDays: 1,
        coins: 10,
      );
      expect(api.calls, 2);
      expect(cubit.state?.kind, WinKind.firstTask);
    });

    test('a wallet that fails to load still allows a streak card', () async {
      final api = _Api()..fail = true;
      final cubit = WinCubit(api, await _store(), now: () => _monday);
      await cubit.observe(childId: 'c1', childName: 'Ali', streakDays: 3);
      expect(cubit.state?.kind, WinKind.streak);
    });

    test(
      'a closed card stays closed, and no other comes this session',
      () async {
        final store = await _store();
        final cubit = WinCubit(_Api(), store, now: () => _monday);
        await cubit.observe(childId: 'c1', childName: 'Ali', streakDays: 7);
        await cubit.done(cubit.state!);
        expect(cubit.state, isNull);
        expect(store.seen(), {'streak.c1.7'});

        await cubit.observe(childId: 'c2', childName: 'Bek', streakDays: 14);
        expect(cubit.state, isNull);

        final next = WinCubit(_Api(), store, now: () => _monday);
        await next.observe(childId: 'c1', childName: 'Ali', streakDays: 8);
        expect(next.state, isNull);
        await next.observe(childId: 'c2', childName: 'Bek', streakDays: 14);
        expect(next.state?.key, 'streak.c2.14');
      },
    );
  });

  group('WinBannerHost', () {
    Future<WinCubit> pump(
      WidgetTester tester, {
      required Future<bool> Function(BuildContext, Win) share,
      String locale = 'en',
    }) async {
      final cubit = WinCubit(_Api(), await _store(), now: () => _monday);
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          home: Scaffold(
            body: BlocProvider.value(
              value: cubit,
              child: WinBannerHost(
                childId: 'c1',
                childName: 'Ali',
                streakDays: 7,
                share: share,
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pumpAndSettle();
      return cubit;
    }

    testWidgets('says what the child did', (tester) async {
      await pump(tester, share: (_, _) async => false);
      expect(find.text('Ali · 7 days in a row'), findsOneWidget);
      expect(find.text('Share it with family and friends'), findsOneWidget);
    });

    testWidgets('reads in Russian', (tester) async {
      await pump(tester, share: (_, _) async => false, locale: 'ru');
      expect(find.text('Ali · 7 дней подряд'), findsOneWidget);
      expect(find.text('Поделиться'), findsOneWidget);
    });

    testWidgets('the cross hides it for good', (tester) async {
      final cubit = await pump(tester, share: (_, _) async => false);
      await tester.tap(find.byKey(const ValueKey('win-banner-close')));
      await tester.pumpAndSettle();
      expect(find.textContaining('days in a row'), findsNothing);
      expect(cubit.state, isNull);
    });

    testWidgets('a share hides it, a cancelled one keeps it', (tester) async {
      var answer = false;
      Win? asked;
      await pump(
        tester,
        share: (_, win) async {
          asked = win;
          return answer;
        },
      );
      await tester.tap(find.byKey(const ValueKey('win-banner-share')));
      await tester.pumpAndSettle();
      expect(asked?.key, 'streak.c1.7');
      expect(find.text('Ali · 7 days in a row'), findsOneWidget);

      answer = true;
      await tester.tap(find.byKey(const ValueKey('win-banner-share')));
      await tester.pumpAndSettle();
      expect(find.text('Ali · 7 days in a row'), findsNothing);
    });
  });
}
