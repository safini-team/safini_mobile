import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/pause/child_pause.dart';
import 'package:safini/features/pause/pause_today.dart';

const _off = ChildPause(available: true);

ChildPause _on({Duration left = const Duration(minutes: 30)}) => ChildPause(
  available: true,
  endsAt: DateTime.now().add(left),
  until: '19:30',
);

class _Api implements ChildPauseApi {
  _Api(this.current);

  ChildPause current;
  bool fails = false;
  final List<String> calls = [];

  Future<ChildPause> _answer(String call, ChildPause next) async {
    calls.add(call);
    if (fails) throw DioException(requestOptions: RequestOptions());
    return current = next;
  }

  @override
  Future<ChildPause> state(String childId) =>
      _answer('state $childId', current);

  @override
  Future<ChildPause> start(String childId, int minutes) =>
      _answer('start $childId $minutes', _on());

  @override
  Future<ChildPause> stop(String childId) => _answer('stop $childId', _off);
}

Future<void> _show(WidgetTester tester, _Api api) async {
  final cubit = ChildPauseCubit(api);
  addTearDown(cubit.close);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      locale: const Locale('ru'),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: Scaffold(
        body: PauseTodayHost(
          childId: 'kid',
          childName: 'Umar',
          cubit: cubit,
          builder: (context, pausedUntil, button) => Column(
            children: [
              if (pausedUntil != null) Text(S.of(context).pauseUntil(pausedUntil)),
              ?button,
            ],
          ),
        ),
      ),
    ),
  );
  await _settle(tester);
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

final _start = find.byKey(const ValueKey('pause-start'));
final _stop = find.byKey(const ValueKey('pause-stop'));

void main() {
  testWidgets('a pause starts in two taps and ends in one', (tester) async {
    final api = _Api(_off);
    await _show(tester, api);

    await tester.tap(_start);
    await _settle(tester);
    await tester.tap(find.byKey(const ValueKey('pause-30')));
    await _settle(tester);

    expect(api.calls.last, 'start kid 30');
    expect(find.text('Пауза до 19:30'), findsOneWidget);
    expect(_start, findsNothing);

    await tester.tap(_stop);
    await _settle(tester);
    expect(api.calls.last, 'stop kid');
    expect(_start, findsOneWidget);
  });

  testWidgets('closing the sheet pauses nothing', (tester) async {
    final api = _Api(_off);
    await _show(tester, api);

    await tester.tap(_start);
    await _settle(tester);
    await tester.tapAt(const Offset(20, 20));
    await _settle(tester);

    expect(api.calls, ['state kid']);
    expect(_start, findsOneWidget);
  });

  testWidgets('no button without a phone to pause', (tester) async {
    await _show(tester, _Api(const ChildPause(available: false)));
    expect(_start, findsNothing);
  });

  testWidgets('no button when the server does not answer', (tester) async {
    await _show(tester, _Api(_off)..fails = true);
    expect(_start, findsNothing);
  });

  testWidgets('a failed pause says so and keeps the button', (tester) async {
    final api = _Api(_off);
    await _show(tester, api);
    api.fails = true;

    await tester.tap(_start);
    await _settle(tester);
    await tester.tap(find.byKey(const ValueKey('pause-60')));
    await _settle(tester);

    expect(find.textContaining('Не удалось сохранить'), findsOneWidget);
    expect(_start, findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  test('the card goes back to the button when the pause runs out', () async {
    final cubit = ChildPauseCubit(
      _Api(_on(left: const Duration(milliseconds: 60))),
    );
    await cubit.load('kid');
    expect(cubit.state.pause!.endsAt, isNotNull);
    await Future<void>.delayed(const Duration(milliseconds: 150));
    expect(cubit.state.pause!.endsAt, isNull);
    expect(cubit.state.pause!.available, isTrue);
    await cubit.close();
  });

  test('reads the answer of the server', () {
    final pause = ChildPause.fromJson(const {
      'available': true,
      'paused_until': '2027-01-01T14:30:00Z',
      'until': '19:30',
    });
    expect(pause.isOn(DateTime.utc(2027, 1, 1, 14, 29)), isTrue);
    expect(pause.isOn(DateTime.utc(2027, 1, 1, 14, 30)), isFalse);
    expect(pause.until, '19:30');
    expect(ChildPause.fromJson(null).available, isFalse);
  });
}
