import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:safini/features/onboarding/first_run_tour.dart'
    show TourTargets;
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/utils/widgets/fini_scene.dart';
import 'package:safini/core/theme/app_motion.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_shadows.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/child_avatar_look.dart';
import 'package:safini/core/utils/qa_ids.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/models/domain/models/device_usage.dart';
import 'package:safini/features/models/domain/models/phone_status.dart';
import 'package:safini/features/models/presentation/widgets/app_time_list.dart';
import 'package:safini/features/models/presentation/widgets/week_bars.dart';
import 'package:safini/features/onboarding/fini.dart' show FiniPose;

/// One kid in the scope strip.
class TodayKid {
  const TodayKid({
    required this.id,
    required this.name,
    required this.color,
    this.pendingReviewCount = 0,
    this.avatar = const ChildAvatarLook(),
  });

  final String id;
  final String name;
  final Color color;

  /// Items waiting on the parent for this child (tasks plus prize asks).
  final int pendingReviewCount;
  final ChildAvatarLook avatar;
}

/// What a review is for: a task to pay for, a prize the child asked for
/// (coins already held), a wish to add to the store (SAF-190), or a child
/// asking to sign out of Safini (SAF-191).
enum TodayReviewKind { task, prize, wish, signout }

/// A submission waiting on the parent.
class TodayReview {
  const TodayReview({
    required this.id,
    required this.title,
    required this.meta,
    required this.kidName,
    required this.color,
    required this.coins,
    this.kind = TodayReviewKind.task,
    this.avatar = const ChildAvatarLook(),
  });

  final String id;
  final String title;
  final String meta;
  final String kidName;
  final Color color;
  final int coins;
  final TodayReviewKind kind;
  final ChildAvatarLook avatar;
}

/// One app row in "Where the time went": every app the child used today.
class TodayApp {
  const TodayApp({
    required this.name,
    required this.emoji,
    required this.usedMinutes,
    required this.limitMinutes,
    this.iconUrl,
    this.slug,
  });

  final String name;
  final String emoji;

  /// The rule slug a limit is saved under; null for a row that cannot take one.
  final String? slug;

  /// The child's own icon for this app; [emoji] stands in until it loads.
  final String? iconUrl;
  final int usedMinutes;
  final int limitMinutes;

  bool get isOver => limitMinutes > 0 && usedMinutes > limitMinutes;
}

/// "Last 7 days": the seven days before today, and where that time went.
class TodayWeek {
  const TodayWeek({
    required this.days,
    required this.averageMinutes,
    required this.apps,
  });

  /// Oldest first.
  final List<DayUsage> days;
  final int averageMinutes;
  final List<TodayApp> apps;
}

class ParentTodayData {
  final bool usageAvailable;
  final bool configurationAvailable;
  const ParentTodayData({
    this.usageAvailable = true,
    this.configurationAvailable = true,
    required this.kids,
    required this.selectedIndex,
    required this.kidName,
    required this.usedMinutes,
    this.deviceMinutes,
    required this.limitMinutes,
    required this.topApp,
    required this.tasksDone,
    required this.tasksTotal,
    required this.coins,
    required this.reviews,
    required this.apps,
    this.streakDays,
    this.week,
    this.quietReason,
    this.quietSince,
    this.kidIsGirl = false,
    this.remainingMinutes,
    this.nextResetAt,
  });

  final List<TodayKid> kids;
  final int selectedIndex;
  final String kidName;
  /// What the daily limit has counted: apps without a limit are not in it.
  final int usedMinutes;

  /// Every app the child had open today. Null when the phone's report is
  /// missing, and then the card shows [usedMinutes].
  final int? deviceMinutes;

  int get totalMinutes => math.max(deviceMinutes ?? 0, usedMinutes);

  final int? limitMinutes;
  final int? remainingMinutes;
  final DateTime? nextResetAt;
  final String topApp;
  final int tasksDone;
  final int tasksTotal;
  final int coins;
  final List<TodayReview> reviews;
  final List<TodayApp> apps;

