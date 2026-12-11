import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/closed_mode/closed_mode.dart';
import 'package:safini/features/closed_mode/closed_mode_cubit.dart';
import 'package:safini/features/closed_mode/closed_mode_limits_card.dart';
import 'package:safini/features/closed_mode/closed_mode_setup_screen.dart';
import 'package:safini/features/closed_mode/closed_mode_today.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _child = 'child-1';

Map<String, dynamic> _stateJson({
  String mode = 'open',
  bool available = true,
  bool paired = true,
  bool canEnforce = true,
  List<Map<String, dynamic>> requests = const [],
}) => {
  'mode': mode,
  'since': mode == 'closed' ? '2026-12-12' : null,
  'available': available,
  'device': {
    'paired': paired,
    'platform': 'android',
    'can_enforce': canEnforce,
  },
  'fallback': {
    'enabled': true,
    'coin_cost': 50,
    'minutes': 15,
    'after_minutes': 10,
  },
  'essentials': const ['org.telegram.messenger'],
  'decisions': const [],
  'requests': requests,
};

/// Records every write; reads answer from [stateJson] and [weekApps].
class _FakeApi extends ClosedModeApi {
  _FakeApi(this.stateJson, {this.weekApps = const [], this.failState = false})
    : super(Dio());

  Map<String, dynamic> stateJson;
  final List<Map<String, dynamic>> weekApps;
  final bool failState;
  final List<String> calls = [];

  @override
  Future<ClosedModeState> state(String childId) async {
    if (failState) {
      throw DioException(
        requestOptions: RequestOptions(path: '/'),
        response: Response(
          requestOptions: RequestOptions(path: '/'),
          statusCode: 404,
        ),
      );
    }
    return ClosedModeState.fromJson(stateJson);
  }

  @override
  Future<List<ClosedModeWeekApp>> week(String childId) async => weekApps
      .map(ClosedModeWeekApp.fromJson)
      .whereType<ClosedModeWeekApp>()
      .toList();

  @override
  Future<void> setMode(String childId, {required bool closed}) async {
    calls.add('mode:${closed ? 'closed' : 'open'}');
    stateJson = {...stateJson, 'mode': closed ? 'closed' : 'open'};
  }

  @override
  Future<void> setEssentials(String childId, List<String> packages) async {
    calls.add('essentials:${(packages.toList()..sort()).join(',')}');
  }

  @override
  Future<void> decide(
    String childId,
    String packageName,
    ClosedModeDecisionKind kind, {
    int? dailyMinutes,
  }) async {
    calls.add('decide:$packageName:${kind.name}:${dailyMinutes ?? ''}');
  }

  @override
  Future<void> setFallback(
    String childId, {
    required bool enabled,
    required int coinCost,
    required int minutes,
  }) async {
    calls.add('fallback:$enabled:$coinCost:$minutes');
  }

  @override
  Future<void> answer(
    String childId,
    String requestId,
    ClosedModeAnswer answer, {
    int? minutes,
  }) async {
    calls.add('answer:$requestId:${answer.name}:${minutes ?? ''}');
    stateJson = {...stateJson, 'requests': const []};
  }
}

Widget _host(Widget child) => MaterialApp(
  theme: AppTheme.light,
  locale: const Locale('en'),
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: Scaffold(body: child),
);

Future<ClosedModeCubit> _cubit(_FakeApi api) async {
  SharedPreferences.setMockInitialValues({});
  return ClosedModeCubit(
    api,
    preferences: await SharedPreferences.getInstance(),
  );
}

