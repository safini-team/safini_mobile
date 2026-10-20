import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:safini/core/app_icons/ios_app_metadata_cache.dart';
import 'package:safini/core/network/dio_error_mapper.dart';
import 'package:safini/core/utils/constants/api_const.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';
import 'package:safini/features/models/domain/models/screen_time_status.dart';
import 'package:safini/features/parent/domain/models/child_app_usage_model.dart';
import 'package:safini/features/parent/domain/models/screen_time_model.dart';

/// Backend-facing service the **child** device uses for the blocking feature.
///
/// Two responsibilities, both against the Safini REST API via the shared authed
/// [Dio]:
///  1. **Pull the rules to enforce** — `GET /v1/children/{child_id}/app-usage`
///     returns each controlled app with `is_enabled`, `daily_limit_minutes`,
///     `used_minutes`, and the backend-computed `remaining_minutes_today`. The
///     child feeds these into `AppBlockService` to program the native engine.
///  2. **Report measured usage** — `POST /v1/children/{child_id}/app-usage`
///     (one app per call: `app_slug` + `used_minutes`) so the backend keeps
///     `remaining_minutes_today` accurate across devices.
class ChildAppRulesService {
  final Dio _dio;

  final IosAppMetadataCache _iosMetadata;

  ChildAppRulesService(this._dio, {IosAppMetadataCache? iosMetadata})
    : _iosMetadata = iosMetadata ?? IosAppMetadataCache.shared;