  /// Why [apps] is empty, so Today says it instead of leaving a blank page.
  /// Null when the reason is not known.
  final QuietReason? quietReason;

  /// When the phone last reported in, for [QuietReason.lostContact].
  final DateTime? quietSince;

  /// Picks the verb form in the languages that need it.
  final bool kidIsGirl;

  /// Null, or no minutes in it, and the section is not shown.
  final TodayWeek? week;

  /// `current_streak_days` from the child row, which every child-bearing
  /// endpoint returns. Null only while the dashboard has not loaded yet;
  /// the cell reads "-" in that window.
  final int? streakDays;
}

/// `hm()` from the artboard script, with localised units: `2 h 10 m` in
/// English, `2 ч 10 м` in Russian, `2 s 10 d` in Uzbek.
String formatHm(S s, int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  if (h == 0) return '$m ${s.unitMinute}';
  return m == 0 ? '$h ${s.unitHour}' : '$h ${s.unitHour} $m ${s.unitMinute}';
}

/// `hmTight()`: the compact form inside the ring - `2h10`, `2ч10`, `45m`.
String formatHmTight(S s, int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  if (h == 0) return '$m${s.unitMinute}';
  return m == 0 ? '$h${s.unitHour}' : '$h${s.unitHour}${m < 10 ? '0' : ''}$m';
}

/// Parent · Today, laid out exactly as the artboard: date eyebrow and large
/// title, kid scope chips, the screen-time card, then the review and app
/// sections.
class ParentTodayView extends StatelessWidget {
  const ParentTodayView({
    super.key,
    required this.data,
    required this.onSelectKid,
    required this.onOpenSettings,
    required this.onOpenReview,
    required this.onApproveReview,
    required this.onOpenLimits,
    this.onOpenNotifications,
    this.unreadNotifications = 0,
    this.onOpenMap,
    this.onAddKid,
    this.onOpenApp,
    this.onDeclineReview,
    this.onRefresh,
    this.banner,
    this.screenTimeAction,
    this.pausedUntil,
    this.reviewKey,
  });

  final ParentTodayData data;
  final ValueChanged<int> onSelectKid;
  final VoidCallback? onAddKid;
  final VoidCallback onOpenSettings;

  /// The map button, left of the bell: where the selected child's phone is
  /// (SAF-362). No button without it.
  final VoidCallback? onOpenMap;

  /// The bell next to the gear: everything Safini sent, with an unread badge.
  /// No bell without it.
  final VoidCallback? onOpenNotifications;
  final int unreadNotifications;
  final ValueChanged<TodayReview> onOpenReview;
  final ValueChanged<TodayReview> onApproveReview;

  /// Prize asks and wishes only; a task is sent back from its review sheet.
  final ValueChanged<TodayReview>? onDeclineReview;
  final VoidCallback onOpenLimits;

  /// A tapped app row in "Where the time went" or "Last 7 days".
  final ValueChanged<TodayApp>? onOpenApp;
  final Future<void> Function()? onRefresh;

  /// Above the screen-time card: the getting-started checklist while a new
  /// family sets up. It brings its own padding, so it can collapse to nothing.
  final Widget? banner;

  /// In the corner of the screen-time card: the button that pauses the
  /// child's phone, and the same button to lift the pause.
  final Widget? screenTimeAction;

