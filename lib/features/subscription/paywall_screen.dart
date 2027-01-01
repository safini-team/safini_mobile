import 'package:auto_route/auto_route.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:purchases_flutter/purchases_flutter.dart' show Offering;
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/analytics/meta_app_events.dart';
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
import 'package:safini/features/subscription/paywall_v3.dart';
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
Future<void> openProOnWeb(
  BuildContext context, {
  bool manage = false,
  ProPeriod? period,
}) async {
  final lang = Localizations.localeOf(context).languageCode;
  final url = await context.read<ProCubit>().webLink(
    manage: manage,
    lang: lang,
    period: period,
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
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final pro = context.read<ProCubit>();
    pro.paywallOpened();
    pro.refresh();
    pro.loadOffers(placement: widget.placement);
    trackFunnel(FunnelEvent.paywallView, step: widget.placement.name);
    trackMetaEvent(MetaEvent.paywallViewed);
  }

  void _close() {
    trackMetaEvent(MetaEvent.paywallClosed);
    trackFunnel(FunnelEvent.paywallDismiss, step: widget.placement.name);
    context.router.maybePop();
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

  void _onNotice(BuildContext context, ProState state) =>
      showProNotice(context, state.notice);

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
          final session = pro.sessionVersion;
          if (state.config.renderer == PaywallRenderer.revenueCat &&
              rcOffering is Offering &&
              pro.canSell &&
              pro.currentUserId() != null &&
              state.plan != null &&
              !state.loadingOffers &&
              !state.offersFailed &&
              !state.isPro) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted && pro.isCurrentSession(session)) pro.paywallShown();
            });
            return RevenueCatPaywall(
              offering: rcOffering,
              onPurchased: pro.purchasedOnPaywall,
              onRestored: pro.restoredOnPaywall,
              onError: pro.paywallFailed,
              onPending: pro.paywallPending,
              onPurchaseStarted: pro.paywallPurchaseStarted,
              onPurchaseCancelled: pro.paywallPurchaseCancelled,
              isCurrentSession: () => pro.isCurrentSession(session),
              busy: state.busy || state.awaitingConfirmation,
              onClose: _close,
            );
          }
          // iPhone sells through the v3 paywall (SAF-299), 14A or 14B as
          // RevenueCat says; Android buys on the web below.
          if (pro.canSell && !state.isPro) {
            return ProPaywallV3(
              layout: state.config.layout,
              onClose: _close,
              footer: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 10),
                  ProLegalLinks(
                    onRestore: state.busy
                        ? null
                        : () => context.read<ProCubit>().restore(),
                  ),
                  const SizedBox(height: 18),
                  const ProPromoCode(),
                ],
              ),
            );
          }
          return Column(
            children: [
              DsNavBar(
                // Android manages the plan on the web (SAF-304).
                title: pro.canSell ? s.proTitle : s.planAccountTitle,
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
                          Text(s.proWebLede, style: AppText.bodyRegular),
                          const SizedBox(height: 14),
                          DsPrimaryButton(
                            label: s.proBuyOnWeb,
                            busy: state.busy,
                            enabled: !state.busy,
                            onTap: () => openProOnWeb(context),
                          ),
                          const SizedBox(height: 22),
                          const ProPromoCode(),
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
      s.proFeaturePlaces,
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

/// A code the team shared gives the family Pro for a while (API
/// `POST /v1/billing/promo-codes/redeem`). The only way to Pro on Android.
/// On iPhone a code the API does not know can be a RevenueCat discount
/// code instead, and Apple's own offer codes open from the link below.
class ProPromoCode extends StatefulWidget {
  const ProPromoCode({super.key});

  @override
  State<ProPromoCode> createState() => _ProPromoCodeState();
}

class _ProPromoCodeState extends State<ProPromoCode> {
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
    if (!mounted) return;
    if (error == null) _code.clear();
    setState(() => _error = error);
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
    final canSell = context.read<ProCubit>().canSell;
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
        if (canSell)
          TextButton(
            onPressed: busy
                ? null
                : () => context.read<ProCubit>().redeemOfferCode(),
            child: Text(s.promoRedeemAppStore, style: AppText.link),
          ),
      ],
    );
  }
}

class ProLegalLinks extends StatelessWidget {
  const ProLegalLinks({
    super.key,
    required this.onRestore,
    this.restore = true,
  });

  final VoidCallback? onRestore;

  /// False on Android: there is no store purchase to restore.
  final bool restore;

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
        if (restore) link(s.proRestore, onRestore),
        link(s.proTerms, () => _open(context, AppConstants.termsOfUseUrl)),
        link(
          s.privacyPolicy,
          () => _open(context, AppConstants.privacyPolicyUrl),
        ),
      ],
    );
  }
}

/// What a purchase, restore or code came to, as a snack bar. Every paywall
/// shows the same ones, onboarding's too (SAF-309).
void showProNotice(BuildContext context, ProNotice notice) {
  final s = S.of(context);
  switch (notice) {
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
    case ProNotice.discountApplied:
      AppSnackBar.success(context, s.promoDiscountApplied);
    case ProNotice.giftApplied:
      AppSnackBar.success(context, s.giftApplied);
    case ProNotice.none:
      break;
  }
}

class _ActivePlan extends StatelessWidget {
  const _ActivePlan({required this.plan});

  final FamilyPlan plan;

  /// Apple's sheet inside the app, so a sandbox (TestFlight) subscription
  /// can be cancelled too; the App Store link only knows the real Apple ID.
  Future<void> _manage(BuildContext context) async {
    final pro = context.read<ProCubit>();
    if (await pro.manage()) return;
    await launchUrl(
      Uri.parse(plan.manageUrl ?? appleManageSubscriptionsUrl),
      mode: LaunchMode.externalApplication,
    );
  }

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
            onTap: () => _manage(context),
          ),
        ],
      ],
    );
  }
}
