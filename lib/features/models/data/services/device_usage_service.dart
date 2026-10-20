import 'package:safini/core/app_icons/ios_app_metadata_cache.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import 'package:safini/core/network/dio_error_mapper.dart';
import 'package:safini/core/utils/constants/api_const.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/models/domain/models/device_usage.dart';

/// Reads where a child's time went today. Parent and child both call it: the
/// API lets either read their own child.
class DeviceUsageService {
  DeviceUsageService(this._dio, {IosAppMetadataCache? iosMetadata})
    : _iosMetadata = iosMetadata ?? IosAppMetadataCache.shared;

  final Dio _dio;
  final IosAppMetadataCache _iosMetadata;

  Future<Either<Failure, DeviceUsage>> fetch(String childId) =>
      _fetch(childId, null);

  /// The seven days before [today], the family-local `usage_date` of a
  /// [fetch]. One request per day, all at once; any failure fails the week.
  Future<Either<Failure, WeekUsage>> fetchWeek(
    String childId,
    String today,
  ) async {
    // In UTC: a local day across a clock change is 23 or 25 hours long.
    final parsed = DateTime.parse(today);
    final day = DateTime.utc(parsed.year, parsed.month, parsed.day);
    final results = await Future.wait([
      for (var back = 7; back >= 1; back--)
        _fetch(childId, _date(day.subtract(Duration(days: back)))),
    ]);
    final days = <DeviceUsage>[];
    for (final result in results) {
      final failure = result.fold<Failure?>((f) => f, (usage) {
        days.add(usage);
        return null;
      });
      if (failure != null) return Left(failure);
      if (days.last.isIosExport && !days.last.usageAvailable) {
        return const Left(
          ServerFailure('A complete authorized usage week is not available.'),
        );
      }
    }
    return Right(WeekUsage.fromDays(days));
  }

  static String _date(DateTime day) =>
      '${day.year.toString().padLeft(4, '0')}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}';

  Future<Either<Failure, DeviceUsage>> _fetch(
    String childId,
    String? usageDate,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConst.childDeviceUsage(childId),
        queryParameters: {'usage_date': ?usageDate},
      );
      final data = response.data;
      if (data == null && usageDate == null) {
        return const Right(DeviceUsage.empty);
      }
      var enriched = data;
      if (data?['usage_source'] == 'ios_authorized_export' &&
          data?['apps'] is List) {
        final rows = (data!['apps'] as List).whereType<Map>().toList();
        final known = await _iosMetadata.enrich(
          IosAppInventory(
            apps: [
              for (final row in rows)
                if (row['package_name'] is String)
                  InstalledApp(
                    packageName: row['package_name'],
                    appName:
                        row['display_name'] as String? ?? row['package_name'],
                    appSlug: row['app_slug'],
                  ),
            ],
          ),
        );
        final byId = {for (final app in known.apps) app.packageName: app};
        enriched = {
          ...data,
          'apps': [
            for (final row in rows)
              {
                ...row,
                'display_name':
                    byId[row['package_name']]?.appName ?? row['display_name'],
                'icon_url':
                    row['icon_url'] ?? byId[row['package_name']]?.iconUrl,
              },
          ],
        };
      }
      // A past day is read back under the date it was asked for.
      return Right(
        DeviceUsage.fromJson({
          ...?enriched,
          'usage_date': ?enriched?['usage_date'] ?? usageDate,
        }),
      );
    } on DioException catch (e) {
      return Left(mapDioError(e, 'Unable to load screen time.'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
