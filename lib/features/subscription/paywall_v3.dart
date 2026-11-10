import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:safini/core/analytics/meta_app_events.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_shadows.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/intro/intro_answers.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart'
    show formatHm;
import 'package:safini/features/subscription/paywall_config.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:safini/features/subscription/pro_store.dart';

/// The child's plan, when the paywall follows onboarding (SAF-299): its
/// header and "what changes" talk about this child instead of Pro in
/// general.
class PaywallPlan {
  const PaywallPlan({
    required this.name,
    required this.nowMinutes,
    required this.targetMinutes,
    required this.hoursFreed,
    this.reachedOn,
  });

  factory PaywallPlan.fromAnswers(IntroAnswers answers, DateTime today) =>
      PaywallPlan(
        name: answers.trimmedName,
        nowMinutes: answers.screenTime.minutes,
        targetMinutes: answers.targetMinutes,
        hoursFreed: answers.hoursFreedAWeek,
        reachedOn: answers.reachedOn(today),
      );

  final String name;
  final int nowMinutes;
  final int targetMinutes;
  final int hoursFreed;

  /// Null when the plan starts tomorrow.
  final DateTime? reachedOn;
}

/// "7 days", "1 month": how long a trial lasts, from the App Store's offer.
String trialLength(S s, ProTrial trial) => switch (trial.unit) {
  ProTrialUnit.day => s.pwDays(trial.count),
  ProTrialUnit.week => s.pwDays(trial.count * 7),
  ProTrialUnit.month => s.pwMonths(trial.count),
  ProTrialUnit.year => s.pwMonths(trial.count * 12),
};

/// "1 year", "3 months": how long a first-period discount lasts.
String introLength(S s, ProTrial length) => switch (length.unit) {
  ProTrialUnit.day => s.pwDays(length.count),
  ProTrialUnit.week => s.pwDays(length.count * 7),
  ProTrialUnit.month => s.pwMonths(length.count),
  ProTrialUnit.year => s.pwYears(length.count),
};

/// [amount] in the same format as [template], a store price string: its
/// currency sign, decimal mark and number of decimals.
String priceLike(String template, double amount) {
  final number = RegExp(r'\d[\d\s\u00a0\u202f.,]*\d|\d').firstMatch(template);
  if (number == null) return amount.toStringAsFixed(2);
  final digits = number.group(0)!;
  final decimal = RegExp(r'[.,](\d{1,2})$').firstMatch(digits);
  final places = decimal?.group(1)?.length ?? 0;
  var text = amount.toStringAsFixed(places);
  if (decimal != null && digits[decimal.start] == ',') {
    text = text.replaceFirst('.', ',');
  }
  return template.replaceRange(number.start, number.end, text);
}

/// The day the first charge lands if the trial is kept.
DateTime trialEnds(DateTime today, ProTrial trial) {
  final day = DateTime(today.year, today.month, today.day);
  return switch (trial.unit) {
    ProTrialUnit.day => day.add(Duration(days: trial.count)),
    ProTrialUnit.week => day.add(Duration(days: trial.count * 7)),
    ProTrialUnit.month => DateTime(day.year, day.month + trial.count, day.day),
    ProTrialUnit.year => DateTime(day.year + trial.count, day.month, day.day),
  };
}

/// The v3 paywall (SAF-294 canvas 14A and 14B). RevenueCat picks [layout]
/// per placement; prices, the trial and its dates come from the App Store's
/// offer, so the timeline is always true. Reviews wait for real ones.
class ProPaywallV3 extends StatefulWidget {
  const ProPaywallV3({
    super.key,
    required this.layout,
    required this.onClose,
    this.plan,
    this.closeDelay = Duration.zero,
    this.footer,
    this.today,
    this.buyOnWeb,
  });

  final PaywallLayout layout;

  /// Null on a hard paywall: there is no close button at all.
  final VoidCallback? onClose;
  final PaywallPlan? plan;

  /// The close button fades in after this (5 s in onboarding).
  final Duration closeDelay;

  /// Restore, terms, privacy and the promo code, from the screen around it.
  final Widget? footer;

  /// Fixed by tests and screenshots so dates do not move.
  final DateTime? today;

  /// Android: the plans are sold on safini.fun, so Continue opens the
  /// website for the picked plan and the small print says so.
  final void Function(ProPeriod period)? buyOnWeb;

  @override
  State<ProPaywallV3> createState() => _ProPaywallV3State();
}

