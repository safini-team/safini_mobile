// Dev-only harness for checking the redesigned screens against the Claude
// Design artboards without going through the login gate.
//
//   flutter run -t lib/design_preview.dart
//
// Every screen here is fed the artboard's own sample data (the `state` object
// in Safini.dc.html), so what renders should match the design pixel for pixel.
// Not part of the shipped app - `main.dart` never imports it.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:safini/features/fini/onboarding/fini_onboarding_page.dart';
import 'package:safini/features/fini/onboarding/fini_onboarding_cubit.dart';
import 'package:safini/features/fini/onboarding/fini_onboarding.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/design_preview_data.dart';
import 'package:safini/features/child/presentation/cubit/app_block_state.dart';
import 'package:safini/features/child/presentation/screens/home/child_today_view.dart';
import 'package:safini/features/fini/domain/fini_models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/features/subscription/pro_locked_card.dart';
import 'package:safini/features/interview/interview_offer.dart';
import 'package:safini/features/interview/interview_offer_screen.dart';
import 'package:safini/core/notifications/notification_inbox.dart';
import 'package:safini/features/parent/presentation/screens/notifications/parent_notifications_screen.dart';
import 'package:safini/features/fini/demo/fini_demo.dart';
import 'package:safini/features/fini/demo/fini_demo_repository.dart';
import 'package:safini/features/fini/kid/kid_ask_card.dart';
import 'package:safini/features/fini/presentation/widgets/report_card.dart';
import 'package:safini/features/fini/kid/kid_window_card.dart';
import 'package:safini/features/fini/presentation/screens/fini_goal_screen.dart'
    show FiniGoalScreen;
import 'package:safini/features/fini/presentation/cubit/fini_cubit.dart';
import 'package:safini/features/fini/presentation/screens/fini_home_screen.dart'
    show FiniNeedsYouCard, FiniNewAppCard;
import 'package:safini/features/fini/presentation/widgets/new_app_actions.dart'
    show openAppSorts;
import 'package:safini/features/fini/presentation/widgets/fini_check_panel.dart';
import 'package:safini/features/fini/kid/kid_fini.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/features/child/presentation/screens/profile/child_me_view.dart';
import 'package:safini/features/child/presentation/screens/store/child_store_view.dart';
import 'package:safini/features/child/presentation/screens/tasks/child_tasks_view.dart';
import 'package:safini/features/intro/trial_flow_page.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/onboarding/getting_started_card.dart';
import 'package:safini/features/onboarding/getting_started_cubit.dart';
import 'package:safini/features/onboarding/kid_hello.dart';
import 'package:safini/features/onboarding/kid_setup.dart';
import 'package:safini/features/onboarding/pairing_connected.dart';
import 'package:safini/features/parent/presentation/screens/apps/parent_limits_view.dart';
import 'package:safini/features/parent/presentation/screens/family/parent_family_view.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';
import 'package:safini/features/parent/presentation/screens/tasks/parent_tasks_view.dart';
import 'package:safini/features/subscription/family_plan.dart';
import 'package:safini/features/subscription/free_limit.dart';
import 'package:safini/features/subscription/paywall_config.dart';
import 'package:safini/features/subscription/paywall_screen.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:safini/features/subscription/pro_store.dart';

void main() => runApp(const DesignPreviewApp());

/// `--dart-define=PREVIEW=<entry label>` opens that one entry full screen,
/// with no gallery chrome, in `PREVIEW_LOCALE`: for unattended screenshots.
const _only = String.fromEnvironment('PREVIEW');
const _onlyLocale = String.fromEnvironment('PREVIEW_LOCALE', defaultValue: 'en');

class DesignPreviewApp extends StatefulWidget {
  const DesignPreviewApp({super.key});

  @override
  State<DesignPreviewApp> createState() => _DesignPreviewAppState();
}

