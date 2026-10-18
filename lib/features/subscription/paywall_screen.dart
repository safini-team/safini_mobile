import 'package:auto_route/auto_route.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:purchases_flutter/purchases_flutter.dart' show Offering;
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_shadows.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/constants/app_constants.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/subscription/family_plan.dart';
import 'package:safini/features/subscription/paywall_config.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:safini/features/subscription/pro_store.dart';
import 'package:safini/features/subscription/revenuecat_paywall.dart';
import 'package:url_launcher/url_launcher.dart';

/// Apple's subscriptions page, where only the subscriber can cancel.
const String appleManageSubscriptionsUrl =
    'https://apps.apple.com/account/subscriptions';

/// Settings → Safini Pro (SAF-213). What Pro adds, both plans priced by the
/// App Store, and everything App Review asks of a paywall (guideline 3.1.2):
/// name, length and price of each plan, auto-renew terms, Terms of Use,
/// Privacy Policy and Restore Purchases.
///
/// Only what the app actually does is listed. Pro lifts the free limits of
/// one child, three controlled apps and three recurring tasks (SAF-158).
/// Opens safini.fun signed in as this parent. Never on iOS: the App Store
/// forbids sending buyers to the website.
Future<void> openProOnWeb(BuildContext context, {bool manage = false}) async {
  final lang = Localizations.localeOf(context).languageCode;
  final url = await context.read<ProCubit>().webLink(
    manage: manage,
    lang: lang,
  );
  final opened =
      url != null &&
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  if (!opened && context.mounted) {
    AppSnackBar.error(context, S.of(context).proWebFailed);
  }
}

/// Opens the paywall for [placement], so RevenueCat serves that spot's
/// offering and the back button names where the parent came from.
Future<void> openPaywall(BuildContext context, ProPlacement placement) =>
    context.router.push(NamedRoute('paywall', args: placement));

class PaywallScreen extends StatelessWidget {
  const PaywallScreen({
    super.key,
    this.cubit,
    this.placement = ProPlacement.settings,
  });

  /// Injected by tests; the app uses the shared one.
  final ProCubit? cubit;
  final ProPlacement placement;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit ?? getIt<ProCubit>(),
      child: _PaywallView(placement: placement),
    );
  }
}

class _PaywallView extends StatefulWidget {
  const _PaywallView({required this.placement});

  final ProPlacement placement;

  @override
  State<_PaywallView> createState() => _PaywallViewState();
}

