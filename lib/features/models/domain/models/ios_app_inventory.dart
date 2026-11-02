import 'package:safini/features/models/domain/models/installed_app.dart';

/// Explicitly authorized iPhone app metadata. Apple tokens never enter this DTO.
class IosAppInventory {
  final String availability;
  final List<InstalledApp> apps;
  final DateTime? updatedAt;
  final DateTime? observedAt;

  const IosAppInventory({
    this.availability = 'unavailable',
    this.apps = const [],
    this.updatedAt,
    this.observedAt,
  });

  bool get available => availability == 'available';

  /// The apps Safini's shield met when the kid opened them: real names, but a
  /// partial list that grows. Outside the EU this is all an iPhone can tell.
  bool get learned => availability == 'learned';

  factory IosAppInventory.fromJson(Map<String, dynamic> json) {
    const statuses = {
      'available',
      'learned',
      'permission_required',
      'unsupported',
      'unavailable',
      'not_reported',
    };
    final rawStatus = json['availability'];
    final status = statuses.contains(rawStatus)
        ? rawStatus as String
        : 'unavailable';
    final rawApps = json['apps'];
    if ((status == 'available' || status == 'learned') && rawApps is! List) {
      throw const FormatException(
        'A complete inventory must include its app list.',
      );
    }
    final apps = <InstalledApp>[];
    final identifiers = <String>{};
    if (rawApps is List) {
      if (rawApps.length > 1000) {
        throw const FormatException(
          'Inventory exceeds the supported snapshot size.',
        );
      }
      for (final raw in rawApps) {
        if (raw is! Map || raw['bundle_identifier'] is! String) {
          throw const FormatException('Incomplete app inventory.');
        }
        final id = (raw['bundle_identifier'] as String).trim();
        if (id.isEmpty ||
            id.length > 255 ||
            !RegExp(r'^[A-Za-z0-9.-]+$').hasMatch(id) ||
            !identifiers.add(id)) {
          throw const FormatException('Invalid or duplicate app identifier.');
        }
        final label = raw['app_name'];
        if (label != null && label is! String) {
          throw const FormatException('Invalid app name.');
        }
        final name = (label as String?)?.trim() ?? '';
        apps.add(
          InstalledApp(
            packageName: id,
            appName: name.isEmpty ? id : name,
            appSlug: raw['app_slug'] is String
                ? raw['app_slug'] as String
                : null,
            alwaysAllowed: raw['always_allowed'] == true,
            iconUrl: raw['icon_url'] is String
                ? raw['icon_url'] as String
                : null,
          ),
        );
      }
    }
    return IosAppInventory(
      availability: status,
      apps: List.unmodifiable(apps),
      updatedAt: DateTime.tryParse(json['updated_at']?.toString() ?? ''),
      observedAt: DateTime.tryParse(json['observed_at']?.toString() ?? ''),
    );
  }

  Map<String, dynamic> toRequest() => {
    'availability': availability == 'not_reported'
        ? 'unavailable'
        : availability,
    if (available || learned)
      'apps': [
        for (final app in apps)
          {'bundle_identifier': app.packageName, 'app_name': app.appName},
      ],
  };

  List<Map<String, String>> get bindings => [
    for (final app in apps)
      if (app.appSlug != null && !app.alwaysAllowed)
        {'bundle_identifier': app.packageName, 'app_slug': app.appSlug!},
  ];
}
