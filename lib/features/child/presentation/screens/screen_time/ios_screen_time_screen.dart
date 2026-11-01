import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/art/safini_art.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/parent/data/app_data.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/features/common/profile/data/datasources/local/profile_local_datasource.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';

/// Keeps policy current only while the child app is foreground. The native
/// monitor enforces the last downloaded rules independently of this widget.
class IosScreenTimeGate extends StatefulWidget {
  final Widget child;
  const IosScreenTimeGate({super.key, required this.child});
  @override
  State<IosScreenTimeGate> createState() => _IosScreenTimeGateState();
}

class _IosScreenTimeGateState extends State<IosScreenTimeGate>
    with WidgetsBindingObserver {
  final cubit = getIt<IosScreenTimeCubit>();
  Timer? _timer;
  bool _profileFailed = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _start();
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => cubit.refresh(),
    );
  }

  Future<void> _start() async {
    final session = context.read<AuthSessionCubit>();
    final userId = session.state.userId;
    // Cache first, like the Android child: this account's last profile opens
    // the app at once and the network profile below confirms or replaces it.
    final cachedChild = _cachedChildId(userId);
    if (cachedChild != null) unawaited(cubit.start(cachedChild));
    try {
      final profile = await getIt<ProfileController>().fetchMe();
      if (!mounted || session.state.userId != userId) return;
      // The profile repository can return its offline cache. A cache from a
      // previous account must never bind this session to that account's child.
      final id = profile.fold(
        (_) => null,
        (p) => userId != null && p.userId == userId ? p.childId : null,
      );
      setState(() => _profileFailed = id == null);
      if (id == null && cachedChild != null) cubit.endSession();
      if (id != null) await cubit.start(id);
    } catch (_) {
      if (mounted) setState(() => _profileFailed = cachedChild == null);
    }
  }

  String? _cachedChildId(String? userId) {
    if (userId == null || !getIt.isRegistered<ProfileLocalDataSource>()) {
      return null;
    }
    try {
      final cached = getIt<ProfileLocalDataSource>().getCached();
      final id = cached?.userId == userId ? cached?.childId : null;
      return id == null || id.isEmpty ? null : id;
    } catch (_) {
      return null;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _timer?.cancel();
    if (state == AppLifecycleState.resumed) {
      cubit.refresh();
      _timer = Timer.periodic(
        const Duration(seconds: 30),
        (_) => cubit.refresh(),
      );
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
    if (_profileFailed) {
      return Scaffold(
        body: Center(
          child: FilledButton(
            onPressed: _start,
            child: Text(S.of(context).limitsRetry),
          ),
        ),
      );
    }
    return BlocBuilder<IosScreenTimeCubit, IosScreenTimeState>(
      bloc: cubit,
      builder: (context, state) {
        // Opening: the phone has not answered yet. A blank page for a moment
        // instead of flashing setup at a child who is set up.
        if (!state.checked) return const Scaffold();
        // Like the Android gate, only Screen Time access is required to use
        // Safini. A limit whose app is not linked yet, or not on this phone,
        // must not lock the kid out of tasks and coins: it is a banner.
        if (!state.authorized || state.status['policy_loaded'] != true) {
          return const IosScreenTimeScreen(setup: true);
        }
        return Column(
          children: [
            if (state.syncFailed)
              Material(
                child: SafeArea(
                  bottom: false,
                  child: ListTile(
                    title: Text(S.of(context).iosScreenTimeRetry),
                    trailing: IconButton(
                      icon: const Icon(Icons.refresh),
                      onPressed: cubit.refresh,
                    ),
                  ),
                ),
              )
            else if (state.pending.isNotEmpty)
              _PendingLinksBanner(count: state.pending.length),
            Expanded(child: widget.child),
          ],
        );
      },
    );
  }
}

/// Top banner in the kid shell while a parent limit is not linked yet.
class _PendingLinksBanner extends StatelessWidget {
  const _PendingLinksBanner({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Material(
      color: AppColors.warnBg,
      child: SafeArea(
        bottom: false,
        child: InkWell(
          key: const ValueKey('ios-pending-links'),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const IosScreenTimeScreen()),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 16, 12),
            child: Row(
              children: [
                const Icon(Icons.shield_outlined, color: AppColors.warnFg),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    s.iosKidPendingBanner(count),
                    style: AppText.rowTitle.copyWith(color: AppColors.warnFg),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.warnFg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Localized copy for a native Screen Time failure, keyed on the
/// `FamilyControlsError` code the platform channel returns. Apple's own
/// `errorDescription` is English-only and written for developers, so it is
/// never rendered: App Review saw it verbatim inside the Uzbek UI on
/// 2026-09-15.
String _screenTimeError(S s, String? code) => switch (code) {
  'restricted' => s.iosScreenTimeErrorRestricted,
  'unavailable' => s.iosScreenTimeErrorUnavailable,
  'invalid_account' => s.iosScreenTimeErrorInvalidAccount,
  'canceled' => s.iosScreenTimeErrorCanceled,
  'network' => s.iosScreenTimeErrorNetwork,
  'invalid_selection' => s.iosScreenTimeErrorSelection,
  'selection_failed' => s.iosScreenTimeRetry,
  _ => s.iosScreenTimeErrorGeneric,
};

class IosScreenTimeScreen extends StatelessWidget {
  final bool setup;
  const IosScreenTimeScreen({super.key, this.setup = false});
  @override
  Widget build(BuildContext context) {
    final cubit = getIt<IosScreenTimeCubit>();
    final s = S.of(context);
    return BlocBuilder<IosScreenTimeCubit, IosScreenTimeState>(
      bloc: cubit,
      builder: (context, state) {
        final inventory = state.inventory;
        final listed = inventory?.available == true;
        return Scaffold(
          backgroundColor: AppColors.bgChild,
          appBar: AppBar(
            backgroundColor: AppColors.bgChild,
            surfaceTintColor: AppColors.bgChild,
            title: Text(s.screenTime),
            actions: [
              if (setup)
                TextButton(
                  onPressed: state.busy
                      ? null
                      : () => context.read<AuthSessionCubit>().signOut(),
                  child: Text(s.logout),
                ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                8,
                AppSpacing.gutter,
                32,
              ),
              children: [
                if (!state.authorized) ...[
                  // Still art: Fini's float never settles behind a
                  // system prompt the kid is reading.
                  Center(
                    child: Image.asset(FiniPose.kidPhone.asset, height: 150),
                  ),
                  const SizedBox(height: 16),
                  Text(s.iosScreenTimeSetup, style: AppText.title2),
                  const SizedBox(height: 10),
                  Text(s.iosScreenTimeFamily, style: AppText.bodyRegular),
                  const SizedBox(height: 10),
                  Text(s.iosScreenTimePrivacy, style: AppText.meta),
                  const SizedBox(height: 24),
                  DsPrimaryButton(
                    label: s.iosScreenTimeAllow,
                    busy: state.busy,
                    onTap: state.busy ? null : cubit.authorize,
                  ),
                ] else ...[
                  Text(s.iosKidLinkTitle, style: AppText.title2),
                  const SizedBox(height: 10),
                  Text(
                    state.rules.isEmpty
                        ? s.iosScreenTimeNoRules
                        : listed
                        ? s.iosKidLinkListed
                        : s.iosKidLinkBody,
                    style: AppText.bodyRegular,
                  ),
                  const SizedBox(height: 16),
                  if (state.rules.isNotEmpty)
                    DsGroup(
                      children: [
                        for (final rule in state.rules)
                          _RuleRow(
                            rule: rule,
                            linked: state.mapped.contains(rule['app_slug']),
                            listed: listed,
                            onTap:
                                state.busy ||
                                    listed ||
                                    state.mapped.contains(rule['app_slug'])
                                ? null
                                : () => cubit.select(
                                    rule['app_slug'] as String,
                                  ),
                          ),
                      ],
                    ),
                  if (state.rules.isNotEmpty && !listed)
                    DsFootnote(s.iosKidLinkHint),
                  if (state.errorCode != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      _screenTimeError(s, state.errorCode),
                      style: AppText.bodyRegular.copyWith(
                        color: AppColors.warnFg,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  DsPrimaryButton.secondary(
                    label: s.iosScreenTimeReport,
                    onTap: state.busy
                        ? null
                        : () async {
                            try {
                              await cubit.native.showReport({
                                'title': s.screenTime,
                                'privacy': s.iosScreenTimePrivacy,
                                'today': s.tabToday,
                                'week': s.iosScreenTimeWeek,
                                'done': s.iosScreenTimeDone,
                              });
                            } catch (_) {
                              if (context.mounted) {
                                AppSnackBar.error(
                                  context,
                                  s.iosScreenTimeRetry,
                                );
                              }
                            }
                          },
                  ),
                  // Apple's app list for the parent: development builds and
                  // EU App Store accounts only. Kept low on the page.
                  const SizedBox(height: 28),
                  Text(s.iosInventoryTitle, style: AppText.rowTitleStrong),
                  const SizedBox(height: 6),
                  if (state.inventorySyncFailed)
                    Text(s.iosScreenTimeRetry, style: AppText.meta),
                  if (listed)
                    Text(
                      s.installedAppsCount(inventory!.apps.length),
                      style: AppText.meta,
                    )
                  else ...[
                    Text(s.iosInventoryPrivacy, style: AppText.meta),
                    const SizedBox(height: 6),
                    Text(s.iosInventoryUnavailable, style: AppText.meta),
                    if (inventory?.availability == 'permission_required')
                      TextButton(
                        key: const ValueKey('ios-inventory-authorize'),
                        onPressed: state.busy ? null : cubit.authorize,
                        child: Text(s.iosInventoryAllow),
                      ),
                  ],
                ],
                const SizedBox(height: 16),
                Text(s.iosScreenTimeSyncHint, style: AppText.meta),
                if (state.syncFailed)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(s.iosScreenTimeRetry, style: AppText.meta),
                  ),
                if (!state.authorized && state.errorCode != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(_screenTimeError(s, state.errorCode)),
                  ),
                TextButton(
                  onPressed: state.busy ? null : cubit.refresh,
                  child: Text(s.iosScreenTimeSync),
                ),
                if (state.busy) const LinearProgressIndicator(),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({
    required this.rule,
    required this.linked,
    required this.listed,
    required this.onTap,
  });

  final Map<String, dynamic> rule;
  final bool linked;
  final bool listed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final name = rule['display_name'] as String? ?? '';
    return DsRow(
      title: name,
      subtitle: linked
          ? s.iosScreenTimeLinked
          : listed
          ? s.iosInventoryNotInstalled
          : s.iosScreenTimeSelect,
      leading: SafiniArtImage.emoji(
        AppData.getEmojiForApp(name),
        size: 30,
        fallback: SafiniArt.phone,
      ),
      trailing: Icon(
        linked ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
        color: linked ? AppColors.primary : AppColors.textTertiary,
      ),
      onTap: onTap,
    );
  }
}
