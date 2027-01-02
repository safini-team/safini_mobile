import 'package:safini/features/closed_mode/closed_mode_today.dart';
import 'package:safini/features/pause/pause_today.dart';
import 'package:safini/features/parent/presentation/widgets/family/open_add_child.dart';
import 'package:safini/features/parent/presentation/cubit/home/home_state.dart';
import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:safini/features/location/parent_map_screen.dart';
import 'package:safini/features/location/places_today.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/home_widgets/home_widget_sync.dart';
import 'package:safini/core/home_widgets/parent_widget_refresh.dart';
import 'package:safini/core/notifications/on_push.dart';
import 'package:safini/core/notifications/push_deep_links.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/utils/child_avatar_look.dart';
import 'package:safini/features/parent/data/app_data.dart';
import 'package:safini/features/parent/domain/models/parent_tasks_response_model.dart';
import 'package:safini/features/parent/presentation/cubit/home/home_cubit.dart';
import 'package:safini/features/onboarding/getting_started_cubit.dart';
import 'package:safini/features/onboarding/getting_started_host.dart';
import 'package:safini/features/onboarding/onboarding_store.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_monitor_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_monitor_state.dart';
import 'package:safini/features/parent/presentation/cubit/parent_tasks_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_tasks_state.dart';
import 'package:safini/core/utils/widgets/on_app_resume.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';
import 'package:safini/features/parent/presentation/screens/monitor/pending_review_counts.dart';
import 'package:safini/features/parent/presentation/screens/apps/parent_limits_view.dart';
import 'package:safini/features/parent/presentation/widgets/apps/app_limit_sheet.dart';
import 'package:safini/features/parent/presentation/widgets/layout/parent_monitor_states.dart';
import 'package:safini/features/parent/presentation/widgets/tasks/review_sheet.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/core/utils/task_category.dart';
import 'package:safini/features/prizes/prize.dart';
import 'package:safini/features/prizes/prize_asks_cubit.dart';
import 'package:safini/features/prizes/widgets/prize_sheets.dart';
import 'package:safini/features/signout/signout_asks_cubit.dart';
import 'package:safini/features/signout/signout_request.dart';
import 'package:safini/features/share_win/win_banner.dart';
import 'package:safini/features/share_win/win_cubit.dart';
import 'package:safini/features/share_win/win_store.dart';
import 'package:safini/features/subscription/pro_locked_card.dart';
import 'package:safini/core/notifications/notification_inbox.dart';
import 'package:safini/features/models/domain/models/phone_status.dart';
import 'package:safini/features/parent/presentation/screens/notifications/parent_notifications_screen.dart';

/// Pull-to-refresh on Today. It takes the cubits rather than a BuildContext:
/// the monitor reload used to swap Today for its skeleton, which unmounted the
/// context the pull started from, so the tasks were never refetched and "Needs
/// your review" stayed stale until the parent opened the Tasks tab (SAF-191).
/// The cubit is shared with that tab, which loads every child, so Today does
/// too.
Future<void> refreshParentToday({
  required ParentMonitorCubit monitor,
  required PrizeAsksCubit asks,
  required ParentTasksCubit tasks,
  SignoutAsksCubit? signouts,
}) async {
  closedModeTodayRefresh.value++;
  await Future.wait([
    monitor.loadMonitorData(),
    asks.load(),
    tasks.loadAllTasks(),
    if (signouts != null) signouts.load(),
  ]);
}

/// A child asking to sign out, first in "Needs your review" whichever child is
/// selected: once the parent says yes, app limits on that phone turn off
/// (SAF-191). The code is for reading out to a child standing next to them.
List<TodayReview> signoutReviews(
  S s,
  List<SignoutRequest> asks, {
  Map<String, ChildAvatarLook> avatars = const {},
}) => [
  for (final ask in asks)
    TodayReview(
      id: ask.id,
      title: s.signoutReviewTitle(ask.childNickname ?? ''),
      meta: s.signoutReviewMeta(ask.code ?? ''),
      kidName: ask.childNickname ?? '',
      color: AppColors.kidColor(ask.childId),
      coins: 0,
      kind: TodayReviewKind.signout,
      avatar: avatars[ask.childId] ?? const ChildAvatarLook(),
    ),
];

