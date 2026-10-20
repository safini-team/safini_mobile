import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';

/// iOS Screen Time authorization state, mirrored from
/// `AuthorizationCenter.authorizationStatus`.
enum ScreenTimeAuthStatus {
  /// The user has not been asked yet.
  notDetermined,

  /// The user declined (or a parent declined on a child device).
  denied,

  /// Authorized — the shield can be applied.
  approved,

  /// Not on iOS, or the native status was unrecognized.
  unavailable;

  static ScreenTimeAuthStatus fromNative(String? raw) {
    switch (raw) {
      case 'notDetermined':
        return ScreenTimeAuthStatus.notDetermined;
      case 'denied':
        return ScreenTimeAuthStatus.denied;
      case 'approved':
        return ScreenTimeAuthStatus.approved;
      default:
        return ScreenTimeAuthStatus.unavailable;
    }
  }
}

/// Which Family Sharing role authorizes Screen Time.
enum ScreenTimeMember {
  /// Device-user approval without Apple Family Sharing. Safini uses this mode;
  /// the device user can revoke access or remove the app.
  individual,

  /// A child device enrolled in Family Sharing (parent approves).
  child;

  String get nativeValue =>
      this == ScreenTimeMember.child ? 'child' : 'individual';
}

/// Result of a Screen Time selection or shield state — opaque token *counts*
/// only. The separate inventory path requires Apple's additional data-access
/// permission; ordinary picker tokens do not reveal app identities.
class ScreenTimeSelection {
  final int applications;
  final int categories;

  const ScreenTimeSelection({this.applications = 0, this.categories = 0});

  bool get isEmpty => applications == 0 && categories == 0;
  int get total => applications + categories;

  static ScreenTimeSelection fromMap(Map<dynamic, dynamic>? map) {
    if (map == null) return const ScreenTimeSelection();
    return ScreenTimeSelection(
      applications: (map['applications'] as num?)?.toInt() ?? 0,
      categories: (map['categories'] as num?)?.toInt() ?? 0,
    );
  }
}

/// Raised when a native Screen Time call fails — most commonly because the
/// `com.apple.developer.family-controls` entitlement is missing/unapproved, or
/// the user denied authorization. [code] is the native `FlutterError` code.
class ScreenTimeException implements Exception {
  final String code;
  final String message;

  const ScreenTimeException(this.code, this.message);

  @override
  String toString() => 'ScreenTimeException($code): $message';
}

/// Dart bridge to the native iOS Screen Time / FamilyControls engine
/// (`ScreenTimeManager` on the Swift side, channel `com.safini.app/screen_time`).
///
/// This is the **iOS** counterpart to [AppBlockService] (which is Android-only).
/// The two are intentionally separate: the platforms share no primitives — iOS
/// blocks via Apple's system shield over opaque tokens. The separate inventory
/// method reads authorized app identities on supported iPhones. The report
/// extension stays private; authorizedUsage is a separate explicit opt-in export.
///
/// Until the family-controls entitlement is approved by Apple, every mutating
/// call throws a [ScreenTimeException]; the app is expected to surface that
/// state rather than treat it as a crash.
class ScreenTimeService {
  const ScreenTimeService();

  static const MethodChannel _channel = MethodChannel(
    'com.safini.app/screen_time',
  );

  /// Whether this platform can use Screen Time at all (iOS only).
  bool get isSupported => !kIsWeb && Platform.isIOS;

  Future<Map<String, dynamic>> _releaseCall(
    String method, [
    Object? arguments,
  ]) async {
    if (!isSupported) {
      throw const ScreenTimeException(
        'unsupported',
        'Screen Time requires an iPhone or iPad.',
      );
    }
    try {
      return await _channel.invokeMapMethod<String, dynamic>(
            method,
            arguments,
          ) ??
          {};
    } on PlatformException catch (e) {
      throw ScreenTimeException(
        e.code,
        e.message ?? 'Screen Time could not be updated.',
      );
    } on MissingPluginException {
      throw const ScreenTimeException(
        'missing_plugin',
        'Screen Time is unavailable in this build.',
      );
    }
  }

  Future<Map<String, dynamic>> releaseStatus() => _releaseCall('releaseStatus');
  Future<Map<String, dynamic>> takeShieldOpen(String childId) =>
      _releaseCall('takeShieldOpen', {'child_id': childId});
  Future<Map<String, dynamic>> shieldAppDetails(String childId, String slug) =>
      _releaseCall('shieldAppDetails', {'child_id': childId, 'app_slug': slug});

  /// Separate opt-in export from the new public API; never reads the report extension.
  Future<Map<String, dynamic>> authorizedUsage(
    String childId,
    String zone,
  ) async {
    try {
      return await _releaseCall('authorizedUsage', {
        'child_id': childId,
        'family_timezone': zone,
      }).timeout(const Duration(seconds: 20));
    } on TimeoutException {
      await _channel.invokeMethod<void>('cancelAuthorizedUsage');
      rethrow;
    }
  }

