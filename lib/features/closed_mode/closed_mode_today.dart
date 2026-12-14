import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/app_icons/app_icon_tile.dart';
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
import 'package:safini/features/parent/data/app_data.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// On Today, for the selected child: the child's asks when closed mode is on,
/// or a one-time "What's new" card when it could be. Shows nothing at all for
/// a family the mode does not apply to, so Today looks exactly as before.
/// Pull-to-refresh on Today: the hosts reload too, so a child's new asks show
/// without reopening the app.
final ValueNotifier<int> closedModeTodayRefresh = ValueNotifier(0);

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
    closedModeTodayRefresh.addListener(_reload);
  }

  void _reload() => _cubit.reload();

  @override
  void didUpdateWidget(ClosedModeTodayHost old) {
    super.didUpdateWidget(old);
    if (old.childId != widget.childId) _cubit.load(widget.childId);
  }

  @override
  void dispose() {
    closedModeTodayRefresh.removeListener(_reload);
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

/// "Asking to open": one round icon per ask, like the kid stories above. A tap
/// opens that ask's answers right below, so Today stays short until the parent
/// looks.
class ClosedModeAsksCard extends StatefulWidget {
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
  State<ClosedModeAsksCard> createState() => _ClosedModeAsksCardState();
}

class _ClosedModeAsksCardState extends State<ClosedModeAsksCard> {
  String? _open;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final open = widget.requests.where((r) => r.id == _open).firstOrNull;
    return Column(
      key: const ValueKey('closed-mode-asks'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          s.closedModeAsksSection(widget.requests.length).toUpperCase(),
          style: AppText.overline.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: AppSpacing.sm),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              for (final request in widget.requests)
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.md),
                  child: _AskBubble(
                    key: ValueKey('closed-mode-ask-${request.id}'),
                    request: request,
                    selected: request.id == _open,
                    onTap: () => setState(
                      () => _open = _open == request.id ? null : request.id,
                    ),
                  ),
                ),
            ],
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 260),
          curve: AppMotion.spring,
          alignment: Alignment.topCenter,
          child: open == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.md),
                  child: _AskCard(
                    key: ValueKey('closed-mode-ask-card-${open.id}'),
                    childName: widget.childName,
                    request: open,
                    onAnswer: (request, answer, {minutes}) {
                      setState(() => _open = null);
                      return widget.onAnswer(request, answer, minutes: minutes);
                    },
                  ),
                ),
        ),
        if (widget.fallback.enabled) ...[
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              const DsCoinToken(size: 14),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  s.closedModeFallbackShort(
                    widget.fallback.afterMinutes,
                    widget.childName,
                    s.coinCount(widget.fallback.coinCost),
                  ),
                  style: AppText.metaSm,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// One ask as a round app icon with its name, ringed while it waits.
class _AskBubble extends StatelessWidget {
  const _AskBubble({
    super.key,
    required this.request,
    required this.selected,
    required this.onTap,
  });

  final ClosedModeRequest request;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 68,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.coin,
                  width: 2.5,
                ),
              ),
              child: ClipOval(
                child: AppIconTile(
                  emoji: AppData.getEmojiForApp(request.appName),
                  iconUrl: request.iconUrl,
                  size: 52,
                  radius: 26,
                  fontSize: 24,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              request.appName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppText.metaSm.copyWith(
                color: AppColors.ink,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The answers to one ask: how long today, every day, or no.
class _AskCard extends StatelessWidget {
  const _AskCard({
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
    final asked = request.createdAt;
    final minutesAgo = asked == null
        ? 0
        : DateTime.now().difference(asked).inMinutes.clamp(0, 1440);
    Widget answer(
      String key,
      String label,
      VoidCallback onTap, {
      bool no = false,
      bool outlined = false,
    }) => _AnswerButton(
      key: ValueKey('closed-mode-answer-$key-${request.id}'),
      label: label,
      onTap: onTap,
      no: no,
      outlined: outlined,
    );
    return Container(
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
              AppIconTile(
                emoji: AppData.getEmojiForApp(request.appName),
                iconUrl: request.iconUrl,
                size: 44,
                radius: AppRadius.tile,
                fontSize: 22,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.appName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.cardTitle,
                    ),
                    Text(
                      minutesAgo < 1
                          ? s.closedModeAskedNow(childName)
                          : s.closedModeAskedAgo(
                              childName,
                              formatHm(s, minutesAgo),
                            ),
                      style: AppText.metaSm,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: answer(
                  '15',
                  formatHm(s, 15),
                  () =>
                      onAnswer(request, ClosedModeAnswer.minutes, minutes: 15),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: answer(
                  '30',
                  formatHm(s, 30),
                  () =>
                      onAnswer(request, ClosedModeAnswer.minutes, minutes: 30),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: answer(
                  'today',
                  s.closedModeForToday,
                  () => onAnswer(request, ClosedModeAnswer.today),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: answer(
                  'no',
                  s.closedModeNo,
                  () => onAnswer(request, ClosedModeAnswer.no),
                  no: true,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 2,
                child: answer(
                  'always',
                  s.closedModeAlways(formatHm(s, 60)),
                  () => onAnswer(request, ClosedModeAnswer.limit, minutes: 60),
                  outlined: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnswerButton extends StatelessWidget {
  const _AnswerButton({
    super.key,
    required this.label,
    required this.onTap,
    this.no = false,
    this.outlined = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool no;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final line = no || outlined;
    return Material(
      color: line ? AppColors.surface : AppColors.fill,
      shape: StadiumBorder(
        side: line
            ? BorderSide(
                color: no ? AppColors.dangerDeep : AppColors.divider,
                width: 1.5,
              )
            : BorderSide.none,
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 8),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppText.button.copyWith(
              fontSize: 15,
              color: no ? AppColors.dangerDeep : AppColors.ink,
            ),
          ),
        ),
      ),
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
