import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/fini_alive.dart';
import 'package:safini/features/child/snow_return/snow_return.dart';
import 'package:safini/features/child/snow_return/snow_visits.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _start = DateTime(2027, 1, 1, 12);

Future<SnowVisits> _visits() async {
  SharedPreferences.setMockInitialValues({});
  return SnowVisits(await SharedPreferences.getInstance());
}

Widget _host(Widget child) => MaterialApp(
  theme: AppTheme.light,
  locale: const Locale('ru'),
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: child,
);

void main() {
  group('a long break', () {
    test('three days away is greeted, once', () async {
      final visits = await _visits();
      expect(visits.arrive('kid', _start), isFalse, reason: 'first visit');

      final back = _start.add(const Duration(days: 3));
      expect(visits.arrive('kid', back), isTrue);
      expect(visits.arrive('kid', back), isFalse);
    });

    test('a visit in between starts the count again', () async {
      final visits = await _visits();
      visits.arrive('kid', _start);
      expect(
        visits.arrive('kid', _start.add(const Duration(days: 2))),
        isFalse,
      );
      expect(
        visits.arrive('kid', _start.add(const Duration(days: 4))),
        isFalse,
      );
    });

    test('a clock set back is not a long break', () async {
      final visits = await _visits();
      visits.arrive('kid', _start);
      expect(
        visits.arrive('kid', _start.subtract(const Duration(days: 30))),
        isFalse,
      );
    });

    test('two children on one phone are counted apart', () async {
      final visits = await _visits();
      visits.arrive('kid', _start);
      expect(
        visits.arrive('other', _start.add(const Duration(days: 9))),
        isFalse,
      );
    });
  });

  group('the snow', () {
    testWidgets('wiping wakes Fini, then Safini opens', (tester) async {
      var done = 0;
      await tester.pumpWidget(_host(SnowReturn(onDone: () => done++)));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Давно тебя не было'), findsOneWidget);
      expect(find.byType(SleepingFini), findsOneWidget);

      await tester.pump(const Duration(seconds: 2));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Сотри снег'), findsOneWidget);

      // One small touch is not enough.
      final finger = await tester.startGesture(const Offset(40, 300));
      await finger.moveBy(const Offset(60, 0));
      await tester.pump();
      expect(find.byType(SleepingFini), findsOneWidget);

      for (var y = 120.0; y < 560; y += 50) {
        await finger.moveTo(Offset(y % 100 == 20 ? 760 : 30, y));
        await finger.moveTo(Offset(y % 100 == 20 ? 30 : 760, y));
      }
      await finger.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Ура, ты снова тут!'), findsOneWidget);
      expect(find.byType(SleepingFini), findsNothing);
      expect(done, 0);

      await tester.pump(const Duration(seconds: 3));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump();
      expect(done, 1);
    });

    testWidgets('can be skipped at once', (tester) async {
      var done = 0;
      await tester.pumpWidget(_host(SnowReturn(onDone: () => done++)));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.byKey(const ValueKey('snow-skip')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump();
      expect(done, 1);
    });

    testWidgets('covers the app only after a long break', (tester) async {
      final visits = await _visits();
      var now = _start;
      Widget app(Key key) => _host(
        SnowReturnHost(
          key: key,
          userId: 'kid',
          visits: visits,
          now: () => now,
          child: const Text('app'),
        ),
      );
      await tester.pumpWidget(app(const ValueKey(1)));
      expect(find.byType(SnowReturn), findsNothing);

      // Left open in the background for four days.
      now = now.add(const Duration(days: 4));
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      expect(find.byType(SnowReturn), findsOneWidget);
      expect(find.text('app'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    });
  });

  testWidgets('reduced motion keeps Fini still', (tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: [
              SizedBox(height: 200, child: WavingFini()),
              SizedBox(height: 200, child: SleepingFini()),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    expect(tester.hasRunningAnimations, isFalse);
  });
}
