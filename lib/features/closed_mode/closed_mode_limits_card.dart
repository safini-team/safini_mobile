import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

  Future<void> _edit({bool answers = false}) async {
    final saved = await openClosedModeSetup(
      context,
      childId: widget.childId,
      childName: widget.childName,
      editing: true,
      editAnswers: answers,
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
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primaryTint,
                        borderRadius: BorderRadius.circular(AppRadius.tile),
                      ),
                      child: const Icon(
                        Icons.verified_user_rounded,
                        color: AppColors.primary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.closedModeClosedTitle,
                            style: AppText.cardTitle,
                          ),
                          Text(
                            state.closed
                                ? s.closedModeSubtitle
                                : s.closedModeOff,
                            style: AppText.metaSm,
                          ),
                        ],
                      ),
                    ),
                    DsSwitch(
                      key: const ValueKey('closed-mode-switch'),
                      value: state.closed,
                      onChanged: (on) => on ? _turnOn() : _turnOff(),
                    ),
                  ],
                ),
                if (state.closed) ...[
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: _Tile(
                          key: const ValueKey('closed-mode-essentials-row'),
                          value: '${state.essentials.length}',
                          label: s.closedModeTileOpen,
                          onTap: _edit,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _Tile(
                          key: const ValueKey('closed-mode-answers-row'),
                          value: '$allowed',
                          label: s.closedModeTileAllowed,
                          onTap: () => _edit(answers: true),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _Tile(
                          key: const ValueKey('closed-mode-fallback-row'),
                          value: state.fallback.enabled
                              ? '${state.fallback.coinCost}'
                              : '—',
                          coin: state.fallback.enabled,
                          label: s.closedModeTileNoAnswer,
                          onTap: () => _editFallback(state.fallback),
                        ),
                      ),
                    ],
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

/// A number the parent can tap to change: always open, allowed, coins.
class _Tile extends StatelessWidget {
  const _Tile({
    super.key,
    required this.value,
    required this.label,
    required this.onTap,
    this.coin = false,
  });

  final String value;
  final String label;
  final VoidCallback onTap;
  final bool coin;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.bgParent,
      borderRadius: BorderRadius.circular(AppRadius.tile),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.tile),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (coin) ...[
                    const DsCoinToken(size: 16),
                    const SizedBox(width: 4),
                  ],
                  Expanded(
                    child: Text(
                      value,
                      maxLines: 1,
                      style: AppText.title3.copyWith(color: AppColors.ink),
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.chevron,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.metaSm,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
