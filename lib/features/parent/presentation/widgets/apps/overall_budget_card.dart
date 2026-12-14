import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart'
    show formatHm, formatHmTight;

const int _budgetStepMinutes = 30;
const int _maximumBudgetMinutes = 1440;

/// The compact Today presentation: progress first, then one clear status.
class OverallBudgetSummary extends StatelessWidget {
  const OverallBudgetSummary({
    super.key,
    required this.limitMinutes,
    required this.usedMinutes,
    required this.remainingMinutes,
    required this.usageAvailable,
    required this.topApp,
    this.configurationAvailable = true,
    this.nextResetAt,
  });

  final int? limitMinutes;
  final int usedMinutes;
  final int? remainingMinutes;
  final bool usageAvailable;
  final bool configurationAvailable;
  final String topApp;
  final DateTime? nextResetAt;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    if (!configurationAvailable) {
      return Text(s.budgetUnavailable, style: AppText.meta);
    }

    final hasLimit = limitMinutes != null;
    final limit = limitMinutes ?? 0;
    final remaining = remainingMinutes ?? (limit - usedMinutes).clamp(0, limit);
    final progress = !hasLimit
        ? 0.0
        : limit == 0
        ? 1.0
        : (usedMinutes / limit).clamp(0.0, 1.0);
    final reset = nextResetAt;
    final resetLabel = reset == null
        ? null
        : DateFormat.Hm(
            Localizations.localeOf(context).toLanguageTag(),
          ).format(reset.toLocal());

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        DsProgressRing(
          progress: progress,
          size: 112,
          radius: 46,
          strokeWidth: 11,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                usageAvailable ? formatHmTight(s, usedMinutes) : '—',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: AppColors.ink,
                  fontFeatures: AppText.tabular,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                hasLimit ? s.ofTotal(formatHmTight(s, limit)) : s.noLimitLabel,
                style: AppText.micro,
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(s.screenTime.toUpperCase(), style: AppText.overline),
              const SizedBox(height: 7),
              Text(
                !usageAvailable
                    ? s.budgetUsageUnknown
                    : !hasLimit
                    ? s.noDailyLimit
                    : remaining == 0
                    ? s.budgetNoFreeTime
                    : s.timeLeft(formatHm(s, remaining)),
                style: AppText.headline.copyWith(fontSize: 17, height: 1.28),
              ),
              const SizedBox(height: 5),
              if (topApp.isNotEmpty)
                Text(s.mostOfItIn(topApp), style: AppText.meta),
              if (hasLimit && remaining == 0 && resetLabel != null) ...[
                const SizedBox(height: 5),
                Text(s.budgetPausedUntil(resetLabel), style: AppText.meta),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// The Limits control follows the iOS card pattern: value, stepper, progress.
/// An absent budget stays visibly unlimited. The first increase creates a
/// thirty-minute budget through the API.
class OverallBudgetCard extends StatefulWidget {
  const OverallBudgetCard({
    super.key,
    required this.limitMinutes,
    required this.usedMinutes,
    required this.remainingMinutes,
    required this.usageAvailable,
    this.configurationAvailable = true,
    this.nextResetAt,
    this.onSave,
  });

  final int? limitMinutes;
  final int usedMinutes;
  final int? remainingMinutes;
  final bool usageAvailable;
  final bool configurationAvailable;
  final DateTime? nextResetAt;
  final Future<String?> Function(int?)? onSave;

  @override
  State<OverallBudgetCard> createState() => _OverallBudgetCardState();
}

class _OverallBudgetCardState extends State<OverallBudgetCard> {
  bool _saving = false;
  String? _error;
  int? _displayLimit;

  int get _limit => _displayLimit ?? 0;

  @override
  void initState() {
    super.initState();
    _displayLimit = widget.limitMinutes;
  }

  @override
  void didUpdateWidget(covariant OverallBudgetCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.limitMinutes != oldWidget.limitMinutes) {
      _displayLimit = widget.limitMinutes;
    }
  }

  Future<void> _change(int delta) async {
    final save = widget.onSave;
    if (save == null || _saving) return;
    final next = (_limit + delta).clamp(0, _maximumBudgetMinutes);
    if (next == _limit && widget.limitMinutes != null) return;

    setState(() {
      _saving = true;
      _error = null;
    });
    final error = await save(next);
    if (!mounted) return;
    setState(() {
      _saving = false;
      _error = error;
      if (error == null) _displayLimit = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    if (!widget.configurationAvailable) {
      return DsCard(child: Text(s.budgetUnavailable, style: AppText.meta));
    }

    final limit = _limit;
    final hasLimit = _displayLimit != null;
    final remaining =
        widget.remainingMinutes ?? (limit - widget.usedMinutes).clamp(0, limit);
    final progress = limit == 0
        ? 1.0
        : (widget.usedMinutes / limit).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DsCard.deep(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.budgetCardTitle.toUpperCase(),
                          style: AppText.overline.copyWith(
                            color: const Color(0xA6FFFFFF),
                          ),
                        ),
                        const SizedBox(height: 8),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 180),
                          child: Text(
                            hasLimit ? formatHm(s, limit) : s.noDailyLimit,
                            key: ValueKey(_displayLimit),
                            style: AppText.title2.copyWith(
                              fontSize: hasLimit ? 34 : 24,
                              letterSpacing: -0.8,
                              color: AppColors.textOnPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          s.budgetCardHint,
                          style: AppText.meta.copyWith(
                            color: const Color(0xC7FFFFFF),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Opacity(
                    opacity: _saving ? 0.55 : 1,
                    child: DsStepper.onDeep(
                      onLess: _saving || limit == 0
                          ? null
                          : () => _change(-_budgetStepMinutes),
                      onMore: _saving || limit == _maximumBudgetMinutes
                          ? null
                          : () => _change(_budgetStepMinutes),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (widget.usageAvailable) ...[
                if (hasLimit)
                  DsProgressBar(
                    progress: progress,
                    height: 8,
                    trackColor: const Color(0x29FFFFFF),
                    color: AppColors.primaryPale,
                  ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        s.timeUsed(formatHm(s, widget.usedMinutes)),
                        style: AppText.meta.copyWith(
                          color: const Color(0xC7FFFFFF),
                        ),
                      ),
                    ),
                    if (hasLimit)
                      Text(
                        s.timeLeft(formatHm(s, remaining)),
                        style: AppText.meta.copyWith(
                          color: const Color(0xC7FFFFFF),
                        ),
                      ),
                  ],
                ),
              ] else
                Text(
                  s.budgetUsageUnknown,
                  style: AppText.meta.copyWith(color: const Color(0xC7FFFFFF)),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Semantics(
          button: true,
          child: Pressable(
            onTap: () => _showDailyLimitInfo(context),
            scale: 0.98,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 9),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    size: 19,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      s.howDailyLimitWorks,
                      style: AppText.chip.copyWith(color: AppColors.primary),
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 21,
                    color: AppColors.textTertiary,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              _error!,
              style: AppText.meta.copyWith(color: AppColors.danger),
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _showDailyLimitInfo(BuildContext context) {
    return showDsSheet<void>(
      context: context,
      builder: (sheetContext) {
        final s = S.of(sheetContext);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(s.howDailyLimitWorks, style: AppText.title3),
            const SizedBox(height: 18),
            _LimitInfoRow(
              icon: Icons.apps_rounded,
              text: s.dailyLimitSharedMeaning,
            ),
            const SizedBox(height: 14),
            _LimitInfoRow(
              icon: Icons.timer_outlined,
              text: s.dailyLimitAppRuleMeaning,
            ),
            const SizedBox(height: 14),
            _LimitInfoRow(
              icon: Icons.phone_iphone_rounded,
              text: s.dailyLimitAvailableMeaning,
            ),
            const SizedBox(height: 22),
            DsPrimaryButton.secondary(
              label: s.close,
              onTap: () => Navigator.of(sheetContext).pop(),
            ),
          ],
        );
      },
    );
  }
}

class _LimitInfoRow extends StatelessWidget {
  const _LimitInfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.primaryTint,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: AppColors.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(text, style: AppText.meta.copyWith(height: 1.35)),
          ),
        ),
      ],
    );
  }
}
