import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/notifications/on_push.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_motion.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/core/utils/widgets/on_app_resume.dart';
import 'package:safini/features/closed_mode/closed_mode.dart';
import 'package:safini/features/closed_mode/closed_mode_cubit.dart';
import 'package:safini/features/closed_mode/closed_mode_setup_screen.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// On Today, for the selected child: the child's asks when closed mode is on,
/// or a one-time "What's new" card when it could be. Shows nothing at all for
/// a family the mode does not apply to, so Today looks exactly as before.
class ClosedModeTodayHost extends StatefulWidget {
  const ClosedModeTodayHost({
    super.key,
    required this.childId,
    required this.childName,
    this.cubit,
  });

  final String? childId;
  final String childName;

  /// For tests; the app builds its own.
  final ClosedModeCubit? cubit;

  @override
  State<ClosedModeTodayHost> createState() => _ClosedModeTodayHostState();
}

class _ClosedModeTodayHostState extends State<ClosedModeTodayHost> {
  late final ClosedModeCubit _cubit =
      widget.cubit ??
      ClosedModeCubit(
        getIt<ClosedModeApi>(),
        preferences: getIt.isRegistered<SharedPreferences>()
            ? getIt<SharedPreferences>()
            : null,
      );

  @override
  void initState() {
    super.initState();
    _cubit.load(widget.childId);
  }

  @override
  void didUpdateWidget(ClosedModeTodayHost old) {
    super.didUpdateWidget(old);
    if (old.childId != widget.childId) _cubit.load(widget.childId);
  }

  @override
  void dispose() {
    if (widget.cubit == null) _cubit.close();
    super.dispose();
  }

  Future<void> _try(String childId) async {
    await _cubit.markIntroSeen(childId);
    if (!mounted) return;
    final on = await openClosedModeSetup(
      context,
      childId: childId,
      childName: widget.childName,
    );
    if (on) await _cubit.reload();
  }

  Future<void> _answer(
    ClosedModeRequest request,
    ClosedModeAnswer answer, {
    int? minutes,
  }) async {
    final s = S.of(context);
    final error = await _cubit.answer(request, answer, minutes: minutes);
    if (!mounted || error == null) return;
    DsToast.show(context, s.closedModeSaveFailed, success: false);
  }

  @override
  Widget build(BuildContext context) {
    return OnAppResume(
      onResume: _cubit.reload,
      child: OnPush(
        types: const {PushType.appRequests},
        onPush: (event) {
          if (event.childId == null || event.childId == _cubit.childId) {
            _cubit.reload();
          }
        },
        child: BlocBuilder<ClosedModeCubit, ClosedModeState?>(
          bloc: _cubit,
          builder: (context, state) {
            final childId = _cubit.childId;
            Widget card = const SizedBox(width: double.infinity);
            if (state != null && childId != null && childId == widget.childId) {
              if (state.closed && state.requests.isNotEmpty) {
                card = ClosedModeAsksCard(
                  childName: widget.childName,
                  requests: state.requests,
                  fallback: state.fallback,
                  onAnswer: _answer,
                );
              } else if (!state.closed &&
                  state.offerable &&
                  !_cubit.introSeen(childId)) {
                card = ClosedModeIntroCard(
                  childName: widget.childName,
                  onTry: () => _try(childId),
                  onNotNow: () => _cubit.markIntroSeen(childId),
                );
              }
            }
            return AnimatedSize(
              duration: const Duration(milliseconds: 320),
              curve: AppMotion.spring,
              alignment: Alignment.topCenter,
              child: card is SizedBox
                  ? card
                  : Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.gutter,
                        14,
                        AppSpacing.gutter,
                        0,
                      ),
                      child: card,
                    ),
            );
          },
        ),
      ),
    );
  }
}

/// "Waiting for an answer": one row per ask with quick answers.
class ClosedModeAsksCard extends StatelessWidget {
  const ClosedModeAsksCard({
    super.key,
    required this.childName,
    required this.requests,
    required this.fallback,
    required this.onAnswer,
  });

