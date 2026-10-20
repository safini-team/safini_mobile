/// Public availability controls. Missing/malformed values always stay off.
class FeatureFlags {
  const FeatureFlags({this.iosChildModeEnabled = false});

  final bool iosChildModeEnabled;

  factory FeatureFlags.fromJson(Object? data) {
    final flags = data is Map ? data['flags'] : null;
    return FeatureFlags(
      iosChildModeEnabled:
          flags is Map && flags['ios_child_mode_enabled'] == true,
    );
  }
}
