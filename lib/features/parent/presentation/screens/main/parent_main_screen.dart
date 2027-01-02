import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/app/locale_cubit.dart';
import 'package:auto_route/auto_route.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/utils/widgets/ds/app_icons.dart';
import 'package:safini/core/utils/qa_ids.dart';
import 'package:safini/core/utils/widgets/ds/ds_tab_bar.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/subscription/free_limit.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/notifications/push_deep_links.dart';
import 'package:safini/core/notifications/push_shell.dart';
import 'package:safini/core/code_push/code_push_info.dart';
import 'package:safini/features/interview/interview_offer.dart';
import 'package:safini/features/interview/interview_offer_screen.dart';
import 'package:safini/features/location/parent_map_screen.dart';
import 'package:safini/features/parent/presentation/cubit/app_lock/parent_app_lock_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/core/notifications/push_service.dart';
import 'package:safini/core/notifications/notification_inbox.dart';
import 'package:dio/dio.dart';
import 'package:safini/features/parent/presentation/cubit/home/home_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/home/home_state.dart';
import 'package:safini/features/fini/presentation/cubit/fini_inbox_cubit.dart';
import 'package:safini/features/fini/presentation/fini_tab.dart';
import 'package:safini/features/parent/presentation/cubit/family_usage_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_tasks_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_tasks_state.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_monitor_screen.dart';
import 'package:safini/features/parent/presentation/screens/tasks/parent_tasks_screen.dart';
import 'package:safini/features/parent/presentation/screens/apps/parent_apps_screen.dart';
import 'package:safini/features/parent/presentation/screens/family/parent_family_screen.dart';
import 'package:safini/features/onboarding/first_run_tour.dart';
import 'package:safini/core/translation/generated/l10n.dart';

class ParentMainScreen extends StatefulWidget {
  const ParentMainScreen({super.key});

  /// Which tab a tapped push opens.
  static int? tabFor(PushDestination destination) => switch (destination) {
    PushDestination.parentToday => 0,
    PushDestination.parentTasks => 1,
    PushDestination.parentLimits => 2,
    PushDestination.parentFini => ParentTab.fini,
    PushDestination.parentFamily ||
    PushDestination.parentPairChild ||
    PushDestination.parentAddChild => ParentTab.family,
    // The form opens over Today; see _startInterview.
    PushDestination.parentInterview => 0,
    // The child's map opens over Today; see _startMapTaps.
    PushDestination.parentMap => 0,
    _ => null,
  };

  @override
  State<ParentMainScreen> createState() => _ParentMainScreenState();
}

class _ParentMainScreenState extends State<ParentMainScreen>
    with WidgetsBindingObserver {
  late final PushShell _push = PushShell(
    tabFor: ParentMainScreen.tabFor,
    selectTab: (index) => _home.selectTab(index),
    // The Family tab only needs to be shown; it refreshes on its own.
    consumedHere: const {PushDestination.parentFamily},
  );
  // The bell on Today: its badge follows every push and every return.
  late final NotificationInboxCubit _inbox = NotificationInboxCubit(
    NotificationInboxService(getIt<Dio>()),
  );
  StreamSubscription<PushEvent>? _pushEvents;
  StreamSubscription<PushTarget>? _interviewTaps;
  bool _interviewOpen = false;
  StreamSubscription<PushTarget>? _mapTaps;
  bool _mapOpen = false;
  late final ParentHomeCubit _home = ParentHomeCubit(
    initialIndex: _push.initialTab(0),
    initialChildId: getIt<PushDeepLinks>().pending?.childId,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _push.attach();
    unawaited(_inbox.refreshCount());
    _startInterview();
    _startMapTaps();
    if (getIt.isRegistered<PushService>()) {
      _pushEvents = getIt<PushService>().events.listen(
        (_) => _inbox.refreshCount(),
      );
    }
    // Reads this family's plan and picks up App Store renewals and purchases
    // that were left unfinished.
    getIt<ProCubit>().start();
    _freeLimits = FreeLimitAlerts.instance.stream.listen(_onFreeLimit);
  }

  /// The day-3 interview offer (a month of Pro for a call). A tapped push or
  /// bell row opens the form; otherwise the server says on launch whether to
  /// show it, which is also how a parent the push missed still sees it.
  void _startInterview() {
    final links = getIt<PushDeepLinks>();
    _interviewTaps = links.stream
        .where((target) => target.destination == PushDestination.parentInterview)
        .listen((_) {
          links.take(PushDestination.parentInterview);
          _openInterview();
        });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (links.take(PushDestination.parentInterview) != null) {
        return _openInterview();
      }
      try {
        final offer = await InterviewOfferService(getIt<Dio>()).fetch();
        if (offer.show) await _openInterview(offer: offer);
      } catch (_) {}
    });
  }

  Future<void> _openInterview({InterviewOffer? offer}) async {
    if (_interviewOpen || !mounted) return;
    _interviewOpen = true;
    await openInterviewOffer(context, offer: offer);
    _interviewOpen = false;
  }

  /// "Ali arrived: School" (SAF-362): a tap opens that child's map over Today.
  void _startMapTaps() {
    final links = getIt<PushDeepLinks>();
    _mapTaps = links.stream
        .where((target) => target.destination == PushDestination.parentMap)
        .listen((_) => _openMap(links.take(PushDestination.parentMap)));
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _openMap(links.take(PushDestination.parentMap)),
    );
  }

  Future<void> _openMap(PushTarget? target) async {
    final childId = target?.childId;
    if (childId == null || _mapOpen || !mounted) return;
    final family = getIt.isRegistered<ParentFamilyCubit>()
        ? getIt<ParentFamilyCubit>().state.family
        : null;
    final children = family?.children ?? const [];
    final child = children.where((c) => c.id == childId).firstOrNull;
    _mapOpen = true;
    _home.selectChild(childId);
    await openParentMap(
      context,
      childId: childId,
      childName: child?.nickname ?? '',
      characterId: child?.avatarLook.characterId,
      timezone: family?.timezone,
    );
    _mapOpen = false;
  }

  StreamSubscription<FreeLimit>? _freeLimits;
  bool _freeLimitShown = false;

  /// A free-plan limit from any screen, even one pushed over this one. A
  /// task for several children can hit it once per child; one sheet is
  /// enough.
  Future<void> _onFreeLimit(FreeLimit limit) async {
    if (!mounted || _freeLimitShown) return;
    _freeLimitShown = true;
    await showFreeLimitSheet(
      context,
      limit,
      canBuy: getIt<ProCubit>().canSell,
    );
    _freeLimitShown = false;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Registers on first build and again whenever the app language changes,
    // because that is the language the next push is written in.
    _push.register(Localizations.localeOf(context).languageCode);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _push.resumed();
      unawaited(_inbox.refreshCount());
      unawaited(CodePushInfo.downloadIfNewer());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _freeLimits?.cancel();
    _push.dispose();
    _pushEvents?.cancel();
    _interviewTaps?.cancel();
    _mapTaps?.cancel();
    _inbox.close();
    _home.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _home),
        BlocProvider.value(value: _inbox),
        BlocProvider(create: (_) => getIt<ParentCubit>()..loadProfile()),
        // Hoisted so the Tasks tab and its badge read the same list.
        BlocProvider(create: (_) => getIt<ParentTasksCubit>()..loadAllTasks()),
        // Fini: each child's usage, and the tab badge.
        BlocProvider(create: (_) => getIt<FamilyUsageCubit>()),
        BlocProvider(create: (_) => getIt<FiniInboxCubit>()..refresh()),
      ],
      child: BlocListener<AuthSessionCubit, AuthSessionState>(
        listener: (context, state) {
          // A parent who signs out lands on the onboarding (SAF-306).
          if (state.status == AuthSessionStatus.unauthenticated) {
            context.router.replaceAll([const NamedRoute('intro')]);
          }
        },
        child: const _ParentMainView(),
      ),
    );
  }
}

