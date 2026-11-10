import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:purchases_flutter/purchases_flutter.dart' show Offering;
import 'package:safini/core/art/safini_art.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/notifications/push_service.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_shadows.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/subscription/paywall_config.dart';
import 'package:safini/features/subscription/paywall_screen.dart';
import 'package:safini/features/subscription/paywall_v3.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:safini/features/subscription/pro_store.dart';
import 'package:safini/features/subscription/revenuecat_paywall.dart';

enum _TrialStep { tryFree, remind, paywall, gift }

/// Right after onboarding's setup on iPhone (SAF-299, canvas row 2): "try
/// Safini Pro free", "we'll remind you" with the notification prompt, then
/// the paywall for the `onboarding` placement. Without a free trial for this
/// Apple ID the paywall comes straight away. Closing it, or buying, opens
/// the parent's home. A hard paywall (SAF-302) has no close, and opens again
/// on the next launch until the family has Pro. Where RevenueCat sets
/// `exit_gift_days`, closing the paywall first offers that many days of
/// free Pro, once.
///
/// On Android the same paywall shows the website's plans with no trial
/// steps; a plan opens safini.fun signed in, straight to its checkout, and
/// the home opens once the family is Pro.
class TrialFlowPage extends StatefulWidget {
  const TrialFlowPage({super.key, this.plan, this.cubit, this.today});

  final PaywallPlan? plan;

  /// Injected by tests; the app uses the shared one.
  final ProCubit? cubit;

  /// Fixed by tests and screenshots so dates do not move.
  final DateTime? today;

  @override
  State<TrialFlowPage> createState() => _TrialFlowPageState();
}

class _TrialFlowPageState extends State<TrialFlowPage> {
  late final ProCubit _pro = widget.cubit ?? getIt<ProCubit>();
  late final bool _web = !_pro.canSell;
  bool _webOffersShown = false;
  bool _giftOffered = false;

  /// Android, back from the website's checkout: the webhook makes the
  /// family Pro, and the listener below opens the home.
  AppLifecycleListener? _lifecycle;
  late final IntroStore? _intro = getIt.isRegistered<IntroStore>()
      ? getIt<IntroStore>()
      : null;

  /// Back for a hard paywall nobody bought: no need to explain the trial
  /// again.
  late _TrialStep _step = _intro?.paywallDue ?? false
      ? _TrialStep.paywall
      : _TrialStep.tryFree;