  Future<Map<String, dynamic>> pairDevice(String childId) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/v1/children/$childId/enforcement/session',
    );
    return response.data!;
  }

  /// Loads the controlled-app rules + today's usage the device must enforce.
  Future<Either<Failure, List<ChildAppUsageModel>>> fetchAppRules(
    String childId,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConst.childAppUsage(childId),
      );
      final apps = response.data?['apps'];
      if (apps is! List) return const Right([]);
      final rules = apps
          .whereType<Map>()
          .map(
            (e) => ChildAppUsageModel.fromJson(
              e.map((k, v) => MapEntry(k.toString(), v)),
            ),
          )
          .toList();
      return Right(rules);
    } on DioException catch (e) {
      return Left(mapDioError(e, 'Unable to load app rules.'));
    } catch (e) {
      debugPrint('[ChildAppRulesService] fetchAppRules error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  /// The same rows as [fetchAppRules] with the daily budget they sit under,
  /// for "My limits" on the kid's Today.
  Future<Either<Failure, ChildAppUsageSnapshot>> fetchUsageSnapshot(
    String childId,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConst.childAppUsage(childId),
      );
      final data = response.data ?? const <String, dynamic>{};
      final rawScreenTime = data['screen_time'];
      final rawApps = data['apps'];
      var apps = rawApps is List
          ? rawApps
                .whereType<Map>()
                .map(
                  (e) => ChildAppUsageModel.fromJson(
                    e.map((k, v) => MapEntry(k.toString(), v)),
                  ),
                )
                .toList()
          : <ChildAppUsageModel>[];
      // Enrich only the child's visible iPhone rows. The enforcement pull in
      // fetchAppRules stays independent of this optional public catalog lookup.
      final privateIosUsage =
          rawScreenTime is Map && rawScreenTime['usage_available'] == false;
      if (privateIosUsage ||
          apps.any((app) => app.appSlug.startsWith('ios:'))) {
        final decorated = await _iosMetadata.enrich(
          IosAppInventory(
            apps: [
              for (final app in apps)
                if (_iosMetadata.bundleForRule(app.appSlug)
                    case final String bundle)
                  InstalledApp(
                    packageName: bundle,
                    appName: bundle,
                    appSlug: app.appSlug,
                  ),
            ],
          ),
        );
        final bySlug = {for (final app in decorated.apps) app.appSlug: app};
        apps = apps.map((app) {
          final known = bySlug[app.appSlug];
          return app.copyWith(
            displayName: known != null && known.appName != known.packageName
                ? known.appName
                : null,
            iconUrl: app.iconUrl ?? known?.iconUrl,
          );
        }).toList();
      }
      return Right(
        ChildAppUsageSnapshot(
          screenTime: rawScreenTime is Map
              ? ScreenTimeModel.fromJson(
                  rawScreenTime.map((k, v) => MapEntry(k.toString(), v)),
                )
              : ScreenTimeModel.none,
          apps: apps,
        ),
      );
    } on DioException catch (e) {
      return Left(mapDioError(e, 'Unable to load app limits.'));
    } catch (e) {
      debugPrint('[ChildAppRulesService] fetchUsageSnapshot error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  /// Reports total [usedMinutes] for a single controlled app ([appSlug]) on
  /// [usageDate] (defaults to today server-side when omitted).
  Future<Either<Failure, Unit>> reportUsage(
    String childId, {
    required String appSlug,
    required int usedMinutes,
    String source = 'client',
    DateTime? usageDate,
  }) async {
    try {
      await _dio.post<dynamic>(
        ApiConst.childAppUsage(childId),
        data: {
          'app_slug': appSlug,
          'used_minutes': usedMinutes,
          'source': source,
          if (usageDate != null)
            'usage_date': usageDate.toIso8601String().split('T').first,
        },
      );
      return const Right(unit);
    } on DioException catch (e) {
      return Left(mapDioError(e, 'Unable to report app usage.'));
    } catch (e) {
      debugPrint('[ChildAppRulesService] reportUsage error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  /// The backend caps a snapshot at 1000 apps (`InstalledAppsReplaceRequest`).
  static const int _maxInstalledApps = 1000;

  /// Icon bytes per upload. The server takes 4 MiB; a smaller batch keeps
  /// each request quick on a phone's connection.
  static const int _iconBatchBytes = 1024 * 1024;

  /// Uploads the full snapshot of apps installed on the child's device so the
  /// parent can see them. Replaces the previous snapshot (PUT).
  ///
  /// Icons go up lazily. The first PUT names every icon by hash only; the
  /// server answers with the hashes it has no bytes for, and the snapshot goes
  /// again with those icons attached, a batch at a time, until nothing is
  /// missing. Once the server has them, a sync is back to one small request.
  Future<Either<Failure, Unit>> reportInstalledApps(
    String childId,
    List<InstalledApp> apps,
  ) async {
    try {
      final payload = apps.length > _maxInstalledApps
          ? apps.sublist(0, _maxInstalledApps)
          : apps;
      final icons = <String, int>{
        for (final app in payload)
          if (app.iconSha256 != null && app.iconPng != null)
            app.iconSha256!: app.iconPng!.length,
      };
      final sent = <String>{};
      var attach = <String>{};
      while (true) {
        final inBody = <String>{};
        final response = await _dio.put<Map<String, dynamic>>(
          ApiConst.childInstalledApps(childId),
          data: {
            'apps': [
              for (final app in payload)
                app.toJson(
                  // Apps can share an icon; its bytes only need to go once.
                  withIcon:
                      attach.contains(app.iconSha256) &&
                      inBody.add(app.iconSha256!),
                ),
            ],
          },
        );
        sent.addAll(attach);
        final missing = response.data?['missing_icon_sha256'];
        // Only icons this phone has and has not already sent: a hash the
        // server keeps asking for must not turn into an endless loop.
        final pending = [
          if (missing is List)
            for (final hash in missing.whereType<String>())
              if (icons.containsKey(hash) && !sent.contains(hash)) hash,
        ];
        if (pending.isEmpty) break;
        attach = _iconBatch(pending, icons);
      }
      return const Right(unit);
    } on DioException catch (e) {
      return Left(mapDioError(e, 'Unable to sync installed apps.'));
    } catch (e) {
      debugPrint('[ChildAppRulesService] reportInstalledApps error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  /// The next icons to attach: as many as fit in [_iconBatchBytes], and
  /// always at least one, so a large icon still gets through.
  static Set<String> _iconBatch(List<String> pending, Map<String, int> sizes) {
    final batch = <String>{};
    var bytes = 0;
    for (final hash in pending) {
      final size = sizes[hash]!;
      if (batch.isNotEmpty && bytes + size > _iconBatchBytes) break;
      batch.add(hash);
      bytes += size;
    }
    return batch;
  }

  /// Reads back the snapshot the child device previously uploaded (the child may
  /// read its own row). Used by the dev screen to verify the round-trip.
  Future<Either<Failure, InstalledAppsSnapshot>> fetchInstalledApps(
    String childId,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConst.childInstalledApps(childId),
      );
      final data = response.data;
      if (data == null) {
        return const Right(InstalledAppsSnapshot(apps: []));
      }
      return Right(InstalledAppsSnapshot.fromJson(data));
    } on DioException catch (e) {
      return Left(mapDioError(e, 'Unable to load installed apps.'));
    } catch (e) {
      debugPrint('[ChildAppRulesService] fetchInstalledApps error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  /// Pushes the iOS Screen Time status (auth + token counts + shield flag) so
  /// the parent can see it. The iOS analogue of [reportInstalledApps]. The
  /// endpoint is not deployed yet (SAF-154) — a 404 here is expected until it
  /// ships.
  Future<Either<Failure, Unit>> reportScreenTimeStatus(
    String childId,
    ScreenTimeStatus status,
  ) async {
    try {
      await _dio.put<dynamic>(
        ApiConst.childScreenTimeStatus(childId),
        data: status.toJson(),
      );
      return const Right(unit);
    } on DioException catch (e) {
      return Left(mapDioError(e, 'Unable to sync Screen Time status.'));
    } catch (e) {
      debugPrint('[ChildAppRulesService] reportScreenTimeStatus error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  /// Reads the Screen Time status back (child may read its own row).
  Future<Either<Failure, ScreenTimeStatus>> fetchScreenTimeStatus(
    String childId,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConst.childScreenTimeStatus(childId),
      );
      final data = response.data;
      if (data == null) {
        return const Right(ScreenTimeStatus(authorization: 'unavailable'));
      }
      return Right(ScreenTimeStatus.fromJson(data));
    } on DioException catch (e) {
      return Left(mapDioError(e, 'Unable to load Screen Time status.'));
    } catch (e) {
      debugPrint('[ChildAppRulesService] fetchScreenTimeStatus error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  /// Convenience: report several apps at once (slug → used minutes).
  /// Returns the first failure encountered, or `unit` when all succeed.
  Future<Either<Failure, Unit>> reportUsageBatch(
    String childId,
    Map<String, int> usedMinutesBySlug, {
    DateTime? usageDate,
  }) async {
    for (final entry in usedMinutesBySlug.entries) {
      final result = await reportUsage(
        childId,
        appSlug: entry.key,
        usedMinutes: entry.value,
        usageDate: usageDate,
      );
      if (result.isLeft()) return result;
    }
    return const Right(unit);
  }
}
