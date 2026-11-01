import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/parent/presentation/widgets/apps/enforcement_status_card.dart';

/// The parent's only view of whether protection is actually running. Saying
/// "App limits are running" when the child's phone stopped reporting is the
/// worst thing this widget can do, so every state is pinned to its own copy.
class _StatusAdapter implements HttpClientAdapter {
  _StatusAdapter(this.status);

  String? status;
  int code = 200;
  int calls = 0;
  Map<String, dynamic>? ios;
  Map<String, dynamic>? spaces;
  DateTime? installedAppsUpdatedAt;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    calls++;
    if (code != 200) {
      return ResponseBody.fromString(
        '{"detail":"nope"}',
        code,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    final body = options.path.contains('screen-time-status') && ios != null
        ? ios!
        : options.path.contains('installed-apps')
        ? {
            'apps': <dynamic>[],
            'updated_at': installedAppsUpdatedAt?.toIso8601String(),
          }
        : {'status': status, 'spaces': ?spaces};
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Future<void> pumpCard(
  WidgetTester tester,
  String childId, {
  Locale locale = const Locale('en'),
  int? linkableRules,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      locale: locale,
      home: Scaffold(
        body: EnforcementStatusCard(
          childId: childId,
          childName: 'Mark',
          linkableRules: linkableRules,
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  late _StatusAdapter adapter;

  setUp(() {
    adapter = _StatusAdapter('active');
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
      ..httpClientAdapter = adapter;
    if (getIt.isRegistered<Dio>()) getIt.unregister<Dio>();
    getIt.registerSingleton<Dio>(dio);
  });

  tearDown(() => GetIt.I.reset());

  testWidgets('each problem state gets its own sentence', (tester) async {
    for (final entry in {
      'attention_required': 'App limits need attention',
      'offline': 'offline or has stopped reporting',
      'not_configured': 'Set up app limits',
      'signed_out': 'signed out of Safini',
    }.entries) {
      adapter.status = entry.key;
      await pumpCard(tester, 'child-${entry.key}');
      expect(
        find.textContaining(entry.value),
        findsOneWidget,
        reason: 'status ${entry.key} must not be reported as anything else',
      );
    }
  });

  testWidgets('a healthy device stays quiet', (tester) async {
    adapter.status = 'active';
    await pumpCard(tester, 'child-1');
    expect(find.byType(ListTile), findsNothing);
    expect(find.textContaining('App limits are running'), findsNothing);
    expect(find.byIcon(Icons.verified_user_outlined), findsNothing);
  });

  testWidgets('problem states use the warning icon', (tester) async {
    adapter.status = 'offline';
    await pumpCard(tester, 'child-2');
    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
    expect(find.byIcon(Icons.verified_user_outlined), findsNothing);
  });

  testWidgets('the warning icon is yellow, the sentence is not', (
    tester,
  ) async {
    adapter.status = 'not_configured';
    await pumpCard(tester, 'child-1');
    final icon = tester.widget<Icon>(find.byIcon(Icons.warning_amber_rounded));
    expect(icon.color, AppColors.warning);
    final text = tester.widget<Text>(find.textContaining('Set up app limits'));
    expect(text.style?.color, isNot(AppColors.warning));
  });

  testWidgets('a failed check says so instead of claiming everything is fine', (
    tester,
  ) async {
    adapter.code = 500;
    await pumpCard(tester, 'child-1');
    expect(find.textContaining('Could not check protection'), findsOneWidget);
  });

  testWidgets('nothing is shown until the first answer arrives', (
    tester,
  ) async {
    final completer = Completer<void>();
    final slow = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
      ..httpClientAdapter = _BlockingAdapter(completer.future);
    if (getIt.isRegistered<Dio>()) getIt.unregister<Dio>();
    getIt.registerSingleton<Dio>(slow);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        supportedLocales: S.delegate.supportedLocales,
        locale: const Locale('en'),
        home: const Scaffold(body: EnforcementStatusCard(childId: 'child-1')),
      ),
    );
    await tester.pump();
    expect(find.byType(ListTile), findsNothing);
    completer.complete();
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.byType(ListTile), findsOneWidget);
    expect(find.textContaining('Set up app limits'), findsOneWidget);
  });

  testWidgets('switching child re-reads that child, not the previous one', (
    tester,
  ) async {
    adapter.status = 'active';
    await pumpCard(tester, 'child-1');
    final before = adapter.calls;
    await pumpCard(tester, 'child-2');
    expect(adapter.calls, greaterThan(before));
  });

  testWidgets('a working iPhone shows no banner, like Android', (
    tester,
  ) async {
    adapter.ios = {
      'platform': 'ios',
      'authorization': 'approved',
      'monitoring_active': true,
      'updated_at': DateTime.now()
          .toUtc()
          .subtract(const Duration(days: 2))
          .toIso8601String(),
    };
    await pumpCard(tester, 'child-ios-ok');
    expect(find.byType(ListTile), findsNothing);
    expect(find.text('iOS Screen Time · last reported status'), findsNothing);
  });

  testWidgets('iOS status stays compact and below the notch', (tester) async {
    adapter.ios = {
      'platform': 'ios',
      'authorization': 'approved',
      'monitoring_active': false,
      'updated_at': DateTime.now()
          .toUtc()
          .subtract(const Duration(minutes: 10))
          .toIso8601String(),
    };

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        supportedLocales: S.delegate.supportedLocales,
        locale: const Locale('en'),
        builder: (context, child) {
          final mq = MediaQuery.of(context);
          return MediaQuery(
            data: mq.copyWith(
              padding: mq.padding.copyWith(top: 47),
              viewPadding: mq.viewPadding.copyWith(top: 47),
            ),
            child: child!,
          );
        },
        home: const Scaffold(body: EnforcementStatusCard(childId: 'child-ios')),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('iOS Screen Time · last reported status'), findsOneWidget);
    expect(find.textContaining('Setup needs attention'), findsOneWidget);
    expect(
      find.textContaining('View actual usage in Screen Time'),
      findsNothing,
    );
    expect(
      find.textContaining(
        'Open Safini on this device to receive new parent rules',
      ),
      findsNothing,
    );
    expect(
      tester.getTopLeft(find.byType(ListTile)).dy,
      greaterThanOrEqualTo(47),
    );
  });

  testWidgets('failed refresh labels the last known iOS report as unverified', (
    tester,
  ) async {
    adapter.ios = {
      'platform': 'ios',
      'authorization': 'approved',
      'monitoring_active': true,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };
    await pumpCard(tester, 'child-ios');
    expect(find.byType(ListTile), findsNothing);
    adapter.code = 500;
    await tester.pump(const Duration(minutes: 1));
    await tester.pumpAndSettle();
    expect(find.textContaining('Could not check protection'), findsOneWidget);
    expect(find.text('iOS Screen Time · last reported status'), findsOneWidget);
  });

  testWidgets('iOS without Screen Time says limits are off and what to do', (
    tester,
  ) async {
    // SAF-191: a kid who never granted Screen Time got a bare "Setup needs
    // attention" label with no hint that nothing is limited.
    for (final state in ['denied', 'notDetermined']) {
      adapter.ios = {
        'platform': 'ios',
        'authorization': state,
        'monitoring_active': false,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      };
      await pumpCard(tester, 'child-ios-$state');
      expect(
        find.textContaining("app limits aren't working"),
        findsOneWidget,
        reason: state,
      );
      expect(find.textContaining('allow Screen Time'), findsOneWidget);
      expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
    }
  });

  testWidgets('iOS that is set up but not monitoring needs attention', (
    tester,
  ) async {
    adapter.ios = {
      'platform': 'ios',
      'authorization': 'approved',
      'monitoring_active': false,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };
    await pumpCard(tester, 'child-ios-off');
    expect(find.textContaining('Setup needs attention'), findsOneWidget);
    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
    expect(
      find.textContaining('View actual usage in Screen Time'),
      findsNothing,
    );
  });

  testWidgets('iPhone limits the kid has not linked yet are counted', (
    tester,
  ) async {
    adapter.ios = {
      'platform': 'ios',
      'authorization': 'approved',
      'selected_applications': 1,
      'monitoring_active': true,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };
    await pumpCard(tester, 'child-ios-waiting', linkableRules: 3);
    expect(find.byKey(const ValueKey('ios-limits-waiting')), findsOneWidget);
    expect(
      find.text("Limits aren't on yet on Mark's iPhone"),
      findsOneWidget,
    );
    expect(find.textContaining('Waiting: 2 of 3.'), findsOneWidget);
  });

  testWidgets('an allowed iPhone with no limits needs nothing', (
    tester,
  ) async {
    adapter.ios = {
      'platform': 'ios',
      'authorization': 'approved',
      'selected_applications': 0,
      'monitoring_active': false,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };
    await pumpCard(tester, 'child-ios-no-rules', linkableRules: 0);
    expect(find.byType(Icon), findsNothing);
    expect(find.textContaining('Setup needs attention'), findsNothing);
  });

  testWidgets('a newer Android report suppresses historical iOS status', (
    tester,
  ) async {
    adapter.status = 'offline';
    adapter.ios = {
      'platform': 'ios',
      'authorization': 'denied',
      'monitoring_active': false,
      'updated_at': DateTime.utc(2026, 9, 16, 17),
    };
    adapter.installedAppsUpdatedAt = DateTime.utc(2026, 9, 20, 17);

    await pumpCard(tester, 'child-now-android');

    expect(find.text('iOS Screen Time · last reported status'), findsNothing);
    expect(
      find.textContaining('offline or has stopped reporting'),
      findsOneWidget,
    );
  });

  testWidgets('a separate space warns that its apps are not limited', (
    tester,
  ) async {
    adapter.spaces = {
      'count': 1,
      'open': 1,
      'kinds': ['secure_folder'],
      'used_minutes': 80,
    };
    await pumpCard(tester, 'child-space');
    expect(
      find.text("Apps in a separate space aren't limited"),
      findsOneWidget,
    );
    expect(find.textContaining("Safini can't see or limit"), findsOneWidget);
    expect(
      find.textContaining('About 1 h 20 m spent there today'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
  });

  testWidgets('no time line until time in the space was measured', (
    tester,
  ) async {
    adapter.spaces = {
      'count': 2,
      'open': 0,
      'kinds': ['work', 'clone'],
      'used_minutes': 0,
    };
    await pumpCard(tester, 'child-space-locked');
    expect(
      find.text("Apps in a separate space aren't limited"),
      findsOneWidget,
    );
    expect(find.textContaining('spent there today'), findsNothing);
  });

  testWidgets('no separate space stays quiet', (tester) async {
    adapter.spaces = {
      'count': 0,
      'open': 0,
      'kinds': <String>[],
      'used_minutes': 12,
    };
    await pumpCard(tester, 'child-no-space');
    expect(find.byType(ListTile), findsNothing);
  });

  testWidgets('a separate space shows under a problem state', (tester) async {
    adapter.status = 'offline';
    adapter.spaces = {'count': 1, 'used_minutes': 5};
    await pumpCard(tester, 'child-offline-space');
    expect(find.byType(ListTile), findsNWidgets(2));
    final offline = find.textContaining('offline or has stopped reporting');
    final space = find.text("Apps in a separate space aren't limited");
    expect(
      tester.getTopLeft(space).dy,
      greaterThan(tester.getTopLeft(offline).dy),
    );
  });

  testWidgets('the separate-space warning in Russian', (tester) async {
    adapter.spaces = {'count': 1, 'used_minutes': 45};
    await pumpCard(tester, 'child-space-ru', locale: const Locale('ru'));
    expect(
      find.text('Приложения в отдельном пространстве не ограничены'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Сегодня там провели около 45 м'),
      findsOneWidget,
    );
  });
}

class _BlockingAdapter implements HttpClientAdapter {
  _BlockingAdapter(this.gate);
  final Future<void> gate;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await gate;
    return ResponseBody.fromString(
      jsonEncode({'status': 'not_configured'}),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
