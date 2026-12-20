import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/fini/data/fini_repository.dart';
import 'package:safini/features/fini/domain/fini_models.dart';
import 'package:safini/features/fini/presentation/cubit/fini_cubit.dart';
import 'package:safini/features/fini/presentation/fini_copy.dart';
import 'package:safini/features/fini/presentation/widgets/new_app_actions.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/models/data/services/device_usage_service.dart';
import 'package:safini/features/models/domain/models/device_usage.dart';
import 'package:safini/features/models/presentation/widgets/week_bars.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart'
    show formatHm;

Future<void> openFiniActivity(BuildContext context, String childName) =>
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<FiniCubit>(),
          child: FiniActivityScreen(childName: childName),
        ),
      ),
    );

/// Everything Fini did or proposed and how it ended, newest first, with
/// Undo for 24 hours on what ran. The Sunday report card joins the top of
/// this list in SAF-278.
class FiniActivityScreen extends StatelessWidget {
  const FiniActivityScreen({super.key, required this.childName});

  final String childName;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final state = context.watch<FiniCubit>().state;
    final items = state.activity;
    final now = DateTime.now();
    bool isToday(FiniProposal p) =>
        p.createdAt.year == now.year &&
        p.createdAt.month == now.month &&
        p.createdAt.day == now.day;
    final today = items.where(isToday).toList();
    final earlier = items.where((p) => !isToday(p)).toList();
    final open = openAppSorts(items, now).toSet();

    return Scaffold(
      backgroundColor: AppColors.bgParent,
      body: Column(
        children: [
          DsNavBar(
            title: s.finiActivity,
            backLabel: s.tabFini,
            onBack: () => context.router.maybePop(),
          ),
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(
                bottom: 40 + MediaQuery.viewPaddingOf(context).bottom,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.textGutter,
                    4,
                    AppSpacing.textGutter,
                    0,
                  ),
                  child: Text(
                    s.finiActivitySub(childName),
                    style: AppText.subtitle,
                  ),
                ),
                // The week as a chart: screen time per day and the average.
                // It reads at a glance; the written report said the same in
                // three sentences.
                if (state.childId case final childId?)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.gutter,
                      16,
                      AppSpacing.gutter,
                      0,
                    ),
                    child: _WeekChart(childId: childId),
                  ),
                if (items.isEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.gutter,
                      20,
                      AppSpacing.gutter,
                      0,
                    ),
                    child: DsCard(
                      child: Text(s.finiActivityEmpty, style: AppText.body),
                    ),
                  ),
                for (final (title, list) in [
                  (s.finiDayToday, today),
                  (s.finiDayEarlier, earlier),
                ])
                  if (list.isNotEmpty) ...[
                    DsOverline(title, top: 22),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutter,
                      ),
                      child: DsGroup(
                        children: [
                          for (final item in list)
                            _Entry(
                              item: item,
                              childName: childName,
                              open: open.contains(item),
                            ),
                        ],
                      ),
                    ),
                  ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Entry extends StatelessWidget {
  const _Entry({
    required this.item,
    required this.childName,
    this.open = false,
  });

  final FiniProposal item;
  final String childName;

  /// A new app Fini sorted that the parent has not answered yet.
  final bool open;

  Future<void> _undo(BuildContext context) async {
    final s = S.of(context);
    final error = await context.read<FiniCubit>().decide(
      item,
      FiniDecision.undo,
    );
    if (!context.mounted || error == null) return;
    AppSnackBar.error(context, error.isEmpty ? s.networkError : error);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final local = MaterialLocalizations.of(context);
    final time = local.formatTimeOfDay(
      TimeOfDay.fromDateTime(item.createdAt),
      alwaysUse24HourFormat: true,
    );
    final result = finiResultLine(s, item);
    final evidence = finiEvidenceLine(item);
    return Padding(
      key: ValueKey('fini-activity-${item.id}'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 44,
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(time, style: AppText.metaSm),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  finiActivityTitle(s, item, childName: childName),
                  style: AppText.rowTitleStrong,
                ),
                if (finiReasonLine(s, item).isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(finiReasonLine(s, item), style: AppText.meta),
                ],
                if (open) ...[
                  const SizedBox(height: 10),
                  NewAppActions(proposal: item),
                ],
                if (result != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    result,
                    style: AppText.metaSm.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
                if (evidence.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.fillAlt,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DsOverlineText(s.finiWhatItLookedAt),
                        const SizedBox(height: 4),
                        Text(evidence, style: AppText.metaSm),
                        const SizedBox(height: 2),
                        Text(
                          s.finiNeverNames,
                          style: AppText.metaSm.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (item.canUndo) ...[
            const SizedBox(width: 10),
            DsInlineButton.quiet(
              key: ValueKey('fini-undo-${item.id}'),
              label: s.finiUndo,
              onTap: () => _undo(context),
            ),
          ],
        ],
      ),
    );
  }
}

/// The last seven days of screen time as bars, with the daily average.
class _WeekChart extends StatefulWidget {
  const _WeekChart({required this.childId});

  final String childId;

  @override
  State<_WeekChart> createState() => _WeekChartState();
}

class _WeekChartState extends State<_WeekChart> {
  WeekUsage? _week;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!getIt.isRegistered<DeviceUsageService>()) return;
    final now = DateTime.now();
    final today =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
    final result = await getIt<DeviceUsageService>().fetchWeek(
      widget.childId,
      today,
    );
    if (!mounted) return;
    result.fold((_) {}, (week) => setState(() => _week = week));
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final week = _week;
    if (week == null || week.days.isEmpty) return const SizedBox.shrink();
    final total = week.days.fold(0, (sum, day) => sum + day.minutes);
    final average = (total / week.days.length).round();
    return DsCard(
      key: const ValueKey('fini-week-chart'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(s.screenTime.toUpperCase(), style: AppText.overline),
          const SizedBox(height: 6),
          Text(s.averagePerDay(formatHm(s, average)), style: AppText.title3),
          const SizedBox(height: 16),
          WeekBars(days: week.days),
        ],
      ),
    );
  }
}
