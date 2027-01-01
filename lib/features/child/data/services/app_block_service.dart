import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';

/// Android native enforcement owns accounting, offline rules and background sync.
class AppBlockService {
  /// [supported] exists so the channel contract can be exercised on the test
  /// host, where `Platform.isAndroid` is false and every call would otherwise
  /// short-circuit. Production always uses the real check.
  const AppBlockService({bool? supported}) : _supported = supported;

  final bool? _supported;

  static const channel = MethodChannel('com.safini.app/app_block');
  static const mapsChannel = MethodChannel('com.safini.app/maps');
  bool get isSupported => _supported ?? (!kIsWeb && Platform.isAndroid);
  Future<bool> _bool(String method, [Map<String, dynamic>? args]) async =>
      !isSupported || (await channel.invokeMethod<bool>(method, args) ?? false);

  /// Like [_bool] for "is there something left to do": false off Android.
  Future<bool> _todo(String method) async =>
      isSupported && (await channel.invokeMethod<bool>(method) ?? false);
  Future<void> _call(String method, [Map<String, dynamic>? args]) async {
    if (isSupported) await channel.invokeMethod<void>(method, args);
  }

  Future<bool> hasUsageAccess() => _bool('hasUsageAccess');
  Future<bool> hasOverlayPermission() => _bool('hasOverlayPermission');
  Future<void> requestUsageAccess() => _call('requestUsageAccess');
  Future<void> requestOverlayPermission() => _call('requestOverlayPermission');
  Future<void> requestBatterySettings() => _call('requestBatterySettings');

  /// Battery-optimisation exemption. Without it Android 15+ will not let the
  /// watchdog restart enforcement after the OS kills it (SAF-331). Older
  /// Androids restart on the overlay permission alone, so the step is skipped.
  /// Whether setup lists the battery step: Android 15+, until the child skips
  /// it on a phone that will not grant it. The heartbeat still tells the
  /// parent the real state.
  Future<bool> batteryStepNeeded() => _todo('batteryStepNeeded');
  Future<bool> hasBatteryExemption() => _bool('hasBatteryExemption');
  Future<void> requestBatteryExemption() => _call('requestBatteryExemption');
  Future<void> skipBatteryStep() => _call('skipBatteryStep');

  /// The OEM autostart switch (Xiaomi, HONOR, ...). Android cannot read it, so
  /// the child confirms it; false on brands without one.
  Future<bool> needsAutostart() => _todo('needsAutostart');
  Future<void> openAutostart() => _call('openAutostart');
  Future<void> confirmAutostart() => _call('confirmAutostart');

  /// Uninstall guard. An active device admin blocks adb/programmatic uninstall
  /// and Force stop, gates a hands-on uninstall behind a deactivate step, and
  /// alerts the parent the instant it is removed (it cannot prevent removal).
  Future<bool> hasDeviceAdmin() => _bool('hasDeviceAdmin');
  Future<void> requestDeviceAdmin() => _call('requestDeviceAdmin');

  /// Location sharing for the parent's map (SAF-362). A parent turns it on
  /// per child; the phone learns that from its last sync, and only then asks.
  Future<bool> locationSharing() => _todo('locationSharing');
  Future<bool> hasLocationPermission() => _bool('hasLocationPermission');
  Future<void> requestLocationPermission() =>
      _call('requestLocationPermission');

  /// "Allow all the time". Android 11+ opens the app's location page for it.
  Future<bool> hasBackgroundLocation() => _bool('hasBackgroundLocation');
  Future<void> requestBackgroundLocation() =>
      _call('requestBackgroundLocation');
  Future<bool> isLocationEnabled() => _bool('isLocationEnabled');
  Future<void> openLocationSettings() => _call('openLocationSettings');

  /// Asks to switch location on in a dialog over the app, and waits for the
  /// answer. True once it is on.
  Future<bool> turnOnLocation() => _bool('turnOnLocation');

  /// Where this phone is now, for the parent's "my location" button. Shown on
  /// this phone only. Null off Android or when the phone has no fix.
  Future<({double lat, double lng})?> currentLocation() async {
    if (!isSupported) return null;
    final raw = await channel.invokeMapMethod<String, double>('currentLocation');
    if (raw == null || raw['lat'] == null || raw['lng'] == null) return null;
    return (lat: raw['lat']!, lng: raw['lng']!);
  }

