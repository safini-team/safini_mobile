import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/notifications/on_push.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/core/utils/widgets/on_app_resume.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/child/presentation/cubit/child_time_cubit.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/home/home_cubit.dart';
import 'package:safini/features/child/presentation/cubit/home/home_state.dart';
import 'package:safini/features/child/presentation/cubit/profile_cubit.dart';
import 'package:safini/features/child/presentation/cubit/quest_cubit.dart';
import 'package:safini/features/child/presentation/cubit/quest_model.dart';
import 'package:safini/features/child/presentation/cubit/quest_state.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_cubit.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_model.dart';
import 'package:safini/features/child/presentation/cubit/reward_store_state.dart';
import 'package:safini/features/child/presentation/screens/home/child_today_view.dart';
import 'package:safini/features/child/presentation/widgets/kid_usage_section.dart';
import 'package:safini/features/child/presentation/widgets/dialogs/task_detail_dialog.dart';
import 'package:safini/features/parent/domain/models/child_app_usage_model.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart'
    show formatHm;

/// Localized greeting based on the current time of day.
String childGreeting(S s) {
  final hour = DateTime.now().hour;
  if (hour >= 5 && hour < 12) return s.goodMorning;
  if (hour >= 12 && hour < 17) return s.goodAfternoon;
  if (hour >= 17 && hour < 21) return s.goodEvening;
  return s.goodNight;
}

/// How many rewards Today previews before "See all".
const int todayGiftLimit = 6;

/// The rewards Today previews from the Store: the parent's gifts first, then
/// avatar items the child can still buy, each cheapest first. Nothing until
/// the store has loaded, and nothing when it failed, so Today never shows a
/// half state.
List<TodayGift> todayGifts(RewardStoreState store, int coins) {
  if (store.hasLoadError) return const [];
  final gifts = [
    for (final prize in store.prizes)
      TodayGift(
        id: prize.id,
        name: prize.title,
        emoji: prize.displayEmoji,
        cost: prize.coinCost,
        coins: coins,
        isWaiting: prize.isWaiting,
      ),
  ]..sort((a, b) => a.cost.compareTo(b.cost));
  final avatar = [
    // Owned, worn, free and level-locked items have nothing to buy.
    for (final item in store.avatarItems)
      if (item.cost case final cost?
          when cost > 0 && !item.isLocked && !item.isEquipped)
        TodayGift(
          id: item.id,
          name: item.name,
          emoji: item.emoji,
          cost: cost,
          coins: coins,
          isAvatarItem: true,
          characterId: item.slot == 'character' ? item.id : null,
        ),
  ]..sort((a, b) => a.cost.compareTo(b.cost));
  return [
    ...gifts,
    ...avatar.where((item) => item.name.isNotEmpty),
  ].take(todayGiftLimit).toList();
}

class ChildHomeScreen extends StatelessWidget {
  const ChildHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<QuestCubit>()),
        BlocProvider(create: (_) => getIt<ChildTimeCubit>()..load()),
      ],
      // Reload when the Today tab becomes active so submissions made on the
      // Tasks tab (a separate cubit) show up here, and again whenever the app
      // comes back: the parent approves and the block screen spends coins
      // while this app is in the background.
      child: Builder(
        builder: (context) => BlocListener<ChildHomeCubit, ChildHomeState>(
          listenWhen: (prev, curr) =>
              prev.selectedIndex != curr.selectedIndex &&
              curr.selectedIndex == 0,
          listener: (ctx, _) => _refresh(ctx),
          child: OnAppResume(
            onResume: () => _refresh(context),
            // An approval pays coins and moves the streak while Today is
            // on screen; the banner and the balance must agree.
            child: OnPush(
              types: const {
                PushType.taskApproved,
                PushType.taskRejected,
                PushType.tasksAssigned,
                PushType.streakReminder,
                PushType.finiTimeGranted,
                PushType.finiTimeDeclined,
                PushType.appTimeLow,
                PushType.screenTimeLow,
                PushType.dailyTasks,
              },
              onPush: (_) => _refresh(context),
              child: const _ChildTodayScreen(),
            ),
          ),
        ),
      ),
    );
  }

  /// Tasks, wallet and store together: the coin balance shown on Today, Store
  /// and Me is one shared cubit, and reloading only the tasks left it stale.
  static void _refresh(BuildContext context) {
    context.read<QuestCubit>().loadQuests();
    context.read<ChildTimeCubit>().load();
    context.read<ProfileCubit>().loadProfile();
    context.read<RewardStoreCubit>().loadStore();
  }
}