class _ProPaywallV3State extends State<ProPaywallV3> {
  ProPeriod? _picked;
  Timer? _closeTimer;
  late bool _canClose = widget.closeDelay == Duration.zero;
  final Set<int> _openFaq = {0};

  @override
  void initState() {
    super.initState();
    if (!_canClose) {
      _closeTimer = Timer(widget.closeDelay, () {
        if (mounted) setState(() => _canClose = true);
      });
    }
  }

  @override
  void dispose() {
    _closeTimer?.cancel();
    super.dispose();
  }

  void _selectPlan(ProOffer offer) {
    trackMetaEvent(MetaEvent.planSelected, productId: offer.productId);
    setState(() => _picked = offer.period);
  }

  String _date(BuildContext context, DateTime date, {bool weekday = false}) =>
      DateFormat(
        weekday ? 'EEE, d MMM' : 'd MMM',
        Localizations.localeOf(context).toLanguageTag(),
      ).format(date);

  /// [amount] written the way the App Store wrote [offer]'s price, so a
  /// weekly price next to `$66.99` reads `$1.29`, and next to
  /// `39 990,00 ₸` reads `769,04 ₸`.
  String _money(BuildContext context, ProOffer offer, double amount) =>
      priceLike(offer.price, amount);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProCubit, ProState>(
      builder: (context, state) {
        if (state.offers.isNotEmpty && widget.buyOnWeb == null) {
          final pro = context.read<ProCubit>();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) pro.paywallShown();
          });
        }
        final preferred = _picked ?? state.config.defaultPeriod;
        final period = state.offer(preferred) != null || state.offers.isEmpty
            ? preferred
            : state.offers.first.period;
        return widget.layout == PaywallLayout.short
            ? _short(context, state, period)
            : _long(context, state, period);
      },
    );
  }

  // ── shared parts ──

  Widget _close() {
    if (widget.onClose == null) return const SizedBox(width: 44, height: 44);
    return AnimatedOpacity(
      opacity: _canClose ? 1 : 0,
      duration: const Duration(milliseconds: 400),
      child: IgnorePointer(
        ignoring: !_canClose,
        child: Semantics(
          button: true,
          identifier: 'paywall.close',
          label: S.of(context).pwClose,
          child: Pressable(
            onTap: widget.onClose,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Color(0x24FFFFFF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close_rounded,
                color: AppColors.textOnPrimary,
                size: 20,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _continue(ProState state, ProPeriod period) {
    final s = S.of(context);
    return Semantics(
      identifier: 'paywall.continue',
      container: true,
      child: DsPrimaryButton(
        key: const ValueKey('paywall.continue'),
        label: s.continueAction,
        busy: state.busy,
        enabled:
            state.offer(period) != null &&
            !state.busy &&
            !state.awaitingConfirmation &&
            !state.loadingOffers &&
            !state.offersFailed,
        onTap: () => widget.buyOnWeb != null
            ? widget.buyOnWeb!(period)
            : context.read<ProCubit>().buy(period),
      ),
    );
  }

  /// What the discount costs: once for all of it, or each period.
  String _introPrice(ProOffer offer, ProIntroPrice intro) {
    final s = S.of(context);
    if (!intro.perPeriod) return intro.price;
    return offer.period == ProPeriod.year
        ? s.pwPerYear(intro.price)
        : s.pwPerMonth(intro.price);
  }

  String _under(ProState state, ProPeriod period) {
    final s = S.of(context);
    final offer = state.offer(period);
    if (offer == null) return '';
    final trial = offer.trial;
    final intro = offer.intro;
    if (intro != null) {
      final first = _introPrice(offer, intro);
      final length = introLength(s, intro.length);
      return period == ProPeriod.year
          ? s.pwUnderIntroYear(first, length, offer.price)
          : s.pwUnderIntroMonth(first, length, offer.price);
    }
    if (period == ProPeriod.month) return s.pwUnderMonth(offer.price);
    if (trial != null) {
      return s.pwUnderTrialYear(trialLength(s, trial), offer.price);
    }
    return s.pwUnderYear(offer.price);
  }

  Widget _secured() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.verified_user_rounded,
          size: 14,
          color: AppColors.success,
        ),
        const SizedBox(width: 6),
        Text(
          widget.buyOnWeb != null
              ? S.of(context).pwSecuredWeb
              : S.of(context).pwSecured,
          style: AppText.metaSm,
        ),
      ],
    );
  }

  /// A code from the promo box made RevenueCat serve its discount.
  Widget _codeApplied(String code) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.successBg,
        borderRadius: BorderRadius.circular(AppRadius.control),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.local_offer_rounded,
            size: 16,
            color: AppColors.successDeep,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              S.of(context).pwCodeApplied(code),
              style: AppText.rowTitleStrong.copyWith(
                color: AppColors.successDeep,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Plans not loaded yet, or the store could not be reached.
  Widget? _waiting(ProState state) {
    final s = S.of(context);
    if (state.awaitingConfirmation) {
      return DsCard(child: Text(s.proActivating, style: AppText.body));
    }
    if (state.offers.isNotEmpty) return null;
    if (state.offersFailed) {
      return DsCard(
        shadow: AppShadows.flat,
        child: Row(
          children: [
            Expanded(child: Text(s.proStoreUnavailable, style: AppText.body)),
            DsInlineButton.quiet(
              label: s.tryAgain,
              onTap: () => context.read<ProCubit>().loadOffers(
                placement: state.placement ?? ProPlacement.settings,
              ),
            ),
          ],
        ),
      );
    }
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 30),
      child: Center(child: CircularProgressIndicator.adaptive()),
    );
  }

  List<(String, String, String)> _rows(S s) => [
    (s.pwRowFini, '✕', '✓'),
    (s.pwRowChildren, '1', s.pwAll),
    (s.pwRowApps, '5', s.pwAll),
    (s.pwRowTasks, '5', s.pwAll),
    (s.pwRowParent, '✕', '✓'),
    (s.pwRowReport, '✕', '✓'),
  ];

  Widget _compare(List<(String, String, String)> rows) {
    final s = S.of(context);
    return DsCard(
      shadow: AppShadows.flat,
      radius: AppRadius.panel,
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 6),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                const Expanded(child: SizedBox()),
                SizedBox(
                  width: 72,
                  child: Text(
                    s.pwFree,
                    textAlign: TextAlign.center,
                    style: AppText.metaSm.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                SizedBox(
                  width: 56,
                  child: Text(
                    s.proTitle,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: AppText.metaSm.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final (name, free, pro) in rows)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.hairline)),
              ),
              child: Row(
                children: [
                  Expanded(child: Text(name, style: AppText.rowTitle)),
                  SizedBox(
                    width: 72,
                    child: Text(
                      free,
                      textAlign: TextAlign.center,
                      style: AppText.meta,
                    ),
                  ),
                  SizedBox(
                    width: 56,
                    child: Text(
                      pro,
                      textAlign: TextAlign.center,
                      style: AppText.rowTitleStrong.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ── 14A · long ──

  Widget _long(BuildContext context, ProState state, ProPeriod period) {
    final s = S.of(context);
    final plan = widget.plan;
    final today = widget.today ?? DateTime.now();
    final year = state.offer(ProPeriod.year);
    final month = state.offer(ProPeriod.month);
    final trial = state.offer(period)?.trial;
    final length = trial == null ? null : trialLength(s, trial);
    final bottom = MediaQuery.viewPaddingOf(context).bottom;

    final eyebrow = plan != null && plan.reachedOn != null
        ? s.pwEyebrowPlan(
            plan.name,
            formatHm(s, plan.targetMinutes),
            _date(context, plan.reachedOn!),
          )
        : s.proTitle;
    final title = length == null
        ? s.proHeadline
        : plan != null
        ? s.pwTitlePlanTrial(length)
        : s.pwTitleTrial(length);

    final waiting = _waiting(state);
    final faq = [
      (
        s.pwFaqCancelQ,
        widget.buyOnWeb != null ? s.pwFaqCancelWebA : s.pwFaqCancelA,
      ),
      (s.pwFaqPartnerQ, s.pwFaqPartnerA),
      (s.pwFaqStopQ, s.pwFaqStopA),
      (s.pwFaqKnowQ, s.pwFaqKnowA),
    ];

    return ListView(
      padding: EdgeInsets.only(bottom: 24 + bottom),
      children: [
        // Pine header with Fini.
        Container(
          color: AppColors.primary,
          padding: EdgeInsets.fromLTRB(
            22,
            MediaQuery.viewPaddingOf(context).top + 12,
            14,
            26,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 84, top: 44),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      eyebrow,
                      style: AppText.meta.copyWith(
                        color: AppColors.primaryPale,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      style: AppText.title1.copyWith(
                        color: AppColors.textOnPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(right: 0, top: 0, child: _close()),
              Positioned(
                right: 4,
                bottom: -30,
                child: Image.asset(FiniPose.cheer.asset, width: 80),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (trial != null && state.offer(period) != null) ...[
                _Timeline(
                  rows: [
                    (
                      s.pwToday(_date(context, today, weekday: true)),
                      s.pwTodayBody,
                      AppColors.primary,
                      Icons.check_rounded,
                    ),
                    (
                      _date(
                        context,
                        trialEnds(
                          today,
                          trial,
                        ).subtract(const Duration(days: 2)),
                        weekday: true,
                      ),
                      s.pwRemindBody,
                      AppColors.coin,
                      Icons.notifications_rounded,
                    ),
                    (
                      _date(context, trialEnds(today, trial), weekday: true),
                      period == ProPeriod.year
                          ? s.pwChargeYear(state.offer(period)!.price)
                          : s.pwChargeMonth(state.offer(period)!.price),
                      AppColors.info,
                      Icons.star_rounded,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
              ],
              if (waiting == null && state.config.promo != null)
                _codeApplied(state.config.promo!),
              ?waiting,
              if (waiting == null) ...[
                if (year != null)
                  _PlanRow(
                    key: const ValueKey('paywall.plan.year'),
                    selected: period == ProPeriod.year,
                    onTap: () => _selectPlan(year),
                    flag: year.trial == null
                        ? null
                        : s.pwFreeFlag(trialLength(s, year.trial!)),
                    name: s.proYearly,
                    sub: year.intro != null
                        ? s.pwIntroFor(introLength(s, year.intro!.length))
                        : s.pwPerWeek(
                            _money(context, year, year.rawPrice / 52),
                          ),
                    price: year.intro?.price ?? year.price,
                    was: year.intro != null
                        ? year.price
                        : month == null
                        ? null
                        : _money(context, year, month.rawPrice * 12),
                    // The saving compares full prices; next to a discount
                    // it would say less than the plan gives.
                    badge:
                        year.intro != null || state.yearlySavingPercent == null
                        ? null
                        : s.proSave('${state.yearlySavingPercent}'),
                  ),
                const SizedBox(height: 12),
                if (month != null)
                  _PlanRow(
                    key: const ValueKey('paywall.plan.month'),
                    selected: period == ProPeriod.month,
                    onTap: () => _selectPlan(month),
                    name: s.proMonthly,
                    sub: month.intro != null
                        ? s.pwIntroFor(introLength(s, month.intro!.length))
                        : month.trial == null
                        ? s.pwNoTrialMonthly
                        : s.pwFreeFlag(trialLength(s, month.trial!)),
                    price: month.intro?.price ?? month.price,
                    was: month.intro != null ? month.price : null,
                  ),
                const SizedBox(height: 14),
                _continue(state, period),
                const SizedBox(height: 8),
                Text(
                  _under(state, period),
                  textAlign: TextAlign.center,
                  style: AppText.meta,
                ),
                const SizedBox(height: 6),
                _secured(),
              ],
              if (plan != null) ...[
                const SizedBox(height: 28),
                Text(s.pwChangesTitle(plan.name), style: AppText.title2),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _Outcome(
                        label: s.introNow.toUpperCase(),
                        value: formatHm(s, plan.nowMinutes),
                        body: s.pwNowCard,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _Outcome(
                        label: plan.reachedOn == null
                            ? s.introFromTomorrow.toUpperCase()
                            : _date(context, plan.reachedOn!).toUpperCase(),
                        value: formatHm(s, plan.targetMinutes),
                        body: s.pwTargetCard,
                        dark: true,
                      ),
                    ),
                  ],
                ),
                if (plan.hoursFreed > 0) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.primaryTint,
                      borderRadius: BorderRadius.circular(AppRadius.control),
                    ),
                    child: Text(
                      s.introGoodNewsBody(plan.hoursFreed, plan.name),
                      style: AppText.rowTitleStrong,
                    ),
                  ),
                ],
              ],
              const SizedBox(height: 28),
              Text(s.pwCompareTitle, style: AppText.title2),
              const SizedBox(height: 12),
              _compare(_rows(s)),
              const SizedBox(height: 28),
              Text(s.pwFaqTitle, style: AppText.title2),
              const SizedBox(height: 12),
              for (final (index, (question, answer)) in faq.indexed) ...[
                DsCard(
                  shadow: AppShadows.flat,
                  radius: AppRadius.control,
                  padding: const EdgeInsets.all(14),
                  onTap: () => setState(
                    () => _openFaq.contains(index)
                        ? _openFaq.remove(index)
                        : _openFaq.add(index),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              question,
                              style: AppText.rowTitleStrong,
                            ),
                          ),
                          Text(
                            _openFaq.contains(index) ? '−' : '+',
                            style: AppText.title3.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      if (_openFaq.contains(index)) ...[
                        const SizedBox(height: 6),
                        Text(answer, style: AppText.meta),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
              if (waiting == null) ...[
                const SizedBox(height: 14),
                _continue(state, period),
              ],
              const SizedBox(height: 12),
              if (state.offer(period)?.trial != null) ...[
                Text(
                  s.proLegalTrial,
                  textAlign: TextAlign.center,
                  style: AppText.footnote,
                ),
                const SizedBox(height: 6),
              ],
              Text(
                widget.buyOnWeb != null ? s.proLegalWeb : s.proLegal,
                textAlign: TextAlign.center,
                style: AppText.footnote,
              ),
              ?widget.footer,
            ],
          ),
        ),
      ],
    );
  }

  // ── 14B · short ──

  Widget _short(BuildContext context, ProState state, ProPeriod period) {
    final s = S.of(context);
    final year = state.offer(ProPeriod.year);
    final month = state.offer(ProPeriod.month);
    final trial = year?.trial;
    final waiting = _waiting(state);
    final top = MediaQuery.viewPaddingOf(context).top;
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    final rows = _rows(s);

    return ListView(
      padding: EdgeInsets.only(bottom: 20 + bottom),
      children: [
        Container(
          color: AppColors.primary,
          padding: EdgeInsets.fromLTRB(22, top + 12, 14, 22),
          child: Stack(
            children: [
              Align(alignment: Alignment.topRight, child: _close()),
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Column(
                  children: [
                    Image.asset(FiniPose.wave.asset, width: 92),
                    const SizedBox(height: 6),
                    Text(
                      trial == null
                          ? s.proHeadline
                          : s.pwShortTitle(trialLength(s, trial)),
                      textAlign: TextAlign.center,
                      style: AppText.title1.copyWith(
                        color: AppColors.textOnPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _compare([rows[0], rows[1], rows[2], rows[5]]),
              const SizedBox(height: 18),
              if (waiting == null && state.config.promo != null)
                _codeApplied(state.config.promo!),
              ?waiting,
              if (waiting == null) ...[
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (year != null)
                        Expanded(
                          child: _PlanCard(
                            key: const ValueKey('paywall.plan.year'),
                            selected: period == ProPeriod.year,
                            onTap: () => _selectPlan(year),
                            flag: state.yearlySavingPercent == null
                                ? null
                                : s
                                      .proSave('${state.yearlySavingPercent}')
                                      .toUpperCase(),
                            name: s.proYearly,
                            price: year.intro?.price ?? year.price,
                            was: year.intro != null ? year.price : null,
                            sub: year.intro != null
                                ? s.pwIntroFor(
                                    introLength(s, year.intro!.length),
                                  )
                                : s.pwPerMonth(
                                    _money(context, year, year.rawPrice / 12),
                                  ),
                            chip: year.trial != null
                                ? s.pwFreeFlag(trialLength(s, year.trial!))
                                : year.intro != null
                                ? state.config.promo ?? s.pwNoTrial
                                : s.pwNoTrial,
                            chipOn: year.trial != null || year.intro != null,
                          ),
                        ),
                      const SizedBox(width: 10),
                      if (month != null)
                        Expanded(
                          child: _PlanCard(
                            key: const ValueKey('paywall.plan.month'),
                            selected: period == ProPeriod.month,
                            onTap: () => _selectPlan(month),
                            name: s.proMonthly,
                            price: month.intro?.price ?? month.price,
                            was: month.intro != null ? month.price : null,
                            sub: month.intro != null
                                ? s.pwIntroFor(
                                    introLength(s, month.intro!.length),
                                  )
                                : s.pwPerMonth(month.price),
                            chip: month.trial != null
                                ? s.pwFreeFlag(trialLength(s, month.trial!))
                                : month.intro != null
                                ? state.config.promo ?? s.pwNoTrial
                                : s.pwNoTrial,
                            chipOn: month.trial != null || month.intro != null,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _secured(),
                const SizedBox(height: 14),
                _continue(state, period),
                const SizedBox(height: 8),
                Text(
                  _under(state, period),
                  textAlign: TextAlign.center,
                  style: AppText.meta,
                ),
              ],
              const SizedBox(height: 12),
              Text(
                widget.buyOnWeb != null ? s.proLegalWeb : s.proLegal,
                textAlign: TextAlign.center,
                style: AppText.footnote,
              ),
              ?widget.footer,
            ],
          ),
        ),
      ],
    );
  }
}

/// Today, the reminder, the first charge: the free trial in three dots.
class _Timeline extends StatelessWidget {
  const _Timeline({required this.rows});

  final List<(String, String, Color, IconData)> rows;

  @override
  Widget build(BuildContext context) {
    return DsCard(
      shadow: AppShadows.cardSoft,
      radius: AppRadius.group,
      child: Column(
        children: [
          for (final (index, (title, body, color, icon)) in rows.indexed)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          icon,
                          size: 15,
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                      if (index < rows.length - 1)
                        Expanded(
                          child: Container(
                            width: 3,
                            color: AppColors.primaryPale,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: index < rows.length - 1 ? 14 : 0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: AppText.rowTitleStrong),
                          const SizedBox(height: 2),
                          Text(body, style: AppText.meta),
                        ],
                      ),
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

class _PlanRow extends StatelessWidget {
  const _PlanRow({
    super.key,
    required this.selected,
    required this.onTap,
    required this.name,
    required this.sub,
    required this.price,
    this.flag,
    this.was,
    this.badge,
  });

  final bool selected;
  final VoidCallback onTap;
  final String name;
  final String sub;
  final String price;
  final String? flag;
  final String? was;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Pressable(
        onTap: onTap,
        scale: 0.985,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              constraints: const BoxConstraints(minHeight: 70),
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              decoration: BoxDecoration(
                color: selected ? AppColors.primaryTint : AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.control),
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.strokeQuiet,
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  _Radio(on: selected),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name, style: AppText.rowTitleLg),
                        const SizedBox(height: 2),
                        Text(sub, style: AppText.meta),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(price, style: AppText.rowTitleLg),
                      if (was != null)
                        Text(
                          was!,
                          style: AppText.metaSm.copyWith(
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      if (badge != null) ...[
                        const SizedBox(height: 3),
                        _Chip(label: badge!, on: true),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            if (flag != null)
              Positioned(
                left: 14,
                top: -11,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.coinInk,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    flag!.toUpperCase(),
                    style: AppText.micro.copyWith(
                      color: AppColors.textOnPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    super.key,
    required this.selected,
    required this.onTap,
    required this.name,
    required this.price,
    required this.sub,
    required this.chip,
    required this.chipOn,
    this.flag,
    this.was,
  });

  final bool selected;
  final VoidCallback onTap;
  final String name;
  final String price;
  final String sub;
  final String chip;
  final bool chipOn;
  final String? flag;

  /// The full price, struck through next to a discounted [price].
  final String? was;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Pressable(
        onTap: onTap,
        scale: 0.98,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.fromLTRB(14, 18, 14, 14),
              decoration: BoxDecoration(
                color: selected ? AppColors.primaryTint : AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.control),
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.strokeQuiet,
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppText.rowTitleStrong),
                  Text(price, style: AppText.title2),
                  if (was != null)
                    Text(
                      was!,
                      style: AppText.metaSm.copyWith(
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  Text(sub, style: AppText.meta),
                  const SizedBox(height: 10),
                  _Chip(label: chip, on: chipOn),
                ],
              ),
            ),
            if (flag != null)
              Positioned(
                left: 12,
                top: -11,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.coinInk,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    flag!,
                    style: AppText.micro.copyWith(
                      color: AppColors.textOnPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.on});

  final String label;
  final bool on;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: on ? AppColors.successBg : AppColors.fill,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        style: AppText.metaSm.copyWith(
          color: on ? AppColors.successDeep : AppColors.textSecondary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Radio extends StatelessWidget {
  const _Radio({required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        border: Border.all(
          color: on ? AppColors.primary : AppColors.strokeQuiet,
          width: on ? 7 : 2,
        ),
      ),
    );
  }
}

class _Outcome extends StatelessWidget {
  const _Outcome({
    required this.label,
    required this.value,
    required this.body,
    this.dark = false,
  });

  final String label;
  final String value;
  final String body;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final ink = dark ? AppColors.textOnPrimary : AppColors.ink;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: dark ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.panel),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppText.metaSm.copyWith(
              fontWeight: FontWeight.w700,
              color: dark ? AppColors.primaryPale : AppColors.coinInk,
            ),
          ),
          const SizedBox(height: 4),
          Text(value, style: AppText.title1.copyWith(color: ink)),
          const SizedBox(height: 4),
          Text(
            body,
            style: AppText.meta.copyWith(
              color: dark ? AppColors.primaryPale : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