class _ParentMainView extends StatefulWidget {
  const _ParentMainView();

  @override
  State<_ParentMainView> createState() => _ParentMainViewState();
}

class _ParentMainViewState extends State<_ParentMainView> {
  final _tabBarKey = GlobalKey();
  final _reviewKey = GlobalKey();

  /// The red tab badge counts everything waiting on the parent, across kids.
  static int _reviewCount(ParentTasksState state) {
    final loaded = switch (state) {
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
    return loaded?.pendingApproval.length ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ParentHomeCubit, ParentHomeState>(
      builder: (context, state) {
        final s = S.of(context);
        final cubit = context.read<ParentHomeCubit>();

        return BlocBuilder<ParentTasksCubit, ParentTasksState>(
          builder: (context, tasksState) {
            return BlocBuilder<LocaleCubit, Locale?>(
              builder: (context, _) {
                // One list feeds both the bar and the tour, so the tour's
                // spotlight always matches the number of tabs.
                final tabs = [
                  DsTabItem(
                    label: s.tabToday,
                    semanticsId: QaIds.navToday,
                    builder: (color) => AppIcons.tabHome(color: color),
                  ),
                  DsTabItem(
                    label: s.tabTasks,
                    semanticsId: QaIds.navTasks,
                    builder: (color) => AppIcons.tabTasksParent(color: color),
                    badge: _reviewCount(tasksState),
                  ),
                  DsTabItem(
                    label: s.tabLimits,
                    semanticsId: QaIds.navLimits,
                    builder: (color) => AppIcons.tabLimits(color: color),
                  ),
                  DsTabItem(
                    label: s.tabFini,
                    semanticsId: QaIds.navFini,
                    builder: (color) => AppIcons.tabFini(color: color),
                    badge: context.watch<FiniInboxCubit>().state.total,
                  ),
                  DsTabItem(
                    label: s.tabFamily,
                    semanticsId: QaIds.navFamily,
                    builder: (color) => AppIcons.tabFamily(color: color),
                  ),
                ];
                final covered = context.select<ParentAppLockCubit, bool>(
                  (lock) => lock.state.blocksParent,
                );
                return FirstRunTour(
                  role: TourRole.parent,
                  userId: context.read<AuthSessionCubit>().state.userId,
                  selectedTab: state.selectedIndex,
                  onSelectTab: cubit.selectTab,
                  onOpenGifts: cubit.openPrizes,
                  tabBarKey: _tabBarKey,
                  tabCount: tabs.length,
                  reviewKey: _reviewKey,
                  child: Scaffold(
                    backgroundColor: AppColors.bgParent,
                    extendBody: true,
                    body: IndexedStack(
                      index: state.selectedIndex,
                      children: [
                        // Nothing moves on a hidden tab or under the PIN.
                        for (final (index, screen) in [
                          ParentMonitorScreen(reviewKey: _reviewKey),
                          const ParentTasksScreen(),
                          const ParentAppsScreen(),
                          const FiniTab(),
                          const ParentFamilyScreen(),
                        ].indexed)
                          TickerMode(
                            enabled: index == state.selectedIndex && !covered,
                            child: screen,
                          ),
                      ],
                    ),
                    bottomNavigationBar: KeyedSubtree(
                      key: _tabBarKey,
                      child: DsTabBar(
                        currentIndex: state.selectedIndex,
                        onTap: cubit.selectTab,
                        items: tabs,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
