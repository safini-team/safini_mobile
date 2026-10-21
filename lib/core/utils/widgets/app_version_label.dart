import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:safini/core/code_push/code_push_info.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/utils/constants/app_constants.dart';

/// "Safini 1.0.1 (19)" at the foot of Settings: the version name and the build
/// number the store sees, read from the installed binary. Hardcoded constants
/// used to sit here and drifted four builds behind pubspec.
///
/// With a Shorebird patch installed it reads "Safini 1.0.9 (34) · p2", so a
/// support screenshot tells us exactly which code the parent is running.
class AppVersionLabel extends StatelessWidget {
  const AppVersionLabel({super.key, this.info, this.patchNumber});

  /// Injected by tests; the app reads the platform.
  final Future<PackageInfo>? info;

  /// Injected by tests; the app asks [CodePushInfo] when it is registered.
  final Future<int?>? patchNumber;

  static String format(PackageInfo info, {int? patch}) {
    final base =
        '${AppConstants.appName} ${info.version} (${info.buildNumber})';
    return patch == null ? base : '$base · p$patch';
  }

  Future<String> _load() async {
    final package = await (info ?? PackageInfo.fromPlatform());
    final patch = await (patchNumber ?? _registeredPatchNumber());
    return format(package, patch: patch);
  }

  static Future<int?> _registeredPatchNumber() {
    if (!getIt.isRegistered<CodePushInfo>()) return Future<int?>.value();
    return getIt<CodePushInfo>().currentPatchNumber();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _load(),
      builder: (context, snapshot) => Text(
        snapshot.data ?? AppConstants.appName,
        textAlign: TextAlign.center,
        style: AppText.caption.copyWith(color: AppColors.textTertiary),
      ),
    );
  }
}