  final String childName;
  final List<ClosedModeRequest> requests;
  final ClosedModeFallback fallback;
  final Future<void> Function(
    ClosedModeRequest request,
    ClosedModeAnswer answer, {
    int? minutes,
  })
  onAnswer;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      key: const ValueKey('closed-mode-asks'),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.coin.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Image.asset('assets/mascot/fini-wave.png', height: 34),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(s.closedModeAsksTitle, style: AppText.cardTitle),
              ),
            ],
          ),
          for (final request in requests) ...[
            const SizedBox(height: AppSpacing.md),
            _AskRow(
              key: ValueKey('closed-mode-ask-${request.id}'),
              childName: childName,
              request: request,
              onAnswer: onAnswer,
            ),
          ],
          if (fallback.enabled) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              s.closedModeFallbackNote(
                s.coinCount(fallback.coinCost),
                fallback.minutes,
                childName,
                fallback.afterMinutes,
              ),
              style: AppText.metaSm,
            ),
          ],
        ],
      ),
    );
  }
}

class _AskRow extends StatelessWidget {
  const _AskRow({
    super.key,
    required this.childName,
    required this.request,
    required this.onAnswer,
  });

  final String childName;
  final ClosedModeRequest request;
  final Future<void> Function(
    ClosedModeRequest request,
    ClosedModeAnswer answer, {
    int? minutes,
  })
  onAnswer;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    Widget chip(String key, String label, VoidCallback onTap) =>
        DsInlineButton.quiet(
          key: ValueKey('closed-mode-answer-$key-${request.id}'),
          label: label,
          onTap: onTap,
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.closedModeAsksFor(request.appName, childName),
          style: AppText.rowTitleStrong,
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            chip(
              '15',
              formatHm(s, 15),
              () => onAnswer(request, ClosedModeAnswer.minutes, minutes: 15),
            ),
            chip(
              '30',
              formatHm(s, 30),
              () => onAnswer(request, ClosedModeAnswer.minutes, minutes: 30),
            ),
            chip(
              'today',
              s.closedModeForToday,
              () => onAnswer(request, ClosedModeAnswer.today),
            ),
            chip(
              'always',
              s.closedModeAlways(formatHm(s, 60)),
              () => onAnswer(request, ClosedModeAnswer.limit, minutes: 60),
            ),
            DsInlineButton(
              key: ValueKey('closed-mode-answer-no-${request.id}'),
              label: s.closedModeNo,
              background: AppColors.fill,
              foreground: AppColors.dangerDeep,
              onTap: () => onAnswer(request, ClosedModeAnswer.block),
            ),
          ],
        ),
      ],
    );
  }
}

/// The one-time card that offers the mode to a family that has never seen it.
class ClosedModeIntroCard extends StatelessWidget {
  const ClosedModeIntroCard({
    super.key,
    required this.childName,
    required this.onTry,
    required this.onNotNow,
  });

  final String childName;
  final VoidCallback onTry;
  final VoidCallback onNotNow;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      key: const ValueKey('closed-mode-intro'),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryTint,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        s.closedModeNewBadge,
                        style: AppText.micro.copyWith(
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(s.closedModeClosedTitle, style: AppText.cardTitle),
                  ],
                ),
              ),
              Image.asset('assets/mascot/fini-point.png', height: 56),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(s.closedModeNewBody(childName), style: AppText.body),
          const SizedBox(height: AppSpacing.sm),
          Text(s.closedModeNewPoints, style: AppText.metaSm),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: DsInlineButton(
                  key: const ValueKey('closed-mode-intro-try'),
                  label: s.closedModeTry,
                  onTap: onTry,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: DsInlineButton(
                  key: const ValueKey('closed-mode-intro-later'),
                  label: s.closedModeNotNow,
                  background: AppColors.surface,
                  foreground: AppColors.ink,
                  onTap: onNotNow,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
