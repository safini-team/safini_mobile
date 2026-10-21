import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:safini/core/feature_flags/feature_flags_service.dart';

/// Refresh without blocking first paint; background apps do not poll.
class FeatureFlagsHost extends StatefulWidget {
  const FeatureFlagsHost({
    super.key,
    required this.service,
    required this.child,
    this.refreshInterval = const Duration(seconds: 60),
  });

  final FeatureFlagsService service;
  final Widget child;
  final Duration refreshInterval;

  @override
  State<FeatureFlagsHost> createState() => _FeatureFlagsHostState();
}

class _FeatureFlagsHostState extends State<FeatureFlagsHost>
    with WidgetsBindingObserver {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (lifecycle == null || lifecycle == AppLifecycleState.resumed) _resume();
  }

  void _resume() {
    _timer?.cancel();
    unawaited(widget.service.refresh());
    _timer = Timer.periodic(widget.refreshInterval, (_) {
      unawaited(widget.service.refresh());
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _resume();
    } else {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
