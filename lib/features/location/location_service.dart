import 'package:dio/dio.dart';
import 'package:safini/core/utils/constants/api_const.dart';

/// One point of the child's phone on the parent's map (SAF-362).
class ChildLocation {
  const ChildLocation({
    required this.lat,
    required this.lng,
    required this.recordedAt,
    this.accuracyM,
  });

  final double lat;
  final double lng;
  final double? accuracyM;

  /// When the phone took the fix. A phone standing still sends no new
  /// points, so this is when the child last moved.
  final DateTime recordedAt;

  static ChildLocation? fromJson(Object? json) {
    if (json is! Map) return null;
    final lat = json['lat'];
    final lng = json['lng'];
    final at = DateTime.tryParse(json['recorded_at']?.toString() ?? '');
    if (lat is! num || lng is! num || at == null) return null;
    return ChildLocation(
      lat: lat.toDouble(),
      lng: lng.toDouble(),
      accuracyM: (json['accuracy_m'] as num?)?.toDouble(),
      recordedAt: at.toLocal(),
    );
  }
}

/// A place the parent marked: arriving and leaving sends them a push.
class SafeZone {
  const SafeZone({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.radiusM,
  });

  final String id;
  final String name;
  final double lat;
  final double lng;
  final int radiusM;

  static const minRadius = 100;
  static const maxRadius = 1000;
  static const maxZones = 10;

  static SafeZone? fromJson(Object? json) {
    if (json is! Map) return null;
    final lat = json['lat'];
    final lng = json['lng'];
    final radius = json['radius_m'];
    if (lat is! num || lng is! num || radius is! num) return null;
    return SafeZone(
      id: json['id'].toString(),
      name: json['name']?.toString() ?? '',
      lat: lat.toDouble(),
      lng: lng.toDouble(),
      radiusM: radius.toInt(),
    );
  }
}

/// Whether the phone can share location right now, from the enforcement
/// status. Null fields are unknown: an older build, or sharing not yet
/// granted after the parent turned it on.
class PhoneLocationStatus {
  const PhoneLocationStatus({
    this.lastSeenAt,
    this.locationEnabled,
    this.locationPermission,
    this.backgroundPermission,
    this.paired = true,
  });

  final DateTime? lastSeenAt;
  final bool? locationEnabled;
  final bool? locationPermission;
  final bool? backgroundPermission;

  /// False when no Android phone is paired for the child.
  final bool paired;

  /// The child switched location, or Safini's access to it, off.
  bool get turnedOff =>
      locationEnabled == false ||
      locationPermission == false ||
      backgroundPermission == false;

  /// Sharing is on but the child has not allowed it on the phone yet.
  bool get waiting =>
      locationEnabled == null &&
      locationPermission == null &&
      backgroundPermission == null;

  static PhoneLocationStatus fromJson(Map<String, dynamic>? json) {
    if (json == null || json['status'] == 'not_configured') {
      return const PhoneLocationStatus(paired: false);
    }
    return PhoneLocationStatus(
      lastSeenAt: DateTime.tryParse(
        json['last_seen_at']?.toString() ?? '',
      )?.toLocal(),
      locationEnabled: json['location_enabled'] as bool?,
      locationPermission: json['location_permission'] as bool?,
      backgroundPermission: json['background_location_permission'] as bool?,
    );
  }
}

class LocationService {
  const LocationService(this._dio);

  final Dio _dio;

  /// The parent's switch and the last point, or null before the first one.
  Future<(bool, ChildLocation?)> latest(String childId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConst.childLocation(childId),
    );
    final json = response.data ?? const {};
    return (json['sharing'] == true, ChildLocation.fromJson(json['location']));
  }

  /// One family-local day of points, oldest first.
  Future<List<ChildLocation>> trail(String childId, DateTime day) async {
    final date =
        '${day.year.toString().padLeft(4, '0')}-'
        '${day.month.toString().padLeft(2, '0')}-'
        '${day.day.toString().padLeft(2, '0')}';
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConst.childLocations(childId),
      queryParameters: {'date': date},
    );
    return [
      for (final point in (response.data?['points'] as List? ?? const []))
        ?ChildLocation.fromJson(point),
    ];
  }

  Future<PhoneLocationStatus> phone(String childId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConst.childEnforcementStatus(childId),
    );
    return PhoneLocationStatus.fromJson(response.data);
  }

  Future<void> setSharing(String childId, bool enabled) => _dio.put<void>(
    ApiConst.childLocationSharing(childId),
    data: {'enabled': enabled},
  );

  Future<List<SafeZone>> zones(String childId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiConst.childSafeZones(childId),
    );
    return [
      for (final zone in (response.data?['zones'] as List? ?? const []))
        ?SafeZone.fromJson(zone),
    ];
  }

  Future<SafeZone> addZone(
    String childId, {
    required String name,
    required double lat,
    required double lng,
    required int radiusM,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiConst.childSafeZones(childId),
      data: {'name': name, 'lat': lat, 'lng': lng, 'radius_m': radiusM},
    );
    return SafeZone.fromJson(response.data)!;
  }

  Future<SafeZone> updateZone(
    String childId,
    String zoneId, {
    String? name,
    int? radiusM,
  }) async {
    final response = await _dio.patch<Map<String, dynamic>>(
      ApiConst.childSafeZone(childId, zoneId),
      data: {'name': ?name, 'radius_m': ?radiusM},
    );
    return SafeZone.fromJson(response.data)!;
  }

  Future<void> deleteZone(String childId, String zoneId) =>
      _dio.delete<void>(ApiConst.childSafeZone(childId, zoneId));
}
