import 'dart:async';
import 'dart:convert';
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:home_widget/home_widget.dart';
import 'package:safini/core/config/supabase_bootstrap.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/home_widgets/home_widget_sync.dart';
import 'package:safini/features/models/data/services/device_usage_service.dart';
import 'package:safini/features/parent/domain/repositories/i_parent_app_usage_repository.dart';
import 'package:safini/features/parent/domain/repositories/i_parent_task_repository.dart';
import 'package:safini/features/prizes/prize.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:workmanager/workmanager.dart';

/// Keeps the parent's home-screen widget current while Safini is closed:
/// every 15 minutes (Android's shortest period) it fetches the child's
/// screen time and what waits for review, the same numbers Today shows.
///
/// The session's refresh token rotates, so two Supabase clients must never
/// refresh it at once. While the app's own isolate is alive the task only
/// asks it to refresh (over [_mainPort]); the task signs in from the stored
/// session itself only when the app is not running.
class ParentWidgetRefresh {
  ParentWidgetRefresh._();

  static const _task = 'parentWidgetRefresh';
  static const _mainPort = 'safini.home_widget.main';
  static bool _scheduled = false;
  static ReceivePort? _port;

  /// Starts the periodic refresh, once per app run. Called from Today.
  static Future<void> schedule() async {
    if (!HomeWidgetSync.isOn || _scheduled) return;
    _scheduled = true;
    try {
      await Workmanager().initialize(widgetRefreshDispatcher);
      await Workmanager().registerPeriodicTask(
        _task,
        _task,
        frequency: const Duration(minutes: 15),
        constraints: Constraints(networkType: NetworkType.connected),
        existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
      );
    } catch (error) {
      debugPrint('Widget refresh not scheduled (${error.runtimeType}).');
    }
  }

  /// Lets a background task hand its refresh to the running app.
  static void listenInApp() {
    if (!HomeWidgetSync.isOn || _port != null) return;
    final port = ReceivePort();
    IsolateNameServer.removePortNameMapping(_mainPort);
    if (!IsolateNameServer.registerPortWithName(port.sendPort, _mainPort)) {
      port.close();
      return;
    }
    _port = port;
    port.listen((_) => unawaited(refresh()));
  }

  /// Fetches the shown child's day and writes the widget. Never throws.
  static Future<bool> refresh() async {
    try {
      final raw = await HomeWidget.getWidgetData<String>('parent_day');
      final childId = childIdOf(raw);
      if (childId == null) return true;
      if (Supabase.instance.client.auth.currentSession == null) return true;

      final usage = await getIt<IParentAppUsageRepository>().fetchAppUsage(
        childId,
      );
      final tasks = await getIt<IParentTaskRepository>().fetchTasks(childId);
      final device = await getIt<DeviceUsageService>().fetch(childId);
      List<PrizeRequest> asks = const [];
      try {
        asks = await getIt<PrizeApi>().familyRequests();
      } catch (_) {}

      final screen = usage.fold((_) => null, (snapshot) => snapshot.screenTime);
      final pendingTasks = tasks.fold(
        (_) => null,
        (response) => response.tasks
            .where(
              (t) => t.isPendingApproval && (t.childId ?? childId) == childId,
            )
            .length,
      );
      if (screen == null && pendingTasks == null) return false;

      final day = jsonDecode(raw!) as Map<String, dynamic>;
      final pending =
          (pendingTasks ?? (day['pending'] as num?)?.toInt() ?? 0) +
          asks.where((a) => a.isPending && a.childId == childId).length;
      await HomeWidgetSync.saveParentDay(
        childId: childId,
        name: (day['name'] ?? '').toString(),
        pending: pending,
        usedMinutes: screen == null
            ? (day['used_minutes'] as num?)?.toInt() ?? 0
            : HomeWidgetSync.widgetMinutes(
                limitMinutes: screen.limitMinutes,
                budgetUsed: screen.usedMinutes,
                deviceTotal: device.fold(
                  (_) => null,
                  (usage) => usage.totalMinutes,
                ),
              ),
        limitMinutes: screen != null
            ? screen.limitMinutes
            : (day['limit_minutes'] as num?)?.toInt(),
        streak: (day['streak'] as num?)?.toInt() ?? 0,
        todayDone: day['today_done'] == true,
        redraw: true,
      );
      return true;
    } catch (error) {
      debugPrint('Widget refresh failed (${error.runtimeType}).');
      return false;
    }
  }

  @visibleForTesting
  static String? childIdOf(String? raw) {
    if (raw == null) return null;
    try {
      final id = (jsonDecode(raw) as Map)['child_id'];
      return id is String && id.isNotEmpty ? id : null;
    } catch (_) {
      return null;
    }
  }

  /// In the task's own isolate: the app is closed, so sign in from the
  /// stored session and fetch.
  static Future<bool> _refreshWithoutApp() async {
    await dotenv.load(fileName: 'assets/env/app.env', isOptional: true);
    await configureDependencies();
    await initializeSupabaseIfConfigured();
    return refresh();
  }
}

@pragma('vm:entry-point')
void widgetRefreshDispatcher() {
  Workmanager().executeTask((task, _) async {
    final app = IsolateNameServer.lookupPortByName(
      ParentWidgetRefresh._mainPort,
    );
    if (app != null) {
      app.send(null);
      return true;
    }
    return ParentWidgetRefresh._refreshWithoutApp();
  });
}
