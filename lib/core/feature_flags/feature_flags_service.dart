import 'package:flutter/foundation.dart';
import 'package:safini/core/feature_flags/feature_flags.dart';
import 'package:safini/core/feature_flags/feature_flags_client.dart';

class FeatureFlagsService extends ValueNotifier<FeatureFlags> {
  FeatureFlagsService(this._client) : super(const FeatureFlags());

  final FeatureFlagsClient _client;
  Future<void>? _pending;
  bool _disposed = false;

  Future<void> refresh() =>
      _pending ??= _load().whenComplete(() => _pending = null);

  Future<void> _load() async {
    final flags = await _client.fetch();
    if (!_disposed) value = flags;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