class _ChildTodayScreen extends StatelessWidget {
  const _ChildTodayScreen();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocBuilder<QuestCubit, QuestState>(
      builder: (context, quests) {
        if (quests.isLoading && quests.quests.isEmpty) {
          return const _TodaySkeleton();
        }

        final coins = context.watch<CoinsCubit>().state;
        final profile = context.watch<ProfileCubit>().state;
        final store = context.watch<RewardStoreCubit>().state;
        final time = context.watch<ChildTimeCubit>().state;

        final open = quests.quests
            .where((q) => !q.isCompleted && !q.isSubmitted)
            .toList();
        final next = open.firstOrNull;

        return ChildTodayView(
          data: ChildTodayData(
            greeting: childGreeting(s),
            name: quests.childNickname ?? profile.name,
            coins: coins,
            questsDone: quests.completedCount,
            questsTotal: quests.totalCount,
            questsAwaitingReview: quests.quests.where((q) => q.isSubmitted).length,
            openCoins: open.fold(0, (sum, q) => sum + q.coins),
            streakDays: profile.dayStreak > 0 ? profile.dayStreak : null,
            holdToComplete: true,
            next: next == null ? null : _toTodayQuest(next, s),
            more: [
              for (final quest in open.skip(1).take(2))
                _toTodayQuest(quest, s),
            ],
            characterId: profile.characterId,
            faceEmoji: profile.equippedFaceEmoji,
            accessoryEmoji: profile.equippedBadgeEmoji.isEmpty
                ? null
                : profile.equippedBadgeEmoji,
            avatarColor: AppColors.avatarPalette[1],
            level: profile.level,
            teaser: _teaser(store, coins, s),
            gifts: todayGifts(store, coins),
            usageApps: kidAppUsage(
              usage: time.usage,
              rules: time.limits?.apps ?? const [],
            ),
            usageMinutes: time.usage?.totalMinutes ?? 0,
            budget: _budget(time.limits),
            usageAvailable:
                time.limits?.screenTime.usageAvailable ??
                time.usage?.usageAvailable ??
                true,
            loadFailed: quests.loadFailed,
            fini: time.fini,
            askingForTime: time.asking,
          ),
          onAskForTime: (pool) async {
            final error = await context.read<ChildTimeCubit>().askForTime(
              pool.goalId,
            );
            if (!context.mounted || error == null) return;
            AppSnackBar.error(context, error.isEmpty ? s.networkError : error);
          },
          onOpenStore: () => context.read<ChildHomeCubit>().selectTab(2),
          onOpenGifts: () => _openGifts(context, store),
          onOpenGift: (gift) {
            context.read<ChildHomeCubit>().selectTab(2);
            context.read<RewardStoreCubit>().openItem(
              gift.isAvatarItem ? StoreTab.avatarItems : StoreTab.prizes,
              gift.id,
            );
          },
          onOpenTasks: () => context.read<ChildHomeCubit>().selectTab(1),
          onOpenProfile: () => context.read<ChildHomeCubit>().selectTab(3),
          onOpenQuest: (quest) => _openQuest(context, quests, quest.id),
          onSendQuest: (quest) => _send(context, quests, quest.id, s),
          onRefresh: () async {
            final cubit = context.read<QuestCubit>();
            final profile = context.read<ProfileCubit>();
            final store = context.read<RewardStoreCubit>();
            final time = context.read<ChildTimeCubit>();
            await Future.wait([
              cubit.loadQuests(),
              time.load(),
              profile.loadProfile(),
              store.loadStore(),
            ]);
          },
        );
      },
    );
  }

  /// "See all" under the rewards strip: the Store on Gifts when the parent
  /// has added any, else on Avatar, the strip's other source.
  void _openGifts(BuildContext context, RewardStoreState store) {
    context.read<ChildHomeCubit>().selectTab(2);
    context.read<RewardStoreCubit>().selectTab(
      store.prizes.isNotEmpty ? StoreTab.prizes : StoreTab.avatarItems,
    );
  }

  KidBudget? _budget(ChildAppUsageSnapshot? limits) {
    final screenTime = limits?.screenTime;
    final limit = screenTime?.limitMinutes;
    if (screenTime == null || limit == null) return null;
    return KidBudget(
      limitMinutes: limit,
      usedMinutes: screenTime.usedMinutes,
      remainingMinutes:
          screenTime.remainingMinutes ??
          (limit - screenTime.usedMinutes).clamp(0, limit),
      usageAvailable: screenTime.usageAvailable,
      nextResetAt: screenTime.nextResetAt,
    );
  }

  TodayQuest _toTodayQuest(QuestModel quest, S s) => TodayQuest(
    id: quest.id,
    title: quest.title,
    meta: quest.localizedSubtitle(s),
    emoji: quest.emoji ?? '⭐',
    coins: quest.coins,
    needsPhoto: quest.needsPhoto,
  );

  /// The cheapest app time the child cannot afford yet, for "Buy more time".
  /// Avatar items are left out so the heading stays true. Nothing to show once
  /// everything is within reach.
  TodayTeaser? _teaser(RewardStoreState store, int coins, S s) {
    final candidates = <({String name, String emoji, int cost})>[
      // Only what the parent actually sells: a rule can carry a price with
      // redemption switched off.
      for (final item in store.appTimeItems)
        if (item.isEnabled && item.minutes > 0)
          (
            name: '${item.title} · +${formatHm(s, item.minutes)}',
            emoji: '⏱️',
            cost: item.cost,
          ),
    ]..sort((a, b) => a.cost.compareTo(b.cost));

    final target = candidates.where((c) => c.cost > coins).firstOrNull;
    if (target == null) return null;
    return TodayTeaser(
      name: target.name,
      emoji: target.emoji,
      cost: target.cost,
      coins: coins,
    );
  }

  void _openQuest(BuildContext context, QuestState state, String questId) {
    final quest = state.quests.where((q) => q.id == questId).firstOrNull;
    if (quest == null) return;
    final cubit = context.read<QuestCubit>();
    TaskDetailDialog.show(
      context,
      quest,
      onSubmit: quest.isCompleted || quest.isSubmitted
          ? null
          : (note, imageObjectKey) => cubit.submitQuest(
              quest.id,
              note: note,
              imageObjectKey: imageObjectKey,
            ),
      onUploadPhoto: (path) => cubit.uploadPhoto(quest.id, path),
    );
  }

  /// The card sends a task straight off Today. A task the parent asked photo
  /// proof for cannot be sent that way - it opens the sheet that collects the
  /// photo, which is the same rule the sheet itself enforces.
  Future<void> _send(
    BuildContext context,
    QuestState state,
    String questId,
    S s,
  ) async {
    final quest = state.quests.where((q) => q.id == questId).firstOrNull;
    if (quest == null) return;
    if (quest.needsPhoto) {
      _openQuest(context, state, questId);
      return;
    }
    final cubit = context.read<QuestCubit>();
    final error = await cubit.submitQuest(questId);
    if (!context.mounted) return;
    if (error != null) {
      AppSnackBar.error(context, error);
      return;
    }
    AppSnackBar.success(context, s.taskSubmittedForReview);
  }
}

class _TodaySkeleton extends StatelessWidget {
  const _TodaySkeleton();

  @override
  Widget build(BuildContext context) {
    return DsScreen(
      background: AppColors.bgChild,
      animateEntrance: false,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.textGutter,
              6,
              AppSpacing.textGutter,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 120,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.fillPressed,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(height: 26),
                Container(
                  height: 152,
                  decoration: BoxDecoration(
                    color: AppColors.fillPressed,
                    borderRadius: BorderRadius.circular(AppRadius.hero),
                  ),
                ),
                const SizedBox(height: 32),
                Container(
                  height: 190,
                  decoration: BoxDecoration(
                    color: AppColors.fillPressed,
                    borderRadius: BorderRadius.circular(AppRadius.feature),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
