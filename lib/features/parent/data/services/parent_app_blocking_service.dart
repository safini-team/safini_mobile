import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:safini/core/network/dio_error_mapper.dart';
import 'package:safini/core/app_icons/ios_app_metadata_cache.dart';
import 'package:safini/core/utils/constants/api_const.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';
import 'package:safini/features/parent/domain/models/child_app_usage_model.dart';

/// Backend-facing service the **parent** uses to read and configure the
/// app-blocking rules for a child.
///
/// This is the parent side of the blocking feature: the parent picks apps, sets
/// daily limits, and blocks/unblocks. Nothing is enforced here — enforcement
/// happens on the child device (see `AppBlockService`). We only persist the
/// rule set the child device will later pull and enforce.
///
/// Talks to the Safini REST API through the shared authed [Dio] (bearer token +
/// refresh handled by the Dio interceptors):
///  - `GET /v1/children/{child_id}/app-usage`           → current rules + usage
///  - `PUT /v1/children/{child_id}/app-rules/{app_slug}` → upsert a rule
///
/// Manual blocking uses `is_blocked`, independently of the daily-cap and
/// redemption settings. Saving a block must preserve those other fields.
class ParentAppBlockingService {
  final Dio _dio;
  final IosAppMetadataCache _iosMetadata;

  ParentAppBlockingService(this._dio)
    : _iosMetadata = IosAppMetadataCache.shared;

  @visibleForTesting
  ParentAppBlockingService.withIosMetadata(this._dio, this._iosMetadata);

  /// Loads every controlled-app rule + today's usage for [childId].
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
      debugPrint('[ParentAppBlockingService] fetchAppRules error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  /// Upserts the full [rule] (the backend requires all four fields).
  Future<Either<Failure, Unit>> upsertRule(
    String childId,
    ChildAppUsageModel rule,
  ) async {
    try {
      await _dio.put<dynamic>(
        ApiConst.childAppRule(childId, rule.appSlug),
        data: rule.toRuleJson(),
      );
      return const Right(unit);
    } on DioException catch (e) {
      return Left(mapDioError(e, 'Unable to update app rule.'));
    } catch (e) {
      debugPrint('[ParentAppBlockingService] upsertRule error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  /// Changes only manual blocking; retain the cap and redemption settings.
  Future<Either<Failure, Unit>> setBlocked(
    String childId,
    ChildAppUsageModel rule,
    bool blocked,
  ) => upsertRule(childId, rule.copyWith(isBlocked: blocked));

  /// Sets the base daily limit (minutes) for an app.
  Future<Either<Failure, Unit>> setDailyLimit(
    String childId,
    ChildAppUsageModel rule,
    int dailyLimitMinutes,
  ) => upsertRule(childId, rule.copyWith(dailyLimitMinutes: dailyLimitMinutes));

  /// Whether the child's phone is an iPhone, from its Screen Time report.
  /// iPhone inventory has its own authorized-data endpoint. An older Android
  /// snapshot must not be presented as the iPhone's list.
  ///
  /// Before either phone has reported, the parent's onboarding answer decides,
  /// so an iPhone family can pick apps to limit before the kid installs Safini.
  Future<bool> isIosDevice(
    String childId, {
    DateTime? installedAppsUpdatedAt,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConst.childScreenTimeStatus(childId),
      );
      if (response.data == null && installedAppsUpdatedAt == null) {
        final family = await _dio.get<Map<String, dynamic>>(
          ApiConst.currentFamily,
        );
        return family.data?['kid_phone'] == 'ios';
      }
      if (response.data?['platform'] != 'ios') return false;
      if (installedAppsUpdatedAt == null) return true;
      final iosUpdatedAt = DateTime.tryParse(
        response.data?['updated_at']?.toString() ?? '',
      );
      return iosUpdatedAt != null &&
          !installedAppsUpdatedAt.isAfter(iosUpdatedAt);
    } catch (_) {
      return false;
    }
  }

  /// Loads the apps installed on the child's device (uploaded by the child
  /// device — see `ChildAppRulesService.reportInstalledApps`), plus the
  /// `updated_at` of that upload (`null` → the phone has never synced).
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
      return Left(mapDioError(e, 'Unable to load the child\'s apps.'));
    } catch (e) {
      debugPrint('[ParentAppBlockingService] fetchInstalledApps error: $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, IosAppInventory>> fetchIosInstalledApps(
    String childId,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/v1/children/$childId/ios-installed-apps',
      );
      final inventory = IosAppInventory.fromJson(response.data ?? {});
      return Right(await _iosMetadata.enrich(inventory));
    } on DioException catch (error) {
      return Left(mapDioError(error, 'Unable to load iPhone installed apps.'));
    } catch (_) {
      return const Left(
        ServerFailure('Unable to read the iPhone app inventory.'),
      );
    }
  }
}
