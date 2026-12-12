import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

/// Feeds the Android home-screen widgets (android/.../HomeWidgets.kt).
///
/// The child's day comes from the child phone's own sync every minute; the
/// app adds the child's name. The parent's widget is fed from Today whenever
/// it builds, and a "task to check" push bumps its count while the app is
/// closed. Everything is a no-op off Android and never throws: a widget that
/// misses an update is not worth an error.
class HomeWidgetSync {
  HomeWidgetSync._();

  static const childWidget = 'com.safini.app.ChildWidgetProvider';
  static const parentWidget = 'com.safini.app.ParentWidgetProvider';

  /// Tests and other platforms skip the plugin entirely.
  @visibleForTesting
  static bool enabled =
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Whether this platform has the widgets at all.
  static bool get isOn => enabled;

  static String? _lastParent;
  static String? _lastName;
  static String? _lastLanguage;

  /// The language the widgets read, which is the app's, not the phone's.
  static Future<void> saveLanguage(String languageCode) async {
    if (!enabled || languageCode == _lastLanguage) return;
    _lastLanguage = languageCode;
    await _quietly(() async {
      await HomeWidget.saveWidgetData<String>('language', languageCode);
      await _update(childWidget);
      await _update(parentWidget);
    });
  }

  /// The child's name, for "Good morning, Ali!". The rest of the child's day
  /// is written natively after each sync.
  static Future<void> saveChildName(String name) async {
    if (!enabled || name == _lastName) return;
    _lastName = name;
    await _quietly(() async {
      await HomeWidget.saveWidgetData<String>('child_name', name);
      await _update(childWidget);
    });
  }

  static final Map<String, int> _progress = {};

  /// The child's own view of the day: today's tasks approved out of all, the
  /// streak and coins. The widget uses it until the server's sync carries
  /// the day itself (`today`), and before the first sync.
  static Future<void> saveChildProgress({
    int? tasksDone,
    int? tasksTotal,
    int? streak,
    int? coins,
  }) async {
    if (!enabled) return;
    final next = {
      ..._progress,
      'tasks_done': ?tasksDone,
      'tasks_total': ?tasksTotal,
      'streak': ?streak,
      'coins': ?coins,
    };
    if (mapEquals(next, _progress)) return;
    _progress
      ..clear()
      ..addAll(next);
    await _quietly(() async {
      await HomeWidget.saveWidgetData<String>(
        'child_progress',
        jsonEncode(next),
      );
      await _update(childWidget);
    });
  }

  /// What the parent's widget shows for the child on Today. [redraw] paints
  /// it even when the numbers did not change, so night and the date follow
  /// the clock.
  static Future<void> saveParentDay({
    required String childId,
    required String name,
    required int pending,
    required int usedMinutes,
    required int? limitMinutes,
    required int streak,
    bool todayDone = false,
    bool redraw = false,
  }) async {
    if (!enabled) return;
    final json = parentDayJson(
      childId: childId,
      name: name,
      pending: pending,
      usedMinutes: usedMinutes,
      limitMinutes: limitMinutes,
      streak: streak,
      todayDone: todayDone,
    );
    if (json == _lastParent && !redraw) return;
    _lastParent = json;
    await _quietly(() async {
      await HomeWidget.saveWidgetData<String>('parent_day', json);
      await _update(parentWidget);
    });
  }

  /// Minutes the parent's widget shows. With a daily cap, what counts
  /// against it; without one, everything the child used today ("Where the
  /// time went"), since the cap's count leaves out apps without a rule.
  static int widgetMinutes({
    required int? limitMinutes,
    required int budgetUsed,
    required int? deviceTotal,
  }) => limitMinutes == null ? (deviceTotal ?? budgetUsed) : budgetUsed;

  @visibleForTesting
  static String parentDayJson({
    required String childId,
    required String name,
    required int pending,
    required int usedMinutes,
    required int? limitMinutes,
    required int streak,
    bool todayDone = false,
  }) => jsonEncode({
    'child_id': childId,
    'name': name,
    'pending': pending,
    'used_minutes': usedMinutes,
    'limit_minutes': limitMinutes,
    'streak': streak,
    'today_done': todayDone,
  });

  /// A child sent a task while the app was closed: one more to check, if it
  /// is the child the widget shows. Today corrects the count when it opens.
  static Future<void> bumpParentPending(String? childId) async {
    if (!enabled || childId == null || childId.isEmpty) return;
    await _quietly(() async {
      final raw = await HomeWidget.getWidgetData<String>('parent_day');
      final bumped = bumpedParentDay(raw, childId);
      if (bumped == null) return;
      await HomeWidget.saveWidgetData<String>('parent_day', bumped);
      await _update(parentWidget);
    });
  }

  @visibleForTesting
  static String? bumpedParentDay(String? raw, String childId) {
    if (raw == null) return null;
    try {
      final day = Map<String, dynamic>.from(jsonDecode(raw) as Map);
      if (day['child_id'] != childId) return null;
      day['pending'] = ((day['pending'] as num?)?.toInt() ?? 0) + 1;
      return jsonEncode(day);
    } catch (_) {
      return null;
    }
  }

  /// Whether this launcher can add a widget for the person with one tap.
  static Future<bool> canPin() async {
    if (!enabled) return false;
    try {
      return await HomeWidget.isRequestPinWidgetSupported() ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Opens the system "Add widget?" sheet.
  static Future<void> pin({required bool parent}) => _quietly(
    () => HomeWidget.requestPinWidget(
      qualifiedAndroidName: parent ? parentWidget : childWidget,
    ),
  );

  static Future<void> _update(String provider) =>
      HomeWidget.updateWidget(qualifiedAndroidName: provider);

  static Future<void> _quietly(Future<void> Function() run) async {
    try {
      await run();
    } catch (error) {
      debugPrint('Home widget update skipped (${error.runtimeType}).');
    }
  }
}
