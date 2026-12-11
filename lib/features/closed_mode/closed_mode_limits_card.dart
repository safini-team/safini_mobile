import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/closed_mode/closed_mode.dart';
import 'package:safini/features/closed_mode/closed_mode_cubit.dart';
import 'package:safini/features/closed_mode/closed_mode_setup_screen.dart';

/// Coin prices the parent can pick for opening an app without an answer.
const List<int> closedModeFallbackCosts = [20, 50, 100, 200];

/// On Limits: the mode switch, the apps that stay open, the remembered
/// answers and the coins fallback. Absent for a child it does not apply to.
class ClosedModeLimitsCard extends StatefulWidget {
  const ClosedModeLimitsCard({
    super.key,
    required this.childId,
    required this.childName,
    this.cubit,
  });

  final String childId;
  final String childName;

  /// For tests; the app builds its own.
  final ClosedModeCubit? cubit;

  @override
  State<ClosedModeLimitsCard> createState() => _ClosedModeLimitsCardState();
}

class _ClosedModeLimitsCardState extends State<ClosedModeLimitsCard> {
  late final ClosedModeCubit _cubit =
      widget.cubit ?? ClosedModeCubit(getIt<ClosedModeApi>());

  @override
  void initState() {
    super.initState();
    _cubit.load(widget.childId);
  }

  @override
  void didUpdateWidget(ClosedModeLimitsCard old) {
    super.didUpdateWidget(old);
    if (old.childId != widget.childId) _cubit.load(widget.childId);
  }

  @override
  void dispose() {
    if (widget.cubit == null) _cubit.close();
    super.dispose();
  }

  Future<void> _turnOn() async {
    final on = await openClosedModeSetup(
      context,
      childId: widget.childId,
      childName: widget.childName,
    );
    if (on) await _cubit.reload();
  }

  Future<void> _edit() async {
    final saved = await openClosedModeSetup(
      context,
      childId: widget.childId,
      childName: widget.childName,
      editing: true,
    );
    if (saved) await _cubit.reload();
  }

  Future<void> _turnOff() async {
    final s = S.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(s.closedModeTurnOffAsk(widget.childName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(s.cancel),
          ),
          TextButton(
            key: const ValueKey('closed-mode-turn-off-confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              s.closedModeTurnOff,
              style: const TextStyle(color: AppColors.dangerDeep),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final error = await _cubit.turnOff();
    if (!mounted || error == null) return;
    DsToast.show(context, s.closedModeSaveFailed, success: false);
  }

  Future<void> _editFallback(ClosedModeFallback fallback) async {
    final s = S.of(context);
    var enabled = fallback.enabled;
    var cost = fallback.coinCost;
    final save = await showDsSheet<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheet) => SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.gutter,
              AppSpacing.md,
              AppSpacing.gutter,
              AppSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s.closedModeFallbackTitle(fallback.afterMinutes),
                  style: AppText.title4,
                ),
                const SizedBox(height: AppSpacing.md),
                DsRow(
                  title: s.closedModeFallbackOn(
                    s.coinCount(cost),
                    fallback.minutes,
                  ),
                  trailing: DsSwitch(
                    key: const ValueKey('closed-mode-fallback-switch'),
                    value: enabled,
                    onChanged: (value) => setSheet(() => enabled = value),
                  ),
                ),
                if (enabled) ...[
                  const SizedBox(height: AppSpacing.sm),
                  DsSegmentedControl(
                    labels: [for (final c in closedModeFallbackCosts) '$c'],
                    selectedIndex: closedModeFallbackCosts.indexOf(cost),
                    onChanged: (index) =>
                        setSheet(() => cost = closedModeFallbackCosts[index]),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                DsPrimaryButton(
                  key: const ValueKey('closed-mode-fallback-save'),
                  label: s.save,
                  onTap: () => Navigator.of(context).pop(true),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (save != true || !mounted) return;
    final error = await _cubit.setFallback(
      enabled: enabled,
      coinCost: cost,
      minutes: fallback.minutes,
    );
    if (!mounted || error == null) return;
    DsToast.show(context, s.closedModeSaveFailed, success: false);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<ClosedModeCubit, ClosedModeState?>(
      bloc: _cubit,
      builder: (context, state) {
        if (state == null ||
            _cubit.childId != widget.childId ||
            !(state.closed || state.offerable)) {
          return const SizedBox.shrink();
        }
        final since = state.since;
        final allowed = state.decisions
            .where((d) => d.kind != ClosedModeDecisionKind.block)
            .length;
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.gutter,
            AppSpacing.md,
            AppSpacing.gutter,
            0,
          ),
          child: Container(
            key: const ValueKey('closed-mode-limits'),
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Column(
              children: [
                DsRow(
                  leading: const Icon(
                    Icons.lock_rounded,
                    color: AppColors.primary,
                  ),
                  title: s.closedModeClosedTitle,
                  subtitle: !state.closed
                      ? s.closedModeOff
                      : since == null
                      ? null
                      : s.closedModeOnSince(
                          DateFormat.MMMd(
                            Localizations.localeOf(context).toString(),
                          ).format(since),
                        ),
                  trailing: DsSwitch(
                    key: const ValueKey('closed-mode-switch'),
                    value: state.closed,
                    onChanged: (on) => on ? _turnOn() : _turnOff(),
                  ),
                ),
                if (state.closed) ...[
                  const Divider(height: 1, color: AppColors.divider),
                  DsRow(
                    key: const ValueKey('closed-mode-essentials-row'),
                    title: s.closedModeAlwaysOpen,
                    subtitle: s.closedModeAppCount(state.essentials.length),
                    trailing: const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.chevron,
                    ),
                    onTap: _edit,
                  ),
                  const Divider(height: 1, color: AppColors.divider),
                  DsRow(
                    key: const ValueKey('closed-mode-answers-row'),
                    title: s.closedModeAnswers,
                    subtitle: s.closedModeAppCount(allowed),
                    trailing: const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.chevron,
                    ),
                    onTap: _edit,
                  ),
                  const Divider(height: 1, color: AppColors.divider),
                  DsRow(
                    key: const ValueKey('closed-mode-fallback-row'),
                    title: s.closedModeFallbackTitle(
                      state.fallback.afterMinutes,
                    ),
                    subtitle: state.fallback.enabled
                        ? s.closedModeFallbackOn(
                            s.coinCount(state.fallback.coinCost),
                            state.fallback.minutes,
                          )
                        : s.closedModeFallbackOff,
                    trailing: const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.chevron,
                    ),
                    onTap: () => _editFallback(state.fallback),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
