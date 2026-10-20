import 'package:safini/features/child/presentation/cubit/ios_usage_sharing_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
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
      if (id != null) await cubit.start(id);
    } catch (_) {
      if (mounted) setState(() => _profileFailed = true);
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
      builder: (context, state) => state.ready
          ? Column(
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
                  ),
                Expanded(child: widget.child),
              ],
            )
          : const IosScreenTimeScreen(setup: true),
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
        return Scaffold(
          appBar: AppBar(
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
              padding: const EdgeInsets.all(24),
              children: [
                const Icon(Icons.shield_outlined, size: 48),
                const SizedBox(height: 16),
                Text(
                  s.iosScreenTimeSetup,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Text(s.iosScreenTimeFamily),
                const SizedBox(height: 12),
                Text(s.iosScreenTimePrivacy),
                const SizedBox(height: 12),
                Text(s.iosInventoryPrivacy),
                const SizedBox(height: 16),
                if (!state.authorized)
                  FilledButton(
                    onPressed: state.busy ? null : cubit.authorize,
                    child: Text(s.iosScreenTimeAllow),
                  ),
                if (state.authorized) ...[
                  Text(
                    s.iosInventoryTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (state.inventorySyncFailed) Text(s.iosScreenTimeRetry),
                  if (state.inventory?.available == true)
                    Text(s.installedAppsCount(state.inventory!.apps.length))
                  else ...[
                    Text(
                      state.inventory?.availability == 'permission_required'
                          ? s.iosInventoryPermission
                          : s.iosInventoryUnavailable,
                    ),
                    if (state.inventory?.availability == 'permission_required')
                      Text(s.iosInventoryUnavailable),
                    if (state.inventory?.availability == 'permission_required')
                      FilledButton.tonal(
                        key: const ValueKey('ios-inventory-authorize'),
                        onPressed: state.busy ? null : cubit.authorize,
                        child: Text(s.iosInventoryAllow),
                      ),
                  ],
                  if (cubit.usageSharing case final sharing?)
                    _UsageSharingControls(cubit: sharing),
                  const SizedBox(height: 12),
                  if (state.inventory?.available != true)
                    Text(s.iosScreenTimeChoose),
                  for (final rule in state.rules)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(rule['display_name'] as String),
                      subtitle: Text(
                        state.mapped.contains(rule['app_slug'])
                            ? s.iosScreenTimeLinked
                            : state.inventory?.available == true
                            ? s.iosInventoryNotInstalled
                            : s.iosScreenTimeSelect,
                      ),
                      trailing: Icon(
                        state.mapped.contains(rule['app_slug'])
                            ? Icons.check_circle_outline
                            : Icons.chevron_right,
                      ),
                      onTap:
                          state.busy ||
                              state.mapped.contains(rule['app_slug']) ||
                              state.inventory?.available == true
                          ? null
                          : () => cubit.select(rule['app_slug'] as String),
                    ),
                  if (state.rules.isEmpty) Text(s.iosScreenTimeNoRules),
                  const SizedBox(height: 12),
                  FilledButton.tonal(
                    onPressed: state.busy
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
                    child: Text(s.iosScreenTimeReport),
                  ),
                ],
                const SizedBox(height: 12),
                Text(s.iosScreenTimeSyncHint),
                if (state.syncFailed)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(s.iosScreenTimeRetry),
                  ),
                if (state.errorCode != null)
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

class _UsageSharingControls extends StatelessWidget {
  const _UsageSharingControls({required this.cubit});
  final IosUsageSharingCubit cubit;
  @override
  Widget build(BuildContext context) =>
      BlocBuilder<IosUsageSharingCubit, IosUsageSharingState>(
        bloc: cubit,
        builder: (context, state) {
          final s = S.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(s.iosUsageShareTitle),
                subtitle: Text(s.iosUsageShareBody),
                value: state.enabled,
                onChanged: state.busy && !state.enabled
                    ? null
                    : (enabled) async {
                        final accepted = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: Text(
                              enabled
                                  ? s.iosUsageShareTitle
                                  : s.iosUsageStopTitle,
                            ),
                            content: Text(
                              enabled ? s.iosUsageConsent : s.iosUsageStopBody,
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: Text(s.iosBlockConfirmNo),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: Text(
                                  enabled
                                      ? s.iosUsageShareTitle
                                      : s.iosUsageStopTitle,
                                ),
                              ),
                            ],
                          ),
                        );
                        if (accepted == true) await cubit.setEnabled(enabled);
                      },
              ),
              Text(s.iosUsageEligibility),
              if (state.updatedAt case final date?)
                Text(
                  s.iosUsageLastSync(
                    MaterialLocalizations.of(
                      context,
                    ).formatTimeOfDay(TimeOfDay.fromDateTime(date.toLocal())),
                  ),
                ),
              if (state.failed)
                Text(
                  state.availability == 'missing_data'
                      ? s.iosUsageMissingData
                      : s.iosUsageSyncFailed,
                ),
              if ((state.enabled || state.failed) && !state.busy)
                TextButton(
                  onPressed: () => cubit.refresh(force: true),
                  child: Text(s.limitsRetry),
                ),
            ],
          );
        },
      );
}
