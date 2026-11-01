import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart'
    show formatHm;

/// A stale heartbeat means unknown connectivity, not confirmed tampering.
class EnforcementStatusCard extends StatefulWidget {
  final String childId;

  /// The kid's name, for the iPhone "waiting for {name}" banner.
  final String childName;

  /// Rules an iPhone has to link before they work: blocked or limited apps,
  /// or every rule while an overall daily limit is on. Null when unknown.
  final int? linkableRules;

  const EnforcementStatusCard({
    super.key,
    required this.childId,
    this.childName = '',
    this.linkableRules,
  });
  @override
  State<EnforcementStatusCard> createState() => _EnforcementStatusCardState();
}

class _EnforcementStatusCardState extends State<EnforcementStatusCard>
    with WidgetsBindingObserver {
  String? _status;
  Map<String, dynamic>? _ios;
  Map<String, dynamic>? _spaces;
  Timer? _timer;
  bool _loading = false;
  bool _iosCheckFailed = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _load());
  }

  @override
  void didUpdateWidget(covariant EnforcementStatusCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.childId != widget.childId) {
      _status = null;
      _ios = null;
      _spaces = null;
      _iosCheckFailed = false;
      _load();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _load();
    }
  }

  Future<void> _load() async {
    if (_loading) return;
    _loading = true;
    final id = widget.childId;
    try {
      try {
        final ios = await getIt<Dio>().get<Map<String, dynamic>>(
          '/v1/children/$id/screen-time-status',
        );
        if (!mounted || widget.childId != id) return;
        final iosData = ios.data?["platform"] == "ios" ? ios.data : null;
        final installedAppsUpdatedAt = iosData == null
            ? null
            : await _installedAppsUpdatedAt(id);
        if (!mounted || widget.childId != id) return;
        setState(() {
          _iosCheckFailed = false;
          _ios = _isCurrentIosDevice(iosData, installedAppsUpdatedAt)
              ? iosData
              : null;
          if (_ios != null) {
            _status = null;
            _spaces = null;
          }
        });
        if (_ios != null) return;
      } on DioException catch (_) {
        if (mounted && widget.childId == id && _ios != null) {
          setState(() => _iosCheckFailed = true);
        }
        /* Android and pre-migration API fallback. */
      }
      final response = await getIt<Dio>().get<Map<String, dynamic>>(
        '/v1/children/$id/enforcement/status',
      );
      if (mounted && widget.childId == id) {
        final spaces = response.data?['spaces'];
        setState(() {
          _status = response.data?['status'] as String?;
          _spaces = spaces is Map<String, dynamic> ? spaces : null;
        });
      }
    } catch (_) {
      if (mounted && widget.childId == id) {
        setState(() => _status = 'unknown');
      }
    } finally {
      _loading = false;
      if (mounted && widget.childId != id) unawaited(_load());
    }
  }

  /// A child can sign into Safini on a different phone. Both status records
  /// remain on the server, so the most recent device report decides which
  /// platform the parent should see.
  Future<DateTime?> _installedAppsUpdatedAt(String childId) async {
    try {
      final response = await getIt<Dio>().get<Map<String, dynamic>>(
        '/v1/children/$childId/installed-apps',
      );
      return DateTime.tryParse(response.data?['updated_at']?.toString() ?? '');
    } catch (_) {
      return null;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_ios != null) {
      final s = S.of(context);
      final reported = DateTime.tryParse(_ios!['updated_at']?.toString() ?? '');
      final authorized = _ios!['authorization'] == 'approved';
      final active = authorized && _ios!['monitoring_active'] == true;
      final rules = widget.linkableRules;
      final linked = (_ios!['selected_applications'] as num?)?.toInt() ?? 0;
      // An iPhone limit works only once the kid has picked that app in
      // Apple's list on the iPhone. The phone reports how many it has.
      if (authorized && !_iosCheckFailed && rules != null && linked < rules) {
        return _Banner(
          key: const ValueKey('ios-limits-waiting'),
          warning: true,
          title: s.iosLinkWaitingTitle(widget.childName),
          subtitle: s.iosLinkWaitingBody(rules - linked, rules),
          onTap: _load,
        );
      }
      // Like Android, a working phone gets no banner. The iPhone only reports
      // when Safini is open, so an old report is normal, not a problem. With
      // no rules there is nothing to link, so nothing needs attention.
      if ((active || (authorized && rules == 0)) && !_iosCheckFailed) {
        return const SizedBox.shrink();
      }
      // Without Screen Time nothing is limited on the iPhone at all, so say
      // that and what fixes it, not a status label (SAF-191).
      final lastSeen = _iosLastSeen(context, reported);
      final statusLine = !authorized
          ? null
          : active
          ? s.iosScreenTimeOn
          : s.iosScreenTimeOff;
      final subtitle = [
        ?statusLine,
        if (lastSeen.isNotEmpty) lastSeen,
        if (_iosCheckFailed) s.enforcementUnknown,
      ].join('\n');
      return _Banner(
        warning: !active,
        title: authorized ? s.iosScreenTimeParent : s.iosScreenTimeNotSetUp,
        subtitle: subtitle.isEmpty ? null : subtitle,
        onTap: _load,
      );
    }
    final s = S.of(context);
    final spaces = _spacesBanner(s);
    if (_status == null || _status == 'active') {
      return spaces ?? const SizedBox.shrink();
    }
    final message = switch (_status) {
      'not_configured' => s.enforcementNotConfigured,
      'attention_required' => s.enforcementAttention,
      'offline' => s.enforcementOffline,
      'signed_out' => s.enforcementSignedOut,
      _ => s.enforcementUnknown,
    };
    final status = _Banner(warning: true, title: message, onTap: _load);
    if (spaces == null) return status;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        status,
        MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: spaces,
        ),
      ],
    );
  }

  /// Secure Folder, Private space, a work profile or cloned apps run as
  /// another user on the child's phone, where Safini cannot limit anything.
  Widget? _spacesBanner(S s) {
    final count = _spaces?['count'];
    if (count is! num || count <= 0) return null;
    final minutes = _spaces?['used_minutes'];
    return _Banner(
      warning: true,
      title: s.separateSpaceTitle,
      subtitle: [
        s.separateSpaceBody,
        if (minutes is num && minutes >= 1)
          s.separateSpaceTime(formatHm(s, minutes.toInt())),
      ].join('\n'),
      onTap: _load,
    );
  }
}