class ParentMonitorScreen extends StatelessWidget {
  const ParentMonitorScreen({super.key, this.reviewKey});

  final GlobalKey? reviewKey;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          // A tapped weekly digest opens on the child it summarises.
          create: (context) => getIt<ParentMonitorCubit>()
            ..loadMonitorData(
              childId:
                  getIt<PushDeepLinks>()
                      .take(PushDestination.parentToday)
                      ?.childId ??
                  context.read<ParentHomeCubit>().state.selectedChildId,
            ),
        ),
        BlocProvider(create: (_) => PrizeAsksCubit(getIt<PrizeApi>())..load()),
        BlocProvider(
          create: (_) => SignoutAsksCubit(getIt<SignoutApi>())..load(),
        ),
        BlocProvider(
          create: (_) =>
              GettingStartedCubit(getIt<OnboardingStore>(), getIt<PrizeApi>()),
        ),
        BlocProvider(
          create: (_) => WinCubit(getIt<WinApi>(), getIt<WinStore>()),
        ),
        // The tasks cubit comes from the shell: a second instance here meant
        // an approval on the Tasks tab never reached this card, and the tab
        // badge never heard about one made from Today.
      ],
      child: _ParentMonitorView(reviewKey: reviewKey),
    );
  }
}

/// One limit sheet at a time: the rules load before it opens, so a second tap
/// in that gap would stack another.
bool _openingApp = false;

class _ParentMonitorView extends StatelessWidget {
  const _ParentMonitorView({this.reviewKey});