class _PaywallViewState extends State<_PaywallView>
    with WidgetsBindingObserver {
  /// The plan the parent tapped; until then the one RevenueCat preselects.
  ProPeriod? _picked;

  ProPeriod _period(ProState state) => _picked ?? state.config.defaultPeriod;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final pro = context.read<ProCubit>();
    pro.refresh();
    if (pro.state.offers.isEmpty || pro.state.placement != widget.placement) {
      pro.loadOffers(placement: widget.placement);
    }
  }

  String _backLabel(S s) => switch (widget.placement) {
    ProPlacement.settings => s.settings,
    ProPlacement.finiPaused => 'Fini',
    ProPlacement.onboarding || ProPlacement.freeLimit => s.navBack,
  };

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Back from paying on safini.fun: the webhook has usually landed by now.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) context.read<ProCubit>().refresh();
  }

  void _onNotice(BuildContext context, ProState state) {
    final s = S.of(context);
    switch (state.notice) {
      case ProNotice.welcome:
        AppSnackBar.success(context, s.proWelcome);
      case ProNotice.restored:
        AppSnackBar.success(context, s.proRestored);
      case ProNotice.nothingToRestore:
        AppSnackBar.info(context, s.proNothingToRestore);
      case ProNotice.pending:
        AppSnackBar.info(context, s.proPending);
      case ProNotice.failed:
        AppSnackBar.error(context, s.proFailed);
      case ProNotice.activating:
        AppSnackBar.info(context, s.proActivating);
      case ProNotice.promoApplied:
        AppSnackBar.success(context, s.promoApplied);
      case ProNotice.none:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final pro = context.read<ProCubit>();

    return Scaffold(
      backgroundColor: AppColors.bgParent,
      body: BlocConsumer<ProCubit, ProState>(
        listenWhen: (previous, next) => previous.noticeSeq != next.noticeSeq,
        listener: _onNotice,
        builder: (context, state) {
          final rcOffering = state.offering;
          if (state.config.renderer == PaywallRenderer.revenueCat &&
              rcOffering is Offering &&
              pro.canSell &&
              pro.currentUserId() != null &&
              !state.isPro) {
            return RevenueCatPaywall(
              offering: rcOffering,
              onPurchased: pro.purchasedOnPaywall,
              onRestored: pro.restoredOnPaywall,
              onClose: () => context.router.maybePop(),
            );
          }
          final period = _period(state);
          return Column(
            children: [
              DsNavBar(
                title: s.proTitle,
                backLabel: _backLabel(s),
                onBack: () => context.router.maybePop(),
              ),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.gutter,
                    12,
                    AppSpacing.gutter,
                    32 + MediaQuery.viewPaddingOf(context).bottom,
                  ),
                  children: state.isPro
                      ? [_ActivePlan(plan: state.plan!)]
                      : [
                          Text(s.proHeadline, style: AppText.title1),
                          const SizedBox(height: 8),
                          Text(s.proLede, style: AppText.bodyRegular),
                          const SizedBox(height: 20),
                          const _Features(),
                          const SizedBox(height: 22),
                          if (context.read<ProCubit>().canSell) ...[
                            _Plans(
                              state: state,
                              selected: period,
                              onSelect: (period) =>
                                  setState(() => _picked = period),
                            ),
                            const SizedBox(height: 18),
                            DsPrimaryButton(
                              label: state.offer(period)?.trial != null
                                  ? s.proStartTrial
                                  : s.proSubscribe,
                              busy: state.busy,
                              enabled:
                                  state.offer(period) != null && !state.busy,
                              onTap: () => context.read<ProCubit>().buy(period),
                            ),
                            const SizedBox(height: 14),
                            if (state.offer(period)?.trial != null) ...[
                              Text(
                                s.proLegalTrial,
                                style: AppText.footnote,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 6),
                            ],
                            Text(
                              s.proLegal,
                              style: AppText.footnote,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            _LegalLinks(
                              onRestore: state.busy
                                  ? null
                                  : () => context.read<ProCubit>().restore(),
                            ),
                          ] else ...[
                            Text(s.proWebLede, style: AppText.bodyRegular),
                            const SizedBox(height: 14),
                            DsPrimaryButton(
                              label: s.proBuyOnWeb,
                              busy: state.busy,
                              enabled: !state.busy,
                              onTap: () => openProOnWeb(context),
                            ),
                          ],
                          const SizedBox(height: 22),
                          const _PromoCode(),
                        ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Features extends StatelessWidget {
  const _Features();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final features = [
      s.proFeatureChildren,
      s.proFeatureApps,
      s.proFeatureTasks,
      s.proFeatureParents,
      s.proFeatureFini,
    ];

    return DsCard(
      shadow: AppShadows.flat,
      radius: AppRadius.card,
      child: Column(
        children: [
          for (final (index, feature) in features.indexed)
            Padding(
              padding: EdgeInsets.only(top: index == 0 ? 0 : 12),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryTint,
                      shape: BoxShape.circle,
                    ),
                    child: AppIcons.check(color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(feature, style: AppText.rowTitle)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Plans extends StatelessWidget {
  const _Plans({
    required this.state,
    required this.selected,
    required this.onSelect,
  });

  final ProState state;
  final ProPeriod selected;
  final ValueChanged<ProPeriod> onSelect;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    if (state.offers.isEmpty) {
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

    final saving = state.yearlySavingPercent;
    return Column(
      children: [
        for (final period in const [ProPeriod.year, ProPeriod.month])
          if (state.offer(period) case final offer?)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _PlanTile(
                title: period == ProPeriod.year ? s.proYearly : s.proMonthly,
                price: _price(s, offer),
                badge: period == ProPeriod.year && saving != null
                    ? s.proSave(saving.toString())
                    : null,
                selected: selected == period,
                onTap: () => onSelect(period),
              ),
            ),
      ],
    );
  }
}

/// `$66.99 per year`, or `1 month free, then $66.99 per year` while this
/// Apple ID can still have the plan's trial.
String _price(S s, ProOffer offer) {
  final price = offer.period == ProPeriod.year
      ? s.proPerYear(offer.price)
      : s.proPerMonth(offer.price);
  final trial = offer.trial;
  if (trial == null) return price;
  final free = switch (trial.unit) {
    ProTrialUnit.day => s.proTrialDays(trial.count),
    ProTrialUnit.week => s.proTrialWeeks(trial.count),
    ProTrialUnit.month => s.proTrialMonths(trial.count),
    ProTrialUnit.year => s.proTrialYears(trial.count),
  };
  return s.proTrialThen(free, price);
}

class _PlanTile extends StatelessWidget {
  const _PlanTile({
    required this.title,
    required this.price,
    required this.selected,
    required this.onTap,
    this.badge,
  });

  final String title;
  final String price;
  final String? badge;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Pressable(
        onTap: onTap,
        scale: 0.985,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryTint : AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.strokeQuiet,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppText.rowTitleStrong),
                    const SizedBox(height: 3),
                    Text(price, style: AppText.body),
                  ],
                ),
              ),
              if (badge != null) DsPill.paid(label: badge!),
            ],
          ),
        ),
      ),
    );
  }
}

/// A code the team shared gives the family Pro for a while (API
/// `POST /v1/billing/promo-codes/redeem`). The only way to Pro on Android.
class _PromoCode extends StatefulWidget {
  const _PromoCode();

  @override
  State<_PromoCode> createState() => _PromoCodeState();
}

class _PromoCodeState extends State<_PromoCode> {
  final _code = TextEditingController();
  PromoError? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _apply() async {
    FocusScope.of(context).unfocus();
    final error = await context.read<ProCubit>().redeemPromo(_code.text);
    if (mounted) setState(() => _error = error);
  }

  String _message(S s, PromoError error) => switch (error) {
    PromoError.invalid => s.promoInvalid,
    PromoError.usedUp => s.promoUsedUp,
    PromoError.alreadyUsed => s.promoAlreadyUsed,
    PromoError.alreadyPro => s.promoAlreadyPro,
    PromoError.tooMany => s.promoTooMany,
    PromoError.failed => s.promoFailed,
  };

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final busy = context.select((ProCubit pro) => pro.state.busy);
    final error = _error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(s.promoTitle, style: AppText.section),
        const SizedBox(height: 8),
        DsCard(
          shadow: AppShadows.flat,
          radius: AppRadius.card,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _code,
                  decoration: DsFieldRow.decoration(s.promoHint),
                  style: AppText.rowTitleLg,
                  textCapitalization: TextCapitalization.characters,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.done,
                  onChanged: (_) {
                    if (_error != null) setState(() => _error = null);
                  },
                  onSubmitted: busy ? null : (_) => _apply(),
                ),
              ),
              DsInlineButton.quiet(
                label: s.promoApply,
                onTap: busy ? null : _apply,
              ),
            ],
          ),
        ),
        if (error != null) ...[
          const SizedBox(height: 8),
          Text(
            _message(s, error),
            style: AppText.footnote.copyWith(color: AppColors.danger),
          ),
        ],
      ],
    );
  }
}

