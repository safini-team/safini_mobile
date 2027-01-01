import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_motion.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/closed_mode/closed_mode_today.dart';
import 'package:safini/features/location/location_service.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/onboarding/onboarding_store.dart';

/// "Know when Ali gets to school" on Today, from the moment the child's phone
/// is connected until the first place is on the map or the parent closes it.
class PlacesTodayHost extends StatefulWidget {
  const PlacesTodayHost({
    super.key,
    required this.childId,
    required this.childName,
    required this.connected,
    required this.onOpenMap,
    this.service,
    this.store,
  });

  final String? childId;
  final String childName;

  /// The child's phone is paired.
  final bool connected;

  /// Null without a map.
  final VoidCallback? onOpenMap;

  /// For tests; the app uses its own.
  final LocationService? service;
  final OnboardingStore? store;

  @override
  State<PlacesTodayHost> createState() => _PlacesTodayHostState();
}

class _PlacesTodayHostState extends State<PlacesTodayHost> {
  /// The child the card is shown for; null hides it.
  String? _shownFor;

  OnboardingStore get _store => widget.store ?? getIt<OnboardingStore>();

  @override
  void initState() {
    super.initState();
    unawaited(_load());
    // Pull-to-refresh on Today, and the way back from the map.
    closedModeTodayRefresh.addListener(_load);
  }

  @override
  void didUpdateWidget(PlacesTodayHost old) {
    super.didUpdateWidget(old);
    if (old.childId != widget.childId || old.connected != widget.connected) {
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    closedModeTodayRefresh.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    final childId = widget.childId;
    if (childId == null ||
        !widget.connected ||
        widget.onOpenMap == null ||
        _store.placesHidden(childId)) {
      return;
    }
    try {
      final service = widget.service ?? LocationService(getIt<Dio>());
      final (zones, phone) = await (
        service.zones(childId),
        service.phone(childId),
      ).wait;
      if (!mounted || childId != widget.childId) return;
      // Only an Android phone reports places.
      setState(
        () => _shownFor = zones.isEmpty && phone.paired ? childId : null,
      );
    } catch (_) {
      // An offer, not news: offline, Today simply goes without it.
    }
  }

  void _hide() {
    final childId = widget.childId;
    if (childId == null) return;
    setState(() => _shownFor = null);
    unawaited(_store.hidePlaces(childId));
  }

  @override
  Widget build(BuildContext context) {
    final shown =
        widget.connected && _shownFor != null && _shownFor == widget.childId;
    return AnimatedSize(
      duration: const Duration(milliseconds: 320),
      curve: AppMotion.spring,
      alignment: Alignment.topCenter,
      child: !shown
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                14,
                AppSpacing.gutter,
                0,
              ),
              child: PlacesCard(
                childName: widget.childName,
                onOpen: () => widget.onOpenMap?.call(),
                onHide: _hide,
              ),
            ),
    );
  }
}

class PlacesCard extends StatelessWidget {
  const PlacesCard({
    super.key,
    required this.childName,
    required this.onOpen,
    required this.onHide,
  });

  final String childName;
  final VoidCallback onOpen;
  final VoidCallback onHide;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return DsCard(
      key: const ValueKey('places-card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(FiniPose.point.asset, height: 64),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.placesCardTitle(childName),
                      style: AppText.rowTitleLg,
                    ),
                    const SizedBox(height: 4),
                    Text(s.placesCardBody(childName), style: AppText.meta),
                  ],
                ),
              ),
              Semantics(
                button: true,
                label: s.gettingStartedHide,
                child: Pressable(
                  key: const ValueKey('places-hide'),
                  onTap: onHide,
                  scale: 0.9,
                  child: const Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(10, 0, 0, 10),
                    child: Icon(
                      Icons.close_rounded,
                      size: 20,
                      color: AppColors.textTertiary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          DsPrimaryButton(
            key: const ValueKey('places-open'),
            label: s.placesCardAction,
            onTap: onOpen,
          ),
        ],
      ),
    );
  }
}
