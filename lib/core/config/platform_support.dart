import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:safini/core/feature_flags/feature_flags.dart';
import 'package:safini/core/feature_flags/feature_flags_service.dart';

FeatureFlagsService? get _flags => GetIt.I.isRegistered<FeatureFlagsService>()
    ? GetIt.I<FeatureFlagsService>()
    : null;

/// Backend-controlled in every build mode. No compile-time preview bypass.
/// This gates access only; it never clears saved native Screen Time policy.
bool _available(FeatureFlags flags) =>
    kIsWeb ||
    defaultTargetPlatform != TargetPlatform.iOS ||
    flags.iosChildModeEnabled;

bool get isChildModeAvailable =>
    _available(_flags?.value ?? const FeatureFlags());

/// Rebuilds an already open entry/route when the server enables or disables it.
class ChildModeAvailability extends StatelessWidget {
  const ChildModeAvailability({super.key, required this.builder});

  final Widget Function(BuildContext context, bool available) builder;

  @override
  Widget build(BuildContext context) {
    final service = _flags;
    if (service == null) return builder(context, isChildModeAvailable);
    return ValueListenableBuilder<FeatureFlags>(
      valueListenable: service,
      builder: (context, flags, _) => builder(context, _available(flags)),
    );
  }
}