  final GlobalKey? reviewKey;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => OnAppResume(
        // Coins, streak and screen time all move while the parent is away.
        onResume: () {
          context.read<ParentMonitorCubit>().loadMonitorData();
          context.read<PrizeAsksCubit>().load();
          context.read<SignoutAsksCubit>().load();
        },
        // ...and when a push says a limit ran out or protection changed.
        child: OnPush(
          types: const {
            PushType.appLimitReached,
            PushType.screenTimeReached,
            PushType.protectionAlert,
            PushType.childConnected,
            PushType.timePurchased,
            PushType.taskCompleted,
          },
          onPush: (_) => context.read<ParentMonitorCubit>().loadMonitorData(),
          child: OnPush(
            types: const {PushType.prizeRequested, PushType.wishRequested},
            onPush: (_) => context.read<PrizeAsksCubit>().load(),
            child: OnPush(
              types: const {PushType.signoutRequested},
              onPush: (_) => context.read<SignoutAsksCubit>().load(),
              child: _TodayPushTarget(child: _buildContent(context)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ParentHomeCubit, ParentHomeState>(
          listenWhen: (previous, current) =>
              current.selectedIndex == 0 &&
              (previous.selectedIndex != 0 ||
                  previous.selectedChildId != current.selectedChildId),
          // Coming back within a few seconds keeps what is on screen;
          // resume, pushes and pull-to-refresh still always refetch.
          listener: (context, home) {
            final monitor = context.read<ParentMonitorCubit>();
            if (monitor.isFreshFor(home.selectedChildId)) return;
            monitor.loadMonitorData(childId: home.selectedChildId);
          },
        ),
        BlocListener<ParentTasksCubit, ParentTasksState>(
          // Approving pays coins and moves the streak, and both of those live
          // on the monitor's child row, not in the tasks cubit. Without this
          // the card kept showing the pre-approval balance until the parent
          // pulled to refresh.
          listenWhen: (prev, curr) =>
              curr is ParentTaskReviewed ||
              curr is ParentTaskSaved ||
              curr is ParentTaskDeleted,
          listener: (context, _) =>
              context.read<ParentMonitorCubit>().loadMonitorData(),
        ),
      ],
      child: BlocBuilder<ParentMonitorCubit, ParentMonitorState>(
        builder: (context, state) {
          if (state is ParentMonitorNoChild) {
            return const ParentTodayEmpty();
          }
          if (state is! ParentMonitorLoaded) {
            return const ParentTodaySkeleton();
          }

          final asks = context.watch<PrizeAsksCubit>().state;
          final signouts = context.watch<SignoutAsksCubit>().state;
          return BlocBuilder<ParentTasksCubit, ParentTasksState>(
            builder: (context, tasksState) {
              final data = _buildData(context, state, tasksState, asks, signouts);
              _feedHomeWidget(context, state, data);
              final child = state.selectedChild;
              // The map needs a Maps key per platform (SAF-362); a build
              // without one opens "Map unavailable".
              final openMap =
                  (defaultTargetPlatform == TargetPlatform.android ||
                          defaultTargetPlatform == TargetPlatform.iOS) &&
                      child != null
                  ? () => _openMap(
                        context,
                        child.id,
                        child.nickname,
                        child.avatarLook.characterId,
                      )
                  : null;
              return PauseTodayHost(
                childId: child?.id,
                childName: child?.nickname ?? '',
                builder: (context, pausedUntil, pauseButton) => ParentTodayView(
              pausedUntil: pausedUntil,
              screenTimeAction: pauseButton,
              reviewKey: reviewKey,
              data: data,
              onSelectKid: (index) => context
                  .read<ParentHomeCubit>()
                  .selectChild(state.children[index].id),
              onAddKid: () => openAddChild(context),
              onOpenSettings: () =>
                  context.router.push(const NamedRoute('parentSettings')),
              onOpenNotifications: () => openParentNotifications(context),
              onOpenMap: openMap,
              unreadNotifications: context
                  .watch<NotificationInboxCubit>()
                  .state
                  .unread,
              onOpenLimits: () => context.read<ParentHomeCubit>().selectTab(2),
              onOpenApp: (app) => _openAppLimit(context, state, app),
              onOpenReview: (review) => switch (review.kind) {
                TodayReviewKind.task => _openReview(context, review.id),
                // Both answers are on the card itself.
                TodayReviewKind.signout => null,
                _ => _openAsk(context, asks, review.id),
              },
              onApproveReview: (review) => switch (review.kind) {
                TodayReviewKind.task =>
                  context.read<ParentTasksCubit>().reviewTask(
                    review.id,
                    approve: true,
                  ),
                TodayReviewKind.signout => _answerSignout(
                  context,
                  signouts,
                  review.id,
                  approve: true,
                ),
                _ => _answerAsk(context, asks, review.id, approve: true),
              },
              onDeclineReview: (review) =>
                  review.kind == TodayReviewKind.signout
                  ? _answerSignout(context, signouts, review.id, approve: false)
                  : _answerAsk(context, asks, review.id, approve: false),
              banner: state.screenTime.proLocked
                  ? ProLockedCard(
                      childName: state.selectedChild?.nickname ?? '',
                    )
                  : Column(
                      children: [
                        GettingStartedHost(
                          familyId: context
                              .watch<ParentFamilyCubit>()
                              .state
                              .family
                              ?.id,
                          children: state.children,
                          selectedChildId: state.selectedChild?.id,
                          hasTask:
                              _loadedOf(tasksState)?.tasks.isNotEmpty ?? false,
                          hasLimit:
                              state.appLimits.isNotEmpty ||
                              (state.screenTime.limitMinutes ?? 0) > 0,
                        ),
                        PlacesTodayHost(
                          childId: child?.id,
                          childName: child?.nickname ?? '',
                          connected: (child?.claimedByUserId ?? '').isNotEmpty,
                          onOpenMap: openMap,
                        ),
                        ClosedModeTodayHost(
                          childId: state.selectedChild?.id,
                          childName: state.selectedChild?.nickname ?? '',
                        ),
                        WinBannerHost(
                          childId: state.selectedChild?.id,
                          childName: state.selectedChild?.nickname ?? '',
                          streakDays: state.selectedChild?.currentStreakDays,
                          coins: state.selectedChild?.coinsBalance,
                        ),
                      ],
                    ),
              onRefresh: () => refreshParentToday(
                monitor: context.read<ParentMonitorCubit>(),
                asks: context.read<PrizeAsksCubit>(),
                tasks: context.read<ParentTasksCubit>(),
                signouts: context.read<SignoutAsksCubit>(),
              ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _openMap(
    BuildContext context,
    String childId,
    String childName,
    String? characterId,
  ) async {
    await openParentMap(
      context,
      childId: childId,
      childName: childName,
      characterId: characterId,
      timezone: context.read<ParentFamilyCubit>().state.family?.timezone,
    );
    // A place added there closes its card on Today.
    closedModeTodayRefresh.value++;
  }

  /// The parent's home-screen widget shows the child on Today. Deduplicated
  /// inside, so a rebuild with the same numbers writes nothing.
  void _feedHomeWidget(
    BuildContext context,
    ParentMonitorLoaded state,
    ParentTodayData data,
  ) {
    final child = state.selectedChild;
    if (child == null || data.kids.isEmpty) return;
    final kid = data.kids[data.selectedIndex.clamp(0, data.kids.length - 1)];
    unawaited(
      HomeWidgetSync.saveLanguage(Localizations.localeOf(context).languageCode),
    );
    unawaited(
      HomeWidgetSync.saveParentDay(
        childId: child.id,
        name: child.nickname,
        pending: kid.pendingReviewCount,
        usedMinutes: HomeWidgetSync.widgetMinutes(
          limitMinutes: data.limitMinutes,
          budgetUsed: data.usedMinutes,
          deviceTotal: state.deviceUsage?.totalMinutes,
        ),
        limitMinutes: data.limitMinutes,
        streak: data.streakDays ?? 0,
        todayDone: data.tasksDone > 0,
      ),
    );
    // Keeps the widget current while the app is closed.
    unawaited(ParentWidgetRefresh.schedule());
  }

  /// The same sheet the Limits tab opens, over Today. An app with a limit opens
  /// its settings; one without opens its last 7 days under "Add a limit". A
  /// draft rule is saved only when the parent saves it.
  Future<void> _openAppLimit(
    BuildContext context,
    ParentMonitorLoaded state,
    TodayApp app,
  ) async {
    final slug = app.slug;
    final child = state.selectedChild;
    if (slug == null || child == null || _openingApp) return;
    _openingApp = true;
    final cubit = getIt<ParentAppsCubit>();
    try {
      await cubit.loadAppLimits(childId: child.id);
      if (!context.mounted) return;
      final rule = cubit.ruleForSlug(slug);
      // A week row's minutes are the whole week; the sheet measures today.
      final today =
          state.deviceUsage?.apps
              .where((usage) => usage.appSlug == slug)
              .firstOrNull
              ?.usedMinutes ??
          rule?.usedMinutes ??
          0;
      await showAppLimitSheet(
        context,
        cubit: cubit,
        childName: child.nickname,
        isNew: rule == null,
        // No limit yet: open on the app's week, under "Add a limit".
        startEditing: rule != null && (rule.isLimited || rule.isBlocked),
        week: state.screenTime.usageAvailable
            ? state.weekUsage?.daysFor(slug)
            : null,
        app: rule == null
            ? LimitsApp(
                slug: slug,
                name: app.name,
                emoji: app.emoji,
                usedMinutes: today,
                limitMinutes: 60,
                isLimited: false,
                canRedeem: true,
                iconUrl: app.iconUrl,
              )
            : LimitsApp(
                slug: rule.appSlug,
                name: rule.displayName.isEmpty ? app.name : rule.displayName,
                emoji: app.emoji,
                usedMinutes: today,
                limitMinutes: rule.dailyLimitMinutes,
                isBlocked: rule.isBlocked,
                isLimited: rule.isLimited,
                canRedeem: rule.canRedeem,
                redeemCoinCost: rule.redeemCoinCost,
                redeemRewardMinutes: rule.redeemRewardMinutes,
                iconUrl: rule.iconUrl ?? app.iconUrl,
              ),
      );
      // A new or changed limit moves the red bars on this screen.
      if (context.mounted) {
        context.read<ParentMonitorCubit>().loadMonitorData();
      }
    } finally {
      _openingApp = false;
      await cubit.close();
    }
  }

  void _openReview(BuildContext context, String taskId) {
    final cubit = context.read<ParentTasksCubit>();
    final task = _loadedOf(cubit.state)?.tasks.firstWhere(
      (t) => t.id == taskId,
      orElse: () => const ParentTaskInstanceModel(id: '', status: ''),
    );
    if (task == null || task.id.isEmpty) return;
    showReviewSheet(context, cubit: cubit, task: task);
  }

  Future<void> _openAsk(
    BuildContext context,
    List<PrizeRequest> asks,
    String id,
  ) async {
    final ask = asks.where((a) => a.id == id).firstOrNull;
    if (ask == null) return;
    final answer = await showPrizeAnswerSheet(context, request: ask);
    if (answer == null || !context.mounted) return;
    await _answerAsk(
      context,
      asks,
      id,
      approve: answer.approve,
      coinCost: answer.coins,
    );
  }

  Future<void> _answerAsk(
    BuildContext context,
    List<PrizeRequest> asks,
    String id, {
    required bool approve,
    int? coinCost,
  }) async {
    final ask = asks.where((a) => a.id == id).firstOrNull;
    if (ask == null) return;
    final s = S.of(context);
    final monitor = context.read<ParentMonitorCubit>();
    final error = await context.read<PrizeAsksCubit>().answer(
      ask,
      approve: approve,
      coinCost: coinCost,
    );
    if (!context.mounted) return;
    if (error != null) {
      AppSnackBar.error(context, error.isEmpty ? s.networkError : error);
      return;
    }
    // A decline puts coins back on the child's balance card.
    if (!approve) monitor.loadMonitorData();
  }

  Future<void> _answerSignout(
    BuildContext context,
    List<SignoutRequest> asks,
    String id, {
    required bool approve,
  }) async {
    final ask = asks.where((a) => a.id == id).firstOrNull;
    if (ask == null) return;
    final s = S.of(context);
    final error = await context.read<SignoutAsksCubit>().answer(
      ask,
      approve: approve,
    );
    if (!context.mounted || error == null) return;
    AppSnackBar.error(context, error.isEmpty ? s.networkError : error);
  }

  static ParentTasksLoaded? _loadedOf(ParentTasksState state) =>
      switch (state) {
        ParentTasksLoaded() => state,
        ParentTaskSaving() => state.base,
        ParentTaskSaved() => state.base,
        ParentTaskDeleting() => state.base,
        ParentTaskDeleted() => state.base,
        ParentTaskReviewing() => state.base,
        ParentTaskReviewed() => state.base,
        ParentTaskActionError() => state.base,
        _ => null,
      };

  ParentTodayData _buildData(
    BuildContext context,
    ParentMonitorLoaded state,
    ParentTasksState tasksState,
    List<PrizeRequest> asks,
    List<SignoutRequest> signouts,
  ) {
    final child = state.selectedChild;
    final tasks = _loadedOf(tasksState);

    final ruleApps = state.appLimits.map((limit) {
      final name = (limit['name'] ?? '').toString();
      return TodayApp(
        name: name,
        emoji: AppData.getEmojiForApp(name),
        usedMinutes: (limit['used'] as int?) ?? 0,
        limitMinutes: (limit['limit'] as int?) ?? 0,
        iconUrl: limit['icon'] as String?,
        slug: limit['slug'] as String?,
      );
    }).toList()..sort((a, b) => b.usedMinutes.compareTo(a.usedMinutes));

    // Every app the child opened, not only the ones with a rule. The rule rows
    // stand in when the device-usage request failed.
    final device = state.deviceUsage;
    final apps = device == null
        ? ruleApps.where((app) => app.usedMinutes > 0).toList()
        : [
            for (final app in device.apps)
              TodayApp(
                name: app.displayName,
                emoji: AppData.getEmojiForApp(app.displayName),
                usedMinutes: app.usedMinutes,
                limitMinutes: app.hasRule && app.isLimited && !app.isBlocked
                    ? app.dailyLimitMinutes ?? 0
                    : 0,
                iconUrl: app.iconUrl,
                slug: app.appSlug,
              ),
          ];

    // The list covers the whole family, so the card takes the selected
    // child's share of it rather than labelling someone else's task with
    // this child's name.
    final childTasks = (tasks?.tasks ?? const <ParentTaskInstanceModel>[])
        .where(
          (task) => child == null || (task.childId ?? child.id) == child.id,
        )
        .toList();

    final avatars = {for (final kid in state.children) kid.id: kid.avatarLook};
    final reviews = childTasks
        .where((task) => task.isPendingApproval)
        .map(
          (task) => TodayReview(
            id: task.id,
            title: task.displayTitle,
            meta: [
              child?.nickname ?? '',
              taskCategoryLabel(S.of(context), task.category),
            ].where((part) => part.isNotEmpty).join(' · '),
            kidName: child?.nickname ?? '',
            color: AppColors.kidColor(child?.id ?? child?.nickname),
            coins: task.rewardCoins ?? 0,
            avatar: child?.avatarLook ?? const ChildAvatarLook(),
          ),
        )
        .toList();
    final s = S.of(context);
    for (final ask in asks) {
      if (child != null && ask.childId != child.id) continue;
      final name = ask.childNickname ?? child?.nickname ?? '';
      reviews.add(
        TodayReview(
          id: ask.id,
          title: ask.title,
          meta: [
            name,
            ask.isWish ? s.wishLabel : s.prizeLabel,
          ].where((part) => part.isNotEmpty).join(' · '),
          kidName: name,
          color: AppColors.kidColor(ask.childId),
          coins: ask.coinCost,
          kind: ask.isWish ? TodayReviewKind.wish : TodayReviewKind.prize,
          avatar:
              avatars[ask.childId] ??
              child?.avatarLook ??
              const ChildAvatarLook(),
        ),
      );
    }
    reviews.insertAll(0, signoutReviews(s, signouts, avatars: avatars));

    return ParentTodayData(
      usageAvailable: state.screenTime.usageAvailable,
      configurationAvailable: state.screenTime.configurationAvailable != false,
      kids: [
        for (final kid in state.children)
          TodayKid(
            id: kid.id,
            name: kid.nickname,
            color: AppColors.kidColor(kid.id),
            avatar: kid.avatarLook,
            pendingReviewCount: pendingReviewCountForChild(
              childId: kid.id,
              tasks: tasks?.tasks ?? const [],
              asks: asks,
            ),
          ),
      ],
      selectedIndex: state.selectedIndex,
      kidName: child?.nickname ?? '',
      usedMinutes: state.screenTime.usedMinutes,
      deviceMinutes: device?.totalMinutes,
      limitMinutes: state.screenTime.limitMinutes,
      remainingMinutes: state.screenTime.remainingMinutes,
      nextResetAt: state.screenTime.nextResetAt,
      topApp: apps.isEmpty || apps.first.usedMinutes == 0
          ? ''
          : apps.first.name,
      tasksDone: childTasks.where((task) => task.isCompleted).length,
      tasksTotal: childTasks.length,
      coins: child?.coinsBalance ?? 0,
      streakDays: child?.currentStreakDays,
      reviews: reviews,
      apps: state.screenTime.usageAvailable ? apps : [],
      // With no usage answer, "not used today" would be a guess.
      quietReason: switch (state.phoneStatus?.reason(DateTime.now())) {
        QuietReason.notUsed when device == null => null,
        final reason => reason,
      },
      quietSince: state.phoneStatus?.lastSeenAt,
      kidIsGirl: child?.gender?.toLowerCase() == 'girl',
      week: switch (state.weekUsage) {
        final week? when state.screenTime.usageAvailable => TodayWeek(
          days: week.days,
          averageMinutes: week.averageMinutes,
          apps: [
            for (final app in week.apps)
              TodayApp(
                name: app.displayName,
                emoji: AppData.getEmojiForApp(app.displayName),
                usedMinutes: app.usedMinutes,
                limitMinutes: 0,
                iconUrl: app.iconUrl,
                slug: app.appSlug,
              ),
          ],
        ),
        _ => null,
      },
    );
  }
}

/// Switches Today to the child a digest tapped while the tab is open is about.
class _TodayPushTarget extends StatefulWidget {
  const _TodayPushTarget({required this.child});

  final Widget child;

  @override
  State<_TodayPushTarget> createState() => _TodayPushTargetState();
}

class _TodayPushTargetState extends State<_TodayPushTarget> {
  StreamSubscription<PushTarget>? _deepLinks;

  @override
  void initState() {
    super.initState();
    _deepLinks = getIt<PushDeepLinks>().stream
        .where((target) => target.destination == PushDestination.parentToday)
        .listen((_) {
          final target = getIt<PushDeepLinks>().take(
            PushDestination.parentToday,
          );
          if (target != null && mounted) {
            context.read<ParentHomeCubit>().selectChild(target.childId);
          }
        });
  }

  @override
  void dispose() {
    _deepLinks?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