  @override
  void initState() {
    super.initState();
    unawaited(_pro.refresh());
    if (_web) {
      _lifecycle = AppLifecycleListener(
        onResume: () => unawaited(_pro.refresh()),
      );
    } else {
      unawaited(_pro.loadOffers(placement: ProPlacement.onboarding));
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Before the first frame, so the trial steps never flash on Android.
    if (_web && !_webOffersShown) {
      _webOffersShown = true;
      _pro.showWebOffers(Localizations.localeOf(context).languageCode);
    }
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    super.dispose();
  }

  /// The paywall's close: the gift first, when RevenueCat offers one and it
  /// was not turned down yet, then the home.
  void _close(ProState state) {
    if (!_web && !_giftOffered && state.config.exitGiftDays > 0) {
      setState(() {
        _giftOffered = true;
        _step = _TrialStep.gift;
      });
      return;
    }
    _home();
  }

  Future<void> _takeGift(int days) async {
    final result = await _pro.takeGift(days);
    if (!mounted) return;
    switch (result) {
      // The plan listener opens the home.
      case GiftResult.taken:
        break;
      case GiftResult.alreadyTried:
        _home();
      case GiftResult.failed:
        showProNotice(context, ProNotice.failed);
    }
  }

  void _home() {
    if (!mounted) return;
    unawaited(_intro?.setPaywallDue(false));
    context.router.replaceAll([const NamedRoute('parentHome')]);
  }

  /// Pro on the server, or bought and still on its way there: either way
  /// the parent paid, so even a hard paywall lets them in; the home screen
  /// reads the plan again. Everything else is said and the paywall stays.
  void _onProChange(BuildContext context, ProState state) {
    if (state.notice != ProNotice.none) showProNotice(context, state.notice);
    if (paidFor(state)) _home();
  }

  Future<void> _askForNotifications() async {
    if (getIt.isRegistered<PushService>()) {
      final locale = Localizations.localeOf(context).languageCode;
      try {
        await getIt<PushService>().start(locale: locale);
      } catch (_) {
        // The reminder still goes out to anyone who allows it later.
      }
    }
    if (mounted) setState(() => _step = _TrialStep.paywall);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _pro,
      child: BlocConsumer<ProCubit, ProState>(
        listenWhen: (previous, next) =>
            (!previous.isPro && next.isPro) ||
            previous.noticeSeq != next.noticeSeq,
        listener: _onProChange,
        builder: (context, state) {
          final trial = state.offer(ProPeriod.year)?.trial;
          // No free trial for this Apple ID: nothing to explain first.
          final step =
              _step != _TrialStep.gift &&
                  (state.offersFailed ||
                      (state.offers.isNotEmpty && trial == null))
              ? _TrialStep.paywall
              : _step;
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) {
              if (didPop) return;
              if (state.config.hard && step == _TrialStep.paywall) return;
              setState(
                () => _step = switch (_step) {
                  _TrialStep.gift => _TrialStep.paywall,
                  _TrialStep.paywall => _TrialStep.remind,
                  _ => _TrialStep.tryFree,
                },
              );
            },
            child: Scaffold(
              backgroundColor: AppColors.bgParent,
              body: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: KeyedSubtree(
                  key: ValueKey(step),
                  child: switch (step) {
                    _TrialStep.tryFree => _TryFree(
                      plan: widget.plan,
                      trial: trial,
                      onNext: () => setState(() => _step = _TrialStep.remind),
                    ),
                    _TrialStep.remind => _Remind(
                      plan: widget.plan,
                      trial: trial,
                      today: widget.today ?? DateTime.now(),
                      onBack: () => setState(() => _step = _TrialStep.tryFree),
                      onNext: _askForNotifications,
                    ),
                    _TrialStep.paywall => _paywall(context, state),
                    _TrialStep.gift => PaywallGift(
                      days: state.config.exitGiftDays,
                      busy: state.busy,
                      onTake: () => _takeGift(state.config.exitGiftDays),
                      onBack: () => setState(() => _step = _TrialStep.paywall),
                      onSkip: _home,
                    ),
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// [context] is under the [ProCubit] provider, for the web link.
  Widget _paywall(BuildContext context, ProState state) {
    final offering = state.offering;
    final session = _pro.sessionVersion;
    final hard = state.config.hard ||
        (state.offers.isEmpty && (_intro?.paywallDue ?? false));
    if (hard && !(_intro?.paywallDue ?? true)) {
      unawaited(_intro?.setPaywallDue(true));
    }
    final onClose = hard ? null : () => _close(state);
    if (state.config.renderer == PaywallRenderer.revenueCat &&
        state.plan != null &&
        !state.loadingOffers &&
        !state.offersFailed &&
        offering is Offering) {
      return RevenueCatPaywall(
        offering: offering,
        onPurchased: _pro.purchasedOnPaywall,
        onRestored: _pro.restoredOnPaywall,
        onError: _pro.paywallFailed,
        onPending: _pro.paywallPending,
        onPurchaseStarted: _pro.paywallPurchaseStarted,
        onPurchaseCancelled: _pro.paywallPurchaseCancelled,
        isCurrentSession: () => _pro.isCurrentSession(session),
        busy: state.busy || state.awaitingConfirmation,
        onClose: onClose,
        variables: {if (widget.plan != null) 'child_name': widget.plan!.name},
      );
    }
    return ProPaywallV3(
      layout: state.config.layout,
      closeDelay: state.config.closeDelay,
      plan: widget.plan,
      today: widget.today,
      onClose: onClose,
      buyOnWeb: _web
          ? (period) => openProOnWeb(context, period: period)
          : null,
      footer: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ProLegalLinks(
              restore: !_web,
              onRestore: state.busy ? null : () => _pro.restore(),
            ),
            // A blogger's code works from the first paywall a parent sees.
            if (!_web) ...[
              const SizedBox(height: 18),
              const ProPromoCode(),
            ],
          ],
        ),
      ),
    );
  }
}

/// The onboarding paywall lets a parent in once Pro is on, or once they
/// paid and the server has not caught up yet.
@visibleForTesting
bool paidFor(ProState state) =>
    state.isPro || state.notice == ProNotice.activating;

/// 12 · "We want you to try Safini Pro for free", under Fini holding out a
/// gift.
class _TryFree extends StatelessWidget {
  const _TryFree({
    required this.plan,
    required this.trial,
    required this.onNext,
  });

  final PaywallPlan? plan;
  final ProTrial? trial;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final name = plan?.name ?? '';
    final length = trial == null ? null : trialLength(s, trial!);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Center(
                child: Fini(size: 280, pose: FiniPose.gift),
              ),
            ),
            const SizedBox(height: 14),
            Text(s.trialTryTitle, style: AppText.title1),
            if (length != null) ...[
              const SizedBox(height: 10),
              Text(s.trialTryBody(name, length), style: AppText.subtitle),
            ],
            const SizedBox(height: 24),
            Semantics(
              identifier: 'trial.next',
              container: true,
              child: DsPrimaryButton(
                label: s.continueAction,
                enabled: trial != null,
                onTap: onNext,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.check_rounded,
                  size: 16,
                  color: AppColors.success,
                ),
                const SizedBox(width: 6),
                Text(s.trialNoPayment, style: AppText.meta),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 13 · "We'll remind you 2 days before the trial ends", then the iOS
/// notification prompt. The reminder is SAF-300's push.
class _Remind extends StatelessWidget {
  const _Remind({
    required this.plan,
    required this.trial,
    required this.today,
    required this.onBack,
    required this.onNext,
  });

  final PaywallPlan? plan;
  final ProTrial? trial;
  final DateTime today;
  final VoidCallback onBack;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final name = plan?.name ?? '';
    final remindOn = trial == null
        ? null
        : trialEnds(today, trial!).subtract(const Duration(days: 2));
    final rows = [
      (
        s.trialRemindEnds,
        remindOn == null
            ? ''
            : s.trialRemindEndsSub(
                DateFormat(
                  'EEE, d MMM',
                  Localizations.localeOf(context).toLanguageTag(),
                ).format(remindOn),
              ),
      ),
      (s.trialRemindTasks(name), s.trialRemindTasksSub),
      (s.trialRemindReport, s.trialRemindReportSub),
    ];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Pressable(
                onTap: onBack,
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: Center(child: AppIcons.chevronLeft()),
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.notifications_active_rounded,
                      size: 56,
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                  const SizedBox(height: 28),
                  DsCard(
                    shadow: AppShadows.cardSoft,
                    radius: AppRadius.card,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    child: Column(
                      children: [
                        for (final (index, (title, sub)) in rows.indexed)
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              border: index == 0
                                  ? null
                                  : const Border(
                                      top: BorderSide(
                                        color: AppColors.hairline,
                                      ),
                                    ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        title,
                                        style: AppText.rowTitleStrong,
                                      ),
                                      if (sub.isNotEmpty)
                                        Text(sub, style: AppText.meta),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.check_circle_rounded,
                                  color: AppColors.success,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Text(s.trialRemindTitle, style: AppText.title1),
            const SizedBox(height: 10),
            Text(s.trialRemindBody(name), style: AppText.subtitle),
            const SizedBox(height: 24),
            Semantics(
              identifier: 'trial.next',
              container: true,
              child: DsPrimaryButton(label: s.continueAction, onTap: onNext),
            ),
            const SizedBox(height: 12),
            Text(
              s.trialThenAllow,
              textAlign: TextAlign.center,
              style: AppText.meta,
            ),
          ],
        ),
      ),
    );
  }
}

/// The paywall was closed: "wait, a gift before you go", [days] of free Pro
/// under Fini holding out a gift. Turning it down opens the home. Public for
/// the design preview.
class PaywallGift extends StatelessWidget {
  const PaywallGift({
    super.key,
    required this.days,
    required this.busy,
    required this.onTake,
    required this.onBack,
    required this.onSkip,
  });

  final int days;
  final bool busy;
  final VoidCallback onTake;
  final VoidCallback onBack;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final length = s.pwDays(days);
    final rows = [
      (SafiniArt.calendar, s.giftRowPlan, s.giftRowPlanSub),
      (SafiniArt.phone, s.giftRowAll, s.giftRowAllSub),
      (SafiniArt.gift, s.giftRowFree, s.giftRowFreeSub),
    ];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Pressable(
                onTap: onBack,
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: Center(child: AppIcons.chevronLeft()),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(child: Fini(size: 130, pose: FiniPose.gift)),
                    const SizedBox(height: 14),
                    Text(s.giftTitle, style: AppText.title1),
                    const SizedBox(height: 10),
                    Text(s.giftBody(length), style: AppText.subtitle),
                    const SizedBox(height: 16),
                    DsCard(
                      shadow: AppShadows.cardSoft,
                      radius: AppRadius.card,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      child: Column(
                        children: [
                          for (final (index, (art, title, sub)) in rows.indexed)
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                border: index == 0
                                    ? null
                                    : const Border(
                                        top: BorderSide(
                                          color: AppColors.hairline,
                                        ),
                                      ),
                              ),
                              child: Row(
                                children: [
                                  SafiniArtImage(art, size: 40),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          title,
                                          style: AppText.rowTitleStrong,
                                        ),
                                        Text(sub, style: AppText.meta),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Semantics(
              identifier: 'gift.take',
              container: true,
              child: DsPrimaryButton(
                label: s.giftTake(length),
                busy: busy,
                onTap: onTake,
              ),
            ),
            const SizedBox(height: 8),
            Semantics(
              identifier: 'gift.skip',
              container: true,
              child: DsPrimaryButton.secondary(
                label: s.giftNoThanks,
                enabled: !busy,
                onTap: onSkip,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.notifications_active_rounded,
                  size: 16,
                  color: AppColors.success,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    s.giftRemind,
                    style: AppText.meta,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