  /// The build carries a Google Maps key, so the parent's map can draw.
  /// Android and iPhone each carry their own key and answer for themselves.
  Future<bool> hasMapsKey() async {
    if (!kIsWeb && Platform.isIOS) {
      return await mapsChannel.invokeMethod<bool>('hasMapsKey') ?? false;
    }
    return _todo('hasMapsKey');
  }

  /// The iPhone parent's own location for the map's "my location" button.
  /// A separate path on [mapsChannel]: the shared location methods above stay
  /// Android-only, the child's setup relies on what they answer on iPhone.
  /// 'granted' | 'denied' | 'notDetermined' | 'off'.
  Future<String> iosLocationStatus() async =>
      await mapsChannel.invokeMethod<String>('locationStatus') ?? 'denied';

  /// "While using the app" only. Completes once the parent has answered.
  Future<void> iosRequestLocation() =>
      mapsChannel.invokeMethod<void>('requestLocationPermission');

  /// One fix, shown on this phone only. Null when the phone has none.
  Future<({double lat, double lng})?> iosCurrentLocation() async {
    final raw = await mapsChannel.invokeMapMethod<String, double>(
      'currentLocation',
    );
    if (raw == null || raw['lat'] == null || raw['lng'] == null) return null;
    return (lat: raw['lat']!, lng: raw['lng']!);
  }

  Future<bool> isConfigured(String childId) =>
      _bool('isConfigured', {'childId': childId});
  Future<bool> isRunning() => _bool('isRunning');
  Future<bool> hasSnapshot() => _bool('hasSnapshot');
  Future<void> configure(Map<String, dynamic> config) =>
      _call('configure', config);
  Future<void> setLanguage(String language) =>
      _call('setLanguage', {'language': language});
  Future<Map<String, dynamic>> purchaseTime(
    String slug,
    int cost,
    int minutes,
  ) async {
    final raw = await channel.invokeMethod<String>('purchaseTime', {
      'slug': slug,
      'cost': cost,
      'minutes': minutes,
    });
    return jsonDecode(raw!) as Map<String, dynamic>;
  }

  Future<void> startService() => _call('startService');
  Future<void> syncNow() => _call('syncNow');
  Future<void> stopService() => _call('stopService');

  /// Native installed-apps PUT when the package set changed or the periodic
  /// refresh is due. True when the server list is fresh: uploaded now, or
  /// skipped after an upload that went through. False when the native path
  /// failed, including a skip inside the retry wait after a failed attempt, so
  /// Flutter can fall back to a bearer PUT while the child UI is open. iOS
  /// returns true so it never uploads an empty list.
  Future<bool> syncInstalledApps() async {
    if (!isSupported) return true;
    try {
      return await channel.invokeMethod<bool>('syncInstalledApps') ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Every launchable app on this phone, with its launcher icon. Rendering
  /// the icons takes native a second or two; it happens off the UI thread.
  Future<List<InstalledApp>> installedApps() async {
    if (!isSupported) return [];
    final raw = await channel.invokeListMethod<dynamic>('installedApps') ?? [];
    return raw
        .whereType<Map>()
        .map(
          (a) => InstalledApp(
            packageName: a['packageName'].toString(),
            appName: a['appName'].toString(),
            alwaysAllowed: a['alwaysAllowed'] == true,
            storeCategory: a['storeCategory'] is String
                ? a['storeCategory'] as String
                : null,
            iconPng: a['iconPng'] is Uint8List
                ? a['iconPng'] as Uint8List
                : null,
            iconSha256: a['iconSha256'] is String
                ? a['iconSha256'] as String
                : null,
          ),
        )
        .toList();
  }

  /// The launcher icon of one app on this phone as a PNG, or `null` when the
  /// app is not installed (or this is not Android).
  Future<Uint8List?> appIcon(String packageName) async {
    if (!isSupported) return null;
    return channel.invokeMethod<Uint8List>('appIcon', {
      'packageName': packageName,
    });
  }
}