  Future<void> publishShieldContent(Map<String, dynamic> content) async {
    if (!isSupported) return;
    try {
      await _channel.invokeMethod<bool>('publishShieldContent', content);
    } on MissingPluginException {
      /* Older preview builds have no presentation cache. */
    } on PlatformException {
      /* Presentation failure must not lift restrictions. */
    }
  }

  Future<void> endShieldPresentationSession() async {
    if (!isSupported) return;
    try {
      await _channel.invokeMethod<void>('endShieldPresentationSession');
    } on MissingPluginException {
      /* No cache exists in older builds. */
    } on PlatformException {
      /* Do not change native restrictions. */
    }
  }

  Future<Map<String, dynamic>> configurePolicy(Map<String, dynamic> policy) =>
      _releaseCall('configurePolicy', policy);
  Future<Map<String, dynamic>> selectRule(String slug) =>
      _releaseCall('selectRule', {'slug': slug});

  Future<IosAppInventory> installedAppInventory(String childId) async {
    if (!isSupported) return const IosAppInventory(availability: 'unsupported');
    try {
      return IosAppInventory.fromJson(
        await _releaseCall('installedAppInventory', {'child_id': childId}),
      );
    } on ScreenTimeException catch (error) {
      if (error.code == 'missing_plugin') {
        return const IosAppInventory(availability: 'unsupported');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> bindAppInventory(
    String childId,
    IosAppInventory inventory,
  ) => _releaseCall('bindAppInventory', {
    'child_id': childId,
    'apps': inventory.bindings,
  });
  Future<void> showReport(Map<String, String> labels) async {
    try {
      await _channel.invokeMethod<void>('showReport', labels);
    } on PlatformException catch (e) {
      throw ScreenTimeException(
        e.code,
        e.message ?? 'Unable to show activity.',
      );
    }
  }

  /// Current authorization status. Returns [ScreenTimeAuthStatus.unavailable]
  /// off-iOS or if the native handler is missing.
  Future<ScreenTimeAuthStatus> authorizationStatus() async {
    if (!isSupported) return ScreenTimeAuthStatus.unavailable;
    try {
      final raw = await _channel.invokeMethod<String>('authorizationStatus');
      return ScreenTimeAuthStatus.fromNative(raw);
    } on MissingPluginException {
      return ScreenTimeAuthStatus.unavailable;
    } on PlatformException catch (e) {
      debugPrint(
        '[ScreenTimeService] authorizationStatus failed: ${e.message}',
      );
      return ScreenTimeAuthStatus.unavailable;
    }
  }

  /// Prompts for Screen Time authorization and returns the resulting status.
  ///
  /// Throws [ScreenTimeException] if the request fails (e.g. missing entitlement
  /// or the user/parent declined).
  Future<ScreenTimeAuthStatus> requestAuthorization({
    ScreenTimeMember member = ScreenTimeMember.individual,
  }) async {
    if (!isSupported) return ScreenTimeAuthStatus.unavailable;
    try {
      final raw = await _channel.invokeMethod<String>('requestAuthorization', {
        'member': member.nativeValue,
      });
      return ScreenTimeAuthStatus.fromNative(raw);
    } on MissingPluginException {
      throw const ScreenTimeException(
        'missing_plugin',
        'Native Screen Time handler is not available in this build.',
      );
    } on PlatformException catch (e) {
      throw ScreenTimeException(e.code, e.message ?? 'Authorization failed.');
    }
  }

  /// Presents Apple's `FamilyActivityPicker` and returns the chosen token counts.
  ///
  /// Throws [ScreenTimeException] on failure.
  Future<ScreenTimeSelection> presentPicker() async {
    if (!isSupported) return const ScreenTimeSelection();
    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'presentPicker',
      );
      return ScreenTimeSelection.fromMap(raw);
    } on MissingPluginException {
      throw const ScreenTimeException(
        'missing_plugin',
        'Native Screen Time handler is not available in this build.',
      );
    } on PlatformException catch (e) {
      throw ScreenTimeException(e.code, e.message ?? 'Picker failed.');
    }
  }

  /// Applies the system shield to the current selection. Returns `false` if
  /// nothing is selected (nothing to block).
  Future<bool> applyShield() async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>('applyShield') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      throw ScreenTimeException(e.code, e.message ?? 'Apply shield failed.');
    }
  }

  /// Lifts the shield from every previously blocked app/category.
  Future<void> clearShield() async {
    if (!isSupported) return;
    try {
      await _channel.invokeMethod<void>('clearShield');
    } on MissingPluginException {
      // Native handler not present yet — safe to ignore.
    } on PlatformException catch (e) {
      debugPrint('[ScreenTimeService] clearShield failed: ${e.message}');
    }
  }

  /// Token counts of the currently persisted selection.
  Future<ScreenTimeSelection> selectionCounts() async {
    if (!isSupported) return const ScreenTimeSelection();
    try {
      final raw = await _channel.invokeMapMethod<String, dynamic>(
        'selectionCounts',
      );
      return ScreenTimeSelection.fromMap(raw);
    } on MissingPluginException {
      return const ScreenTimeSelection();
    } on PlatformException catch (e) {
      debugPrint('[ScreenTimeService] selectionCounts failed: ${e.message}');
      return const ScreenTimeSelection();
    }
  }
}