class _LegalLinks extends StatelessWidget {
  const _LegalLinks({required this.onRestore});

  final VoidCallback? onRestore;

  Future<void> _open(BuildContext context, String url) => launchUrl(
    Uri.parse(
      AppConstants.localizedLegalUrl(
        url,
        Localizations.localeOf(context).languageCode,
      ),
    ),
    mode: LaunchMode.externalApplication,
  );

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    Widget link(String label, VoidCallback? onTap) => TextButton(
      onPressed: onTap,
      child: Text(label, style: AppText.link),
    );

    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        link(s.proRestore, onRestore),
        link(s.proTerms, () => _open(context, AppConstants.termsOfUseUrl)),
        link(
          s.privacyPolicy,
          () => _open(context, AppConstants.privacyPolicyUrl),
        ),
      ],
    );
  }
}

class _ActivePlan extends StatelessWidget {
  const _ActivePlan({required this.plan});

  final FamilyPlan plan;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final expires = plan.expiresAt;
    final date = expires == null
        ? null
        : DateFormat.yMMMd(locale).format(expires.toLocal());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DsCard.deep(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.proActiveTitle,
                style: AppText.title2.copyWith(color: AppColors.textOnPrimary),
              ),
              if (date != null) ...[
                const SizedBox(height: 6),
                Text(
                  plan.isTrial
                      ? s.proTrialUntil(date)
                      : plan.willRenew
                      ? s.proRenewsOn(date)
                      : s.proActiveUntil(date),
                  style: AppText.body.copyWith(color: AppColors.primaryPale),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 18),
        const _Features(),
        if (plan.paidByOtherParent) ...[
          const SizedBox(height: 18),
          Text(
            s.proPaidByOtherParent,
            style: AppText.body.copyWith(color: AppColors.textSecondary),
          ),
        ] else if (plan.source == 'paddle' && Platform.isAndroid) ...[
          const SizedBox(height: 18),
          DsPrimaryButton.secondary(
            label: s.proManageOnWeb,
            onTap: () => openProOnWeb(context, manage: true),
          ),
        ] else if (plan.source == 'apple') ...[
          const SizedBox(height: 18),
          DsPrimaryButton.secondary(
            label: s.proManage,
            onTap: () => launchUrl(
              Uri.parse(plan.manageUrl ?? appleManageSubscriptionsUrl),
              mode: LaunchMode.externalApplication,
            ),
          ),
        ],
      ],
    );
  }
}