class _DesignPreviewAppState extends State<DesignPreviewApp> {
  Locale _locale = const Locale(_onlyLocale);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Safini design preview',
      theme: AppTheme.light,
      locale: _locale,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: _only.isNotEmpty
          ? Builder(
              builder: (context) {
                final entry = _GalleryState._entries.firstWhere(
                  (entry) => entry.label == _only,
                );
                return Scaffold(
                  backgroundColor: entry.background,
                  body: entry.builder(context),
                );
              },
            )
          : _Gallery(
        locale: _locale,
        onCycleLocale: () => setState(() {
          const order = [
            'ru',
            'en',
            'ky',
            'uz',
            'kk',
            'tr',
            'es',
            'pt',
            'de',
            'fr',
            'id',
            'ar',
          ];
          final next =
              order[(order.indexOf(_locale.languageCode) + 1) % order.length];
          _locale = Locale(next);
        }),
      ),
    );
  }
}

/// The task sheet's "Let Fini check" switch, on and off.
class _FiniCheckPreview extends StatelessWidget {
  const _FiniCheckPreview();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.gutter,
          16,
          AppSpacing.gutter,
          32,
        ),
        children: [
          FiniCheckPanel(check: const FiniCheck(on: true), onChanged: (_) {}),
          const SizedBox(height: 16),
          FiniCheckPanel(check: const FiniCheck(), onChanged: (_) {}),
        ],
      ),
    );
  }
}

/// The kid's "Ask a parent for 15 min" card in each state (SAF-275).
class _KidAskPreview extends StatelessWidget {
  const _KidAskPreview();

  static const _games = KidPool(
    goalId: 'g',
    intent: GoalIntent.games,
    limitMinutes: 100,
    planMinutes: 100,
    usedMinutes: 100,
    timeUp: true,
    apps: ['Roblox', 'Brawl Stars', 'Minecraft'],
  );

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    KidFini answered(KidAskState state, [String? parent]) => KidFini(
      pools: const [_games],
      ask: KidAsk(id: 'a', goalId: 'g', state: state, parentName: parent),
    );
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.gutter,
          8,
          AppSpacing.gutter,
          32,
        ),
        children: [
          DsSectionHeader(title: s.myUsageToday, top: 8),
          for (final fini in [
            const KidFini(pools: [_games], canAsk: true),
            answered(KidAskState.pending),
            answered(
              KidAskState.granted,
              Localizations.localeOf(context).languageCode == 'ru'
                  ? 'Мама'
                  : 'Mom',
            ),
            answered(KidAskState.declined),
          ]) ...[
            KidAskCard(fini: fini, onAsk: (_) {}),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

/// Opens the free-plan sheet over an empty parent screen.
class _FreeLimitPreview extends StatefulWidget {
  const _FreeLimitPreview({required this.canBuy});

  final bool canBuy;

  @override
  State<_FreeLimitPreview> createState() => _FreeLimitPreviewState();
}

class _FreeLimitPreviewState extends State<_FreeLimitPreview> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      showFreeLimitSheet(
        context,
        FreeLimit.children,
        canBuy: widget.canBuy,
      );
    });
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

class _Entry {
  const _Entry(this.label, this.background, this.builder);

  final String label;
  final Color background;
  final WidgetBuilder builder;
}

class _Gallery extends StatefulWidget {
  const _Gallery({required this.locale, required this.onCycleLocale});

  final Locale locale;
  final VoidCallback onCycleLocale;