  /// HH:mm while the child's phone is paused; the card turns to night.
  final String? pausedUntil;
  final GlobalKey? reviewKey;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return DsScreen(
      onRefresh: onRefresh,
      slivers: [
        SliverToBoxAdapter(
          child: _Header(
            data: data,
            onTap: onOpenSettings,
            onOpenNotifications: onOpenNotifications,
            unreadNotifications: unreadNotifications,
            onOpenMap: onOpenMap,
          ),
        ),
        if (data.kids.isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 14),
              child: DsKidStories(
                showEveryone: false,
                everyoneLabel: s.scopeEveryone,
                addLabel: s.addShort,
                selectedId: data
                    .kids[data.selectedIndex.clamp(0, data.kids.length - 1)]
                    .id,
                kids: [
                  for (final kid in data.kids)
                    DsStoryKid(
                      id: kid.id,
                      name: kid.name,
                      color: kid.color,
                      avatar: kid.avatar,
                      hasNews: kid.pendingReviewCount > 0,
                    ),
                ],
                onSelect: (id) {
                  if (id != null) {
                    onSelectKid(data.kids.indexWhere((kid) => kid.id == id));
                  }
                },
                onAdd: onAddKid,
              ),
            ),
          ),
        if (banner != null) SliverToBoxAdapter(child: banner),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.gutter,
              14,
              AppSpacing.gutter,
              0,
            ),
            child: _ScreenTimeCard(
              data: data,
              action: screenTimeAction,
              pausedUntil: pausedUntil,
            ),
          ),
        ),
        // Shown only while something waits: an empty "all caught up" card
        // drew the eye to nothing.
        if (data.reviews.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: DsSectionHeader(
              title: s.needsYourReview,
              trailingText: s.waitingCount(data.reviews.length),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutter,
              ),
              child: KeyedSubtree(
                key: reviewKey,
                child: DsGroup(
                  horizontalPadding: 0,
                  verticalPadding: 0,
                  children: [
                    for (final review in data.reviews)
                      _ReviewRow(
                        review: review,
                        onOpen: () => onOpenReview(review),
                        onApprove: () => onApproveReview(review),
                        onDecline: onDeclineReview == null
                            ? null
                            : () => onDeclineReview!(review),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
        // iPhone keeps usage on the phone (Apple shares it only in the EU),
        // so instead of an empty report, say it is coming and what works now.
        if (!data.usageAvailable)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                24,
                AppSpacing.gutter,
                0,
              ),
              child: _IosUsageSoon(onOpenLimits: onOpenLimits),
            ),
          ),
        if (data.quietReason case final reason?
            when data.usageAvailable && data.apps.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                24,
                AppSpacing.gutter,
                0,
              ),
              child: _QuietPhone(data: data, reason: reason),
            ),
          ),
        if (data.apps.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: DsSectionHeader(title: s.whereTheTimeWent),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutter,
              ),
              child: AppTimeList(
                // A new child is a new list, collapsed again.
                key: ValueKey(data.kidName),
                apps: [
                  for (final app in data.apps)
                    AppTimeRow(
                      name: app.name,
                      iconUrl: app.iconUrl,
                      usedMinutes: app.usedMinutes,
                      limitMinutes: app.limitMinutes,
                      isOver: app.isOver,
                      onTap: _tapFor(app),
                    ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                10,
                AppSpacing.gutter,
                0,
              ),
              child: DsPrimaryButton.secondary(
                key: const ValueKey('today-all-apps'),
                label: s.allAppsButton,
                onTap: onOpenLimits,
              ),
            ),
          ),
        ],
        if (data.week case final week?
            when week.days.any((day) => day.minutes > 0)) ...[
          SliverToBoxAdapter(child: DsSectionHeader(title: s.lastSevenDays)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutter,
              ),
              child: Column(
                children: [
                  _WeekCard(week: week),
                  const SizedBox(height: 12),
                  AppTimeList(
                    key: ValueKey('week-${data.kidName}'),
                    apps: [
                      for (final app in week.apps)
                        AppTimeRow(
                          name: app.name,
                          iconUrl: app.iconUrl,
                          usedMinutes: app.usedMinutes,
                          onTap: _tapFor(app),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  VoidCallback? _tapFor(TodayApp app) {
    final open = onOpenApp;
    if (open == null || app.slug == null) return null;
    return () => open(app);
  }
}

/// A bar per day over the daily average.
class _WeekCard extends StatelessWidget {
  const _WeekCard({required this.week});

  final TodayWeek week;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return DsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.averagePerDay(formatHm(s, week.averageMinutes)),
            style: AppText.rowTitleStrong,
          ),
          const SizedBox(height: 16),
          WeekBars(days: week.days),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.data,
    required this.onTap,
    this.onOpenNotifications,
    this.unreadNotifications = 0,
    this.onOpenMap,
  });

  final ParentTodayData data;
  final VoidCallback onTap;
  final VoidCallback? onOpenNotifications;
  final int unreadNotifications;
  final VoidCallback? onOpenMap;

  static Widget _circle(Widget icon) => Container(
    width: 38,
    height: 38,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      color: AppColors.surface,
      shape: BoxShape.circle,
      boxShadow: AppShadows.hairline,
    ),
    child: icon,
  );

  @override
  Widget build(BuildContext context) {
    final settings = Semantics(
      identifier: QaIds.openSettings,
      container: true,
      child: Pressable(
        onTap: onTap,
        scale: 0.94,
        child: _circle(AppIcons.gear()),
      ),
    );
    final map = onOpenMap == null
        ? null
        : Pressable(
            key: const ValueKey('today-open-map'),
            onTap: onOpenMap,
            scale: 0.94,
            child: _circle(AppIcons.map()),
          );
    return DsLargeTitle(
      title: S.of(context).tabToday,
      trailing: onOpenNotifications == null && map == null
          ? settings
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (map != null) ...[
                  KeyedSubtree(key: TourTargets.map, child: map),
                  const SizedBox(width: 10),
                ],
                if (onOpenNotifications != null) ...[
                  Semantics(
                    identifier: QaIds.openNotifications,
                    container: true,
                    child: Pressable(
                      onTap: onOpenNotifications,
                      scale: 0.94,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _circle(AppIcons.bell()),
                          if (unreadNotifications > 0)
                            Positioned(
                              top: -3,
                              right: -3,
                              child: DsAttentionBadge(
                                count: unreadNotifications,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                settings,
              ],
            ),
    );
  }
}

class _IosUsageSoon extends StatelessWidget {
  const _IosUsageSoon({required this.onOpenLimits});

  final VoidCallback onOpenLimits;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return DsCard(
      key: const ValueKey('today-ios-usage-soon'),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/mascot/fini-point.png', height: 72),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.iosUsageSoonTitle, style: AppText.rowTitleLg),
                const SizedBox(height: 6),
                Text(s.iosUsageSoonBody, style: AppText.meta),
                const SizedBox(height: 12),
                DsPrimaryButton.secondary(
                  label: s.iosSetAppLimits,
                  onTap: onOpenLimits,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Fini in place of the app list, with the real reason there is none.
class _QuietPhone extends StatelessWidget {
  const _QuietPhone({required this.data, required this.reason});

  final ParentTodayData data;
  final QuietReason reason;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final name = data.kidName;
    final since = data.quietSince;
    final (pose, title, body) = switch (reason) {
      QuietReason.notUsed => (
        FiniPose.relax,
        data.kidIsGirl ? s.quietNotUsedGirl(name) : s.quietNotUsed(name),
        null,
      ),
      QuietReason.lostContact => (
        FiniPose.oops,
        s.quietLost(name),
        since == null
            ? s.quietLostBody
            : '${s.mapOffline(_when(context, since))}. ${s.quietLostBody}',
      ),
      QuietReason.signedOut => (
        FiniPose.oops,
        s.quietSignedOut(name),
        s.quietSignedOutBody,
      ),
      QuietReason.notConnected => (
        FiniPose.kidPhone,
        s.quietNotConnected(name),
        s.quietNotConnectedBody,
      ),
      QuietReason.noAccess => (
        FiniPose.oops,
        s.quietNoAccess(name),
        s.quietNoAccessBody,
      ),
    };
    return DsCard(
      key: ValueKey('today-quiet-${reason.name}'),
      child: Row(
        children: [
          Image.asset(pose.asset, height: 72),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.rowTitleLg),
                if (body != null) ...[
                  const SizedBox(height: 6),
                  Text(body, style: AppText.meta),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// "14:05" today, "12 Nov 14:05" before that, like the map.
  static String _when(BuildContext context, DateTime at) {
    final locale = Localizations.localeOf(context).toString();
    return DateUtils.isSameDay(at, DateTime.now())
        ? DateFormat.Hm(locale).format(at)
        : DateFormat.MMMd(locale).add_Hm().format(at);
  }
}

/// The day at a glance: everything the child did on the phone on green, with
/// Fini, then what the limit has counted of it, then tasks and coins.
class _ScreenTimeCard extends StatelessWidget {
  const _ScreenTimeCard({required this.data, this.action, this.pausedUntil});

  final ParentTodayData data;
  final Widget? action;
  final String? pausedUntil;

  /// Day turning to night and back.
  static const Duration _dusk = Duration(milliseconds: 700);

  FiniMood _mood(int? remaining) {
    if (pausedUntil != null) return FiniMood.asleep;
    return switch (data.apps.isEmpty ? data.quietReason : null) {
      QuietReason.lostContact ||
      QuietReason.signedOut ||
      QuietReason.noAccess => FiniMood.lost,
      QuietReason.notConnected => FiniMood.waiting,
      _ => remaining == 0 ? FiniMood.waiting : FiniMood.relax,
    };
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final until = pausedUntil;
    final paused = until != null;
    final known = data.usageAvailable && data.configurationAvailable;
    final limit = data.limitMinutes;
    final remaining = limit == null
        ? null
        : data.remainingMinutes ?? math.max(0, limit - data.usedMinutes);
    return DsCard(
      radius: AppRadius.feature,
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedContainer(
            duration: _dusk,
            curve: AppMotion.ease,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.topEnd,
                end: AlignmentDirectional.bottomStart,
                colors: paused
                    ? const [AppColors.primaryDeep, AppColors.ink]
                    : const [AppColors.success, AppColors.primary],
              ),
            ),
            padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 14, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          paused ? s.pauseUntil(until) : s.screenTime,
                          style: AppText.rowTitleStrong.copyWith(
                            color: AppColors.textOnPrimary,
                          ),
                        ),
                      ),
                      ?action,
                    ],
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 6, bottom: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                known ? formatHm(s, data.totalMinutes) : '—',
                                key: const ValueKey('today-screen-time'),
                                style: AppText.title1.copyWith(
                                  fontSize: 44,
                                  height: 1.1,
                                  letterSpacing: -1.2,
                                  color: AppColors.textOnPrimary,
                                  fontFeatures: AppText.tabular,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            AnimatedSize(
                              duration: _dusk,
                              curve: AppMotion.spring,
                              alignment: AlignmentDirectional.topStart,
                              child: Text(
                                paused
                                    ? s.pauseOnBody
                                    : !data.configurationAvailable
                                    ? s.budgetUnavailable
                                    : !data.usageAvailable
                                    ? s.budgetUsageUnknown
                                    : s.screenTimeAllApps,
                                style: AppText.meta.copyWith(
                                  color: AppColors.textOnPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Stands on the edge of the white half.
                    FiniScene(mood: _mood(remaining)),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (known && limit != null && remaining != null) ...[
                  _LimitLine(
                    used: data.usedMinutes,
                    limit: limit,
                    remaining: remaining,
                  ),
                  const SizedBox(height: 16),
                ],
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _Stat(
                        value:
                            '${data.tasksDone} ${s.ofTotal('${data.tasksTotal}')}',
                        label: s.statTasksDone,
                        color: AppColors.successBg,
                        valueColor: AppColors.primary,
                        leading: const Icon(
                          Icons.check_circle_rounded,
                          size: 26,
                          color: AppColors.success,
                        ),
                      ),
                      const SizedBox(width: 10),
                      _Stat(
                        value: '${data.coins}',
                        label: s.statCoins,
                        color: AppColors.coinPillBg,
                        valueColor: AppColors.coinPillFg,
                        leading: const DsCoinToken(size: 26),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "Counted toward the limit: 20 m of 1 h", the bar, and what is left.
class _LimitLine extends StatelessWidget {
  const _LimitLine({
    required this.used,
    required this.limit,
    required this.remaining,
  });

  final int used;
  final int limit;
  final int remaining;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final over = remaining == 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 8,
          children: [
            Text(s.limitCounted, style: AppText.meta),
            Text(
              '${formatHm(s, used)} ${s.ofTotal(formatHm(s, limit))}',
              style: AppText.meta.copyWith(
                color: AppColors.ink,
                fontWeight: FontWeight.w700,
                fontFeatures: AppText.tabular,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        DsProgressBar(
          progress: limit == 0 ? 1 : (used / limit).clamp(0.0, 1.0),
          height: 10,
          color: over ? AppColors.danger : AppColors.success,
        ),
        const SizedBox(height: 8),
        Text(
          over ? s.budgetNoFreeTime : s.timeLeft(formatHm(s, remaining)),
          key: const ValueKey('today-time-left'),
          style: AppText.rowTitleStrong.copyWith(
            color: over ? AppColors.danger : AppColors.primary,
          ),
        ),
      ],
    );
  }
}

/// A tinted half of the card's last row.
class _Stat extends StatelessWidget {
  const _Stat({
    required this.value,
    required this.label,
    required this.color,
    required this.valueColor,
    required this.leading,
  });

  final String value;
  final String label;
  final Color color;
  final Color valueColor;
  final Widget leading;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppRadius.control),
        ),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      value,
                      style: AppText.rowTitleLg.copyWith(
                        fontWeight: FontWeight.w700,
                        color: valueColor,
                        fontFeatures: AppText.tabular,
                      ),
                    ),
                  ),
                  Text(label, style: AppText.caption),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({
    required this.review,
    required this.onOpen,
    required this.onApprove,
    this.onDecline,
  });

  final TodayReview review;
  final VoidCallback onOpen;
  final VoidCallback onApprove;
  final VoidCallback? onDecline;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isTask = review.kind == TodayReviewKind.task;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Pressable.row(
            onTap: onOpen,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DsKidFace(
                  name: review.kidName,
                  avatar: review.avatar,
                  color: review.color,
                  size: 36,
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(review.title, style: AppText.rowTitleStrong),
                      const SizedBox(height: 3),
                      Text(review.meta, style: AppText.meta),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                // Earned coins are pine, spent coins are amber.
                if (review.kind == TodayReviewKind.signout)
                  const SizedBox.shrink()
                else if (isTask)
                  DsPill.tint(label: '+${review.coins}')
                else
                  DsPill.coins(
                    label: review.kind == TodayReviewKind.prize
                        ? '−${review.coins}'
                        : '${review.coins}',
                    leading: const DsCoinToken(size: 13),
                    height: 22,
                    fontSize: 13,
                    horizontalPadding: 9,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          Padding(
            padding: const EdgeInsets.only(left: 49),
            child: Row(
              children: [
                Expanded(
                  child: DsInlineButton(
                    label: switch (review.kind) {
                      TodayReviewKind.task => s.approve,
                      TodayReviewKind.prize => s.markGiven,
                      TodayReviewKind.wish => s.addToStore,
                      TodayReviewKind.signout => s.signoutAllow,
                    },
                    onTap: onApprove,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DsInlineButton.quiet(
                    label: isTask
                        ? s.lookCloser
                        : review.kind == TodayReviewKind.signout
                        ? s.signoutKeep
                        : s.notThisTime,
                    onTap: isTask ? onOpen : (onDecline ?? onOpen),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