/// One look for every platform: the iOS status used to render as a bare,
/// unstyled list tile.
class _Banner extends StatelessWidget {
  const _Banner({
    super.key,
    required this.warning,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final bool warning;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        bottom: false,
        child: ListTile(
          // Only the icon carries the state colour; the sentence stays ink.
          leading: warning
              ? const Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.warning,
                )
              : const Icon(Icons.info_outline),
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle!),
          onTap: onTap,
        ),
      ),
    );
  }
}

bool _isCurrentIosDevice(
  Map<String, dynamic>? ios,
  DateTime? installedAppsUpdatedAt,
) {
  if (ios == null) return false;
  if (installedAppsUpdatedAt == null) return true;
  final iosUpdatedAt = DateTime.tryParse(ios['updated_at']?.toString() ?? '');
  if (iosUpdatedAt == null) return false;
  return !installedAppsUpdatedAt.isAfter(iosUpdatedAt);
}

String _iosLastSeen(BuildContext context, DateTime? reported) {
  if (reported == null) return '';
  final local = reported.toLocal();
  final material = MaterialLocalizations.of(context);
  final time = material.formatTimeOfDay(TimeOfDay.fromDateTime(local));
  final now = DateTime.now();
  final sameDay =
      local.year == now.year &&
      local.month == now.month &&
      local.day == now.day;
  if (sameDay) return time;
  return '${material.formatShortDate(local)} $time';
}