  @override
  State<_Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<_Gallery> {
  int _index = 0;
  bool _switcherOpen = false;

  static final List<_Entry> _entries = [
    _Entry(
      'Fini onboarding · trial (Android)',
      AppColors.bgParent,
      (context) => BlocProvider(
        create: (_) => FiniOnboardingCubit(
          repo: FiniDemoRepository(FiniDemoState.androidChildWithUsage),
          createChild: ({required name, required age, gender}) async => 'c1',
          resume: FiniOnboarding(
            step: OnboardingStep.trial,
            childId: 'c1',
            name: Localizations.localeOf(context).languageCode == 'ru'
                ? 'Аня'
                : 'Mark',
          ),
        ),
        child: FiniOnboardingFlow(onDone: () {}, onLeave: () {}),
      ),
    ),
    _Entry(
      'Safini Pro · paywall',
      AppColors.bgParent,
      (context) => PaywallScreen(cubit: _PreviewPro.free),
    ),
    _Entry(
      'Safini Pro · from the free limit',
      AppColors.bgParent,
      (context) => PaywallScreen(
        cubit: _PreviewPro.free,
        placement: ProPlacement.freeLimit,
      ),
    ),
    _Entry(
      'Safini Pro · active',
      AppColors.bgParent,
      (context) => PaywallScreen(cubit: _PreviewPro.active),
    ),
    _Entry(
      'Safini Pro · paid by another parent',
      AppColors.bgParent,
      (context) => PaywallScreen(cubit: _PreviewPro.otherParent),
    ),
    _Entry(
      'Safini Pro · Android',
      AppColors.bgParent,
      (context) => PaywallScreen(cubit: _PreviewPro.android),
    ),
    _Entry(
      'Onboarding paywall · Android',
      AppColors.bgParent,
      (context) => TrialFlowPage(
        cubit: ProCubit(
          api: _PreviewPlans(FamilyPlan.free),
          currentUserId: () => _previewParent,
        ),
        today: DateTime(2026, 10, 27),
      ),
    ),
    _Entry(
      'Paywall gift · closed paywall',
      AppColors.bgParent,
      (context) => PaywallGift(
        days: 14,
        busy: false,
        onTake: () {},
        onBack: () {},
        onSkip: () {},
      ),
    ),
    _Entry(
      'Free limit · iPhone',
      AppColors.bgParent,
      (context) => const _FreeLimitPreview(canBuy: true),
    ),
    _Entry(
      'Free limit · Android',
      AppColors.bgParent,
      (context) => const _FreeLimitPreview(canBuy: false),
    ),
    _Entry(
      'Parent Today',
      AppColors.bgParent,
      (context) => ParentTodayView(
        data: SampleData.parentToday,
        onSelectKid: (_) {},
        onOpenSettings: () {},
        onOpenNotifications: () {},
        unreadNotifications: 2,
        onOpenReview: (_) {},
        onApproveReview: (_) {},
        onOpenLimits: () {},
      ),
    ),
    _Entry(
      'Parent Today · Pro locked',
      AppColors.bgParent,
      (context) => ParentTodayView(
        data: SampleData.parentToday,
        onSelectKid: (_) {},
        onOpenSettings: () {},
        onOpenReview: (_) {},
        onApproveReview: (_) {},
        onOpenLimits: () {},
        banner: ProLockedCard(
          childName: Localizations.localeOf(context).languageCode == 'ru'
              ? 'Аня'
              : 'Mark',
        ),
      ),
    ),
    _Entry(
      'Parent notifications',
      AppColors.bgParent,
      (context) => BlocProvider(
        create: (_) => NotificationInboxCubit(_PreviewInbox()),
        child: ParentNotificationsScreen(now: _PreviewInbox.now),
      ),
    ),
    _Entry(
      'Interview offer',
      AppColors.bgParent,
      (context) => InterviewOfferScreen(
        offer: InterviewOffer(
          name: Localizations.localeOf(context).languageCode == 'ru'
              ? 'Анна'
              : 'Sarah',
        ),
        service: _PreviewInterview(),
      ),
    ),
    _Entry(
      'Interview offer · Pro',
      AppColors.bgParent,
      (context) => InterviewOfferScreen(
        offer: const InterviewOffer(hasPro: true),
        service: _PreviewInterview(),
      ),
    ),
    _Entry(
      'Parent Tasks',
      AppColors.bgParent,
      (context) => ParentTasksView(
        data: SampleData.parentTasks(S.of(context)),
        onSelectScope: (_) {},
        onSelectLane: (_) {},
        onOpenTask: (_) {},
        onNewTask: () {},
      ),
    ),
    _Entry(
      'Parent Tasks · Fini',
      AppColors.bgParent,
      (context) => ParentTasksView(
        data: SampleData.parentTasksFini(S.of(context)),
        onSelectScope: (_) {},
        onSelectLane: (_) {},
        onOpenTask: (_) {},
        onNewTask: () {},
      ),
    ),
    _Entry(
      'Fini · bedtime goal',
      AppColors.bgParent,
      (context) => const _FiniGoalPreview(),
    ),
    _Entry(
      'Kid · bedtime',
      AppColors.bgChild,
      (context) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 70, 16, 0),
        children: const [
          KidWindowCard(window: KidWindow(intent: 'bedtime', until: '07:00')),
          SizedBox(height: 12),
          KidWindowCard(window: KidWindow(intent: 'school', until: '14:00')),
          SizedBox(height: 12),
          KidWindowCard(window: KidWindow(intent: 'dinner', until: '20:00')),
        ],
      ),
    ),
    _Entry(
      'Fini · Sunday report',
      AppColors.bgParent,
      (context) {
        final ru = Localizations.localeOf(context).languageCode == 'ru';
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 70, 16, 0),
          children: [
            FiniReportCard(
              childName: ru ? 'Амир' : 'Amir',
              report: FiniReport(
                id: 'r',
                weekStart: DateTime(2026, 10, 12),
                weekEnd: DateTime(2026, 10, 18),
                bullets: ru
                    ? const [
                        'Лимит на игры соблюдён 6 дней из 7.',
                        'Игры за день: 84 минуты вместо 121 неделей раньше.',
                        'С понедельника лимит на игры: 74 минуты в день.',
                      ]
                    : const [
                        'Your child kept game time within the daily limit on 6 of 7 days.',
                        'Daily game time dropped from 121 to 84 minutes, a clear step down.',
                        'On Monday, the daily game limit moves to 74 minutes.',
                      ],
              ),
            ),
          ],
        );
      },
    ),
    _Entry(
      'Fini · new apps',
      AppColors.bgParent,
      (context) => const _FiniNewAppsPreview(),
    ),
    _Entry(
      'Task sheet · Fini check',
      AppColors.bgParent,
      (context) => const _FiniCheckPreview(),
    ),
    _Entry(
      'Parent Limits',
      AppColors.bgParent,
      (context) => ParentLimitsView(
        data: SampleData.parentLimits,
        onSelectKid: (_) {},
        onOpenApp: (_) {},
        onAddApp: () {},
      ),
    ),
    _Entry(
      'Parent Family',
      AppColors.bgParent,
      (context) => ParentFamilyView(
        data: SampleData.parentFamily,
        onOpenParent: (_) {},
        onInviteParent: () {},
        onOpenChild: (_) {},
        onAddChild: () {},
        onOpenSettings: () {},
      ),
    ),
    _Entry(
      'Kid Today',
      AppColors.bgChild,
      (context) => ChildTodayView(
        data: SampleData.kidToday(S.of(context)),
        onOpenStore: () {},
        onOpenTasks: () {},
        onOpenQuest: (_) {},
        onSendQuest: (_) {},
      ),
    ),
    _Entry(
      'Kid · ask for time',
      AppColors.bgChild,
      (context) => const _KidAskPreview(),
    ),
    _Entry(
      'Kid Tasks',
      AppColors.bgChild,
      (context) => ChildTasksView(
        data: SampleData.kidTasks(S.of(context)),
        onSelectCategory: (_) {},
        onOpenTask: (_) {},
      ),
    ),
    _Entry(
      'Kid Store',
      AppColors.bgChild,
      (context) => ChildStoreView(
        data: SampleData.kidStore(S.of(context)),
        onSelectTab: (_) {},
        onOpenCard: (_) {},
      ),
    ),
    _Entry(
      'Kid Me',
      AppColors.bgChild,
      (context) => ChildMeView(
        data: SampleData.kidMe(S.of(context)),
        onChangeAvatar: () {},
        onEditName: () {},
      ),
    ),
    _Entry(
      'Parent Today · getting started',
      AppColors.bgParent,
      (context) => ParentTodayView(
        data: SampleData.parentToday,
        onSelectKid: (_) {},
        onOpenSettings: () {},
        onOpenReview: (_) {},
        onApproveReview: (_) {},
        onOpenLimits: () {},
        banner: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
          child: GettingStartedCard(
            state: const GettingStarted(
              familyId: 'preview',
              done: {SetupStep.child, SetupStep.task},
              hidden: false,
            ),
            kidName: 'Amir',
            onOpen: (_) {},
            onHide: () {},
          ),
        ),
      ),
    ),
    _Entry(
      'Getting started · all done',
      AppColors.bgParent,
      (context) => ParentTodayView(
        data: SampleData.parentToday,
        onSelectKid: (_) {},
        onOpenSettings: () {},
        onOpenReview: (_) {},
        onApproveReview: (_) {},
        onOpenLimits: () {},
        banner: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
          child: GettingStartedCard(
            state: GettingStarted(
              familyId: 'preview',
              done: SetupStep.values.toSet(),
              hidden: false,
            ),
            kidName: 'Amir',
            onOpen: (_) {},
            onHide: () {},
          ),
        ),
      ),
    ),
    _Entry(
      'Kid setup · step 1',
      AppColors.bgChild,
      (context) => KidSetup(
        state: const AppBlockState(status: AppBlockStatus.needsPermissions),
        onRequest: (_) {},
        onCheck: () {},
        onBattery: () => showKidBatteryTips(context, onOpenSettings: () {}),
        onAutostartDone: () {},
        onSkipBattery: () {},
      ),
    ),
    _Entry(
      'Kid setup · step 3',
      AppColors.bgChild,
      (context) => KidSetup(
        state: const AppBlockState(
          status: AppBlockStatus.needsPermissions,
          hasUsageAccess: true,
          hasOverlayPermission: true,
        ),
        onRequest: (_) {},
        onCheck: () {},
        onBattery: () {},
        onAutostartDone: () {},
        onSkipBattery: () {},
      ),
    ),
    _Entry(
      'Kid setup · battery',
      AppColors.bgChild,
      (context) => KidSetup(
        state: const AppBlockState(
          status: AppBlockStatus.needsPermissions,
          asksBattery: true,
          batteryAsked: true,
          hasUsageAccess: true,
          hasOverlayPermission: true,
          hasDeviceAdmin: true,
          needsAutostart: true,
        ),
        onRequest: (_) {},
        onCheck: () {},
        onBattery: () {},
        onAutostartDone: () {},
        onSkipBattery: () {},
      ),
    ),
    _Entry(
      'Kid setup · autostart',
      AppColors.bgChild,
      (context) => KidSetup(
        state: const AppBlockState(
          status: AppBlockStatus.needsPermissions,
          asksBattery: true,
          hasUsageAccess: true,
          hasOverlayPermission: true,
          hasDeviceAdmin: true,
          hasBatteryExemption: true,
          needsAutostart: true,
        ),
        onRequest: (_) {},
        onCheck: () {},
        onBattery: () {},
        onAutostartDone: () {},
        onSkipBattery: () {},
      ),
    ),
    _Entry(
      'Kid hello',
      AppColors.bgChild,
      (context) => Center(
        child: TextButton(
          onPressed: () => showKidHello(context),
          child: const Text('Say hi'),
        ),
      ),
    ),
    _Entry(
      'Fini poses',
      AppColors.bgParent,
      (context) => SafeArea(
        child: SizedBox.expand(
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final pose in FiniPose.values) Fini(size: 150, pose: pose),
            ],
          ),
        ),
      ),
    ),
    _Entry(
      'Pairing · waiting',
      AppColors.bgParent,
      (context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: FiniSays(
            size: 64,
            pose: FiniPose.wait,
            text: S.of(context).waitingForPhone('Amir'),
          ),
        ),
      ),
    ),
    _Entry(
      'Pairing · connected',
      AppColors.bgParent,
      (context) => SafeArea(
        child: PairingConnected(name: 'Amir', onDone: () {}),
      ),
    ),
    _Entry(
      'Parent Today · empty',
      AppColors.bgParent,
      (context) => ParentTodayView(
        data: SampleData.parentTodayEmptyReviews,
        onSelectKid: (_) {},
        onOpenSettings: () {},
        onOpenReview: (_) {},
        onApproveReview: (_) {},
        onOpenLimits: () {},
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final entry = _entries[_index];

    return Scaffold(
      backgroundColor: entry.background,
      extendBody: true,
      body: Stack(
        children: [
          KeyedSubtree(key: ValueKey(_index), child: entry.builder(context)),
          Positioned(
            right: 12,
            bottom: 120,
            child: _Switcher(
              open: _switcherOpen,
              label: '${entry.label}  ·  ${widget.locale.languageCode}',
              onCycleLocale: widget.onCycleLocale,
              entries: _entries,
              index: _index,
              onToggle: () => setState(() => _switcherOpen = !_switcherOpen),
              onPick: (i) => setState(() {
                _index = i;
                _switcherOpen = false;
              }),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Builder(
        builder: (context) {
          final s = S.of(context);
          return DsTabBar(
            currentIndex: 0,
            onTap: (_) {},
            items: [
              DsTabItem(
                label: s.tabToday,
                builder: (color) => AppIcons.tabHome(color: color),
              ),
              DsTabItem(
                label: s.tabTasks,
                builder: (color) => AppIcons.tabTasksParent(color: color),
                badge: 2,
              ),
              DsTabItem(
                label: s.tabLimits,
                builder: (color) => AppIcons.tabLimits(color: color),
              ),
              DsTabItem(
                label: s.tabFamily,
                builder: (color) => AppIcons.tabFamily(color: color),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Switcher extends StatelessWidget {
  const _Switcher({
    required this.open,
    required this.label,
    required this.entries,
    required this.index,
    required this.onToggle,
    required this.onPick,
    required this.onCycleLocale,
  });

  final VoidCallback onCycleLocale;
  final bool open;
  final String label;
  final List<_Entry> entries;
  final int index;
  final VoidCallback onToggle;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (open)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            constraints: const BoxConstraints(maxWidth: 240),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.card),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x330C231C),
                  offset: Offset(0, 10),
                  blurRadius: 30,
                  spreadRadius: -10,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < entries.length; i++)
                  Pressable.row(
                    onTap: () => onPick(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              entries[i].label,
                              style: AppText.rowTitle.copyWith(
                                color: i == index
                                    ? AppColors.primary
                                    : AppColors.ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        Pressable(
          onTap: onToggle,
          onLongPress: onCycleLocale,
          scale: 0.94,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: AppColors.primaryDeep,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Text(
              label,
              style: AppText.chip.copyWith(color: AppColors.textOnPrimary),
            ),
          ),
        ),
      ],
    );
  }
}

/// The SAF-294 prices, without the App Store.
class _PreviewStore implements ProStore {
  String _code = '';

  @override
  Future<void> start() async {}

  @override
  Future<void> useAccount(String userId) async {}

  /// BLOGGER20 stands in for a RevenueCat targeting rule on `promo_code`.
  @override
  Future<ProOffering> offering(ProPlacement placement) async =>
      _code == 'BLOGGER20'
      ? ProOffering(
          offers: _previewDiscountOffers,
          config: PaywallConfig.fromMetadata(const {'promo': 'BLOGGER20'}),
        )
      : const ProOffering(offers: _previewOffers);

  @override
  Future<void> useCode(String code) async => _code = code;

  @override
  Future<void> refreshOfferings() async {}

  @override
  Future<void> attributeCode(String code) async {}

  @override
  Future<void> redeemOfferCode() async {}

  @override
  Future<void> paywallShown(ProOffering offering) async {}

  @override
  Future<PurchaseOutcome> buy(ProOffer offer) async => PurchaseOutcome.canceled;

  @override
  Future<bool> restore() async => false;

  @override
  Future<void> manage() async {}
}

const _previewOffers = [
  ProOffer(
    productId: ProProducts.yearly,
    period: ProPeriod.year,
    price: r'$59.99',
    rawPrice: 59.99,
    currencyCode: 'USD',
    trial: ProTrial(1, ProTrialUnit.week),
  ),
  ProOffer(
    productId: ProProducts.monthly,
    period: ProPeriod.month,
    price: r'$9.99',
    rawPrice: 9.99,
    currencyCode: 'USD',
  ),
];

/// The 20% promo offering: the same plans, a discounted first period.
const _previewDiscountOffers = [
  ProOffer(
    productId: 'pro.yearly.promo20',
    period: ProPeriod.year,
    price: r'$59.99',
    rawPrice: 59.99,
    currencyCode: 'USD',
    intro: ProIntroPrice(
      price: r'$47.99',
      rawPrice: 47.99,
      length: ProTrial(1, ProTrialUnit.year),
      perPeriod: false,
    ),
  ),
  ProOffer(
    productId: 'pro.monthly.promo20',
    period: ProPeriod.month,
    price: r'$9.99',
    rawPrice: 9.99,
    currencyCode: 'USD',
    intro: ProIntroPrice(
      price: r'$7.99',
      rawPrice: 7.99,
      length: ProTrial(3, ProTrialUnit.month),
      perPeriod: true,
    ),
  ),
];

class _PreviewPlans extends PlanApi {
  _PreviewPlans(this.plan) : super(Dio());

  final FamilyPlan plan;

  @override
  Future<FamilyPlan> current() async => plan;

  /// No team codes in the preview, so every code goes on to RevenueCat.
  @override
  Future<FamilyPlan> redeemPromo(String code) async {
    final request = RequestOptions(path: '/v1/billing/promo-codes/redeem');
    throw DioException(
      requestOptions: request,
      response: Response(requestOptions: request, statusCode: 404),
    );
  }
}

const _previewParent = '00000000-0000-4000-8000-000000000000';

class _PreviewPro {
  static final ProCubit free = ProCubit(
    api: _PreviewPlans(FamilyPlan.free),
    currentUserId: () => _previewParent,
    store: _PreviewStore(),
  );

  /// Android buys on safini.fun, so the page links there.
  static final ProCubit android = ProCubit(
    api: _PreviewPlans(FamilyPlan.free),
    currentUserId: () => _previewParent,
  );

  static final ProCubit active = ProCubit(
    currentUserId: () => _previewParent,
    api: _PreviewPlans(
      FamilyPlan(
        isPro: true,
        status: 'active',
        source: 'apple',
        productId: ProProducts.yearly,
        willRenew: true,
        expiresAt: DateTime(2027, 10, 8),
      ),
    ),
    store: _PreviewStore(),
  );

  static final ProCubit otherParent = ProCubit(
    currentUserId: () => _previewParent,
    api: _PreviewPlans(
      FamilyPlan(
        isPro: true,
        status: 'active',
        source: 'apple',
        productId: ProProducts.yearly,
        willRenew: true,
        expiresAt: DateTime(2027, 10, 8),
        payer: 'other_parent',
      ),
    ),
    store: _PreviewStore(),
  );
}


/// The Fini home's new-app cards: "sort it?" and "Fini added ... to Games".
class _FiniNewAppsPreview extends StatefulWidget {
  const _FiniNewAppsPreview();

  @override
  State<_FiniNewAppsPreview> createState() => _FiniNewAppsPreviewState();
}

class _FiniNewAppsPreviewState extends State<_FiniNewAppsPreview> {
  final _cubit = FiniCubit(FiniDemoRepository(FiniDemoState.newApps));

  @override
  void initState() {
    super.initState();
    _cubit.load('amir');
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _cubit,
    child: BlocBuilder<FiniCubit, FiniState>(
      builder: (context, state) => ListView(
        padding: const EdgeInsets.only(top: 60),
        children: [
          for (final card in state.pending)
            FiniNeedsYouCard(proposal: card, childName: 'Amir'),
          for (final sorted in openAppSorts(state.activity, DateTime.now()))
            FiniNewAppCard(proposal: sorted, childName: 'Amir'),
        ],
      ),
    ),
  );
}


/// The bedtime goal as the parent edits it: from, until and the days.
class _FiniGoalPreview extends StatefulWidget {
  const _FiniGoalPreview();

  @override
  State<_FiniGoalPreview> createState() => _FiniGoalPreviewState();
}

class _FiniGoalPreviewState extends State<_FiniGoalPreview> {
  final _cubit = FiniCubit(FiniDemoRepository(FiniDemoState.runningPlan));

  @override
  void initState() {
    super.initState();
    _cubit.load('amir');
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _cubit,
    child: const FiniGoalScreen(goalId: 'amir-bedtime', childName: 'Amir'),
  );
}


/// The bell's list with the API's own copy, in English or Russian.
class _PreviewInbox extends NotificationInboxService {
  _PreviewInbox() : super(Dio());

  static final now = DateTime(2026, 10, 27, 20, 30);

  static const _copy = {
    'en': [
      ('Mark sent a task for review', '“Read for 20 minutes” is waiting for your approval. Reward: 15 coins.'),
      ('Mark is out of YouTube time', "Today's time for YouTube is used up: 1 h."),
      ("Mark's week in Safini", 'Tasks done: 5. Coins earned: 75. Screen time: 6 h 20 min.'),
      ('Mark is now on Safini', 'Mark signed in on their own phone.'),
    ],
    'ru': [
      ('Аня: задание на проверке', '«Почитать 20 минут» ждёт вашего одобрения. Награда: 15 монет.'),
      ('Аня: время в YouTube закончилось', 'На сегодня всё время в YouTube использовано: 1 ч.'),
      ('Аня: итоги недели', 'Выполнено заданий: 5. Заработано монет: 75. Экранное время: 6 ч 20 мин.'),
      ('Аня теперь в Safini', 'Вход выполнен на телефоне ребёнка.'),
    ],
  };

  @override
  Future<(List<InboxItem>, int)> list(String locale) async {
    final copy = _copy[locale] ?? _copy['en']!;
    const types = ['task_submitted', 'app_limit_reached', 'weekly_digest', 'child_connected'];
    final ages = [
      const Duration(minutes: 12),
      const Duration(hours: 3),
      const Duration(days: 2),
      const Duration(days: 6),
    ];
    final items = [
      for (var i = 0; i < copy.length; i++)
        InboxItem(
          id: 'preview-$i',
          title: copy[i].$1,
          body: copy[i].$2,
          createdAt: now.subtract(ages[i]),
          read: i >= 2,
          data: {'type': types[i]},
        ),
    ];
    return (items, 2);
  }

  @override
  Future<int> unreadCount() async => 2;

  @override
  Future<int> markRead([List<String>? ids]) async => 0;
}


/// The interview form without a server: every number is taken.
class _PreviewInterview extends InterviewOfferService {
  _PreviewInterview() : super(Dio());

  @override
  Future<InterviewSendError?> submit(String whatsapp) async => null;

  @override
  Future<void> dismiss() async {}
}