void main() {
  group('Today: families the mode is not for see nothing new', () {
    for (final entry in {
      'rollout flag off': _stateJson(available: false),
      'child phone not paired': _stateJson(paired: false),
      'child phone needs an update': _stateJson(canEnforce: false),
    }.entries) {
      testWidgets(entry.key, (tester) async {
        final api = _FakeApi(entry.value);
        await tester.pumpWidget(
          _host(
            ClosedModeTodayHost(
              childId: _child,
              childName: 'Ali',
              cubit: await _cubit(api),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('closed-mode-intro')), findsNothing);
        expect(find.byKey(const ValueKey('closed-mode-asks')), findsNothing);
        expect(api.calls, isEmpty);
      });
    }

    testWidgets('an older server without the routes', (tester) async {
      final api = _FakeApi(_stateJson(), failState: true);
      await tester.pumpWidget(
        _host(
          ClosedModeTodayHost(
            childId: _child,
            childName: 'Ali',
            cubit: await _cubit(api),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('closed-mode-intro')), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('"What\'s new" shows once and Not now changes nothing', (
    tester,
  ) async {
    final api = _FakeApi(_stateJson());
    final cubit = await _cubit(api);
    await tester.pumpWidget(
      _host(
        ClosedModeTodayHost(childId: _child, childName: 'Ali', cubit: cubit),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('closed-mode-intro')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('closed-mode-intro-later')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('closed-mode-intro')), findsNothing);
    expect(cubit.introSeen(_child), isTrue);
    // Saying no never switches anything on the child's phone.
    expect(api.calls, isEmpty);
  });

  testWidgets('an ask is answered with one tap and leaves the card', (
    tester,
  ) async {
    final api = _FakeApi(
      _stateJson(
        mode: 'closed',
        requests: const [
          {
            'id': 'r1',
            'package_name': 'com.roblox.client',
            'app_name': 'Roblox',
            'created_at': '2026-12-11T10:00:00Z',
          },
        ],
      ),
    );
    await tester.pumpWidget(
      _host(
        ClosedModeTodayHost(
          childId: _child,
          childName: 'Ali',
          cubit: await _cubit(api),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Ali asks for Roblox'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('closed-mode-answer-30-r1')));
    await tester.pumpAndSettle();
    expect(api.calls, ['answer:r1:minutes:30']);
    expect(find.byKey(const ValueKey('closed-mode-asks')), findsNothing);
  });

  group('Setup', () {
    final week = [
      {
        'package_name': 'org.telegram.messenger',
        'app_name': 'Telegram',
        'week_minutes': 300,
        'suggested_essential': true,
      },
      {
        'package_name': 'com.roblox.client',
        'app_name': 'Roblox',
        'week_minutes': 600,
      },
      {
        'package_name': 'com.zhiliaoapp.musically',
        'app_name': 'TikTok',
        'week_minutes': 420,
      },
    ];

    Future<void> open(WidgetTester tester, _FakeApi api) async {
      await tester.pumpWidget(
        _host(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => openClosedModeSetup(
                context,
                childId: _child,
                childName: 'Ali',
                api: api,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    testWidgets('choosing "all open" saves nothing', (tester) async {
      final api = _FakeApi(_stateJson(), weekApps: week);
      await open(tester, api);
      await tester.tap(find.byKey(const ValueKey('closed-mode-choice-open')));
      await tester.tap(find.byKey(const ValueKey('closed-mode-next')));
      await tester.pumpAndSettle();
      expect(find.byType(ClosedModeSetupScreen), findsNothing);
      expect(api.calls, isEmpty);
    });

    testWidgets('backing out half-way saves nothing', (tester) async {
      final api = _FakeApi(_stateJson(), weekApps: week);
      await open(tester, api);
      await tester.tap(find.byKey(const ValueKey('closed-mode-next')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('closed-mode-back')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('closed-mode-back')));
      await tester.pumpAndSettle();
      expect(find.byType(ClosedModeSetupScreen), findsNothing);
      expect(api.calls, isEmpty);
    });

    testWidgets('the apps are saved before the mode switches on', (
      tester,
    ) async {
      final api = _FakeApi(_stateJson(), weekApps: week);
      await open(tester, api);
      await tester.tap(find.byKey(const ValueKey('closed-mode-next')));
      await tester.pumpAndSettle();
      // Telegram is suggested as needed and starts on.
      expect(find.text('Telegram'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('closed-mode-next')));
      await tester.pumpAndSettle();

      // Roblox: a daily limit. TikTok: left alone, so the child asks.
      await tester.tap(
        find.descendant(
          of: find.byKey(const ValueKey('closed-mode-week-com.roblox.client')),
          matching: find.text('1 h a day'),
        ),
      );
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('closed-mode-next')));
      await tester.pumpAndSettle();

      expect(api.calls, [
        'essentials:org.telegram.messenger',
        'decide:com.roblox.client:limit:60',
        'mode:closed',
      ]);
      expect(find.text('Starting tomorrow'), findsOneWidget);
    });
  });

  group('Limits', () {
    testWidgets('hidden for a child the mode is not for', (tester) async {
      final api = _FakeApi(_stateJson(available: false));
      await tester.pumpWidget(
        _host(
          ClosedModeLimitsCard(
            childId: _child,
            childName: 'Ali',
            cubit: await _cubit(api),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('closed-mode-limits')), findsNothing);
    });

    testWidgets('turning off asks first', (tester) async {
      final api = _FakeApi(_stateJson(mode: 'closed'));
      await tester.pumpWidget(
        _host(
          ClosedModeLimitsCard(
            childId: _child,
            childName: 'Ali',
            cubit: await _cubit(api),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('closed-mode-switch')));
      await tester.pumpAndSettle();
      expect(api.calls, isEmpty);
      await tester.tap(
        find.byKey(const ValueKey('closed-mode-turn-off-confirm')),
      );
      await tester.pumpAndSettle();
      expect(api.calls, ['mode:open']);
    });
  });
}
