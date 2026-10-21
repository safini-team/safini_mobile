import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/fini/onboarding/fini_onboarding.dart';
import 'package:safini/features/intro/intro_option.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/subscription/paywall_v3.dart';
import 'package:safini/features/subscription/pro_cubit.dart';

/// Right after onboarding's setup: which phone the kid uses. An iPhone
/// answer is followed by a beta note: kid mode on iPhone is in beta and Pro
/// is not sold for it yet, so there is no paywall and the family stays on the
/// free plan. The answer is kept on the family for the funnel.
class KidPhonePage extends StatefulWidget {
  const KidPhonePage({super.key, this.plan, this.sells, this.send});

  final PaywallPlan? plan;

  /// Whether this phone sells Pro in the app. Tests fix it; the app asks
  /// the shared [ProCubit].
  final bool? sells;

  /// Stores the answer. Tests capture it; the app PUTs it to the API.
  final Future<void> Function(ChildPhone phone)? send;

  @override
  State<KidPhonePage> createState() => _KidPhonePageState();
}

class _KidPhonePageState extends State<KidPhonePage> {
  ChildPhone? _phone;
  bool _beta = false;

  @override
  void initState() {
    super.initState();
    trackFunnel(FunnelEvent.onboardingStep, step: 'kid_phone');
  }

  bool get _sells =>
      widget.sells ??
      (getIt.isRegistered<ProCubit>() && getIt<ProCubit>().canSell);

  Future<void> _sendToApi(ChildPhone phone) => getIt<Dio>().put<void>(
    '/v1/families/current/kid-phone',
    data: {'platform': phone == ChildPhone.iphone ? 'ios' : 'android'},
  );

  void _answer() {
    final phone = _phone;
    if (phone == null) return;
    // Fire-and-forget: a lost answer must never hold up onboarding.
    unawaited(
      (widget.send ?? _sendToApi)(phone).catchError((Object error) {
        debugPrint('kid phone answer not sent: ${error.runtimeType}');
      }),
    );
    if (phone == ChildPhone.iphone) {
      trackFunnel(FunnelEvent.onboardingStep, step: 'iphone_beta');
      setState(() => _beta = true);
      return;
    }
    if (_sells) {
      context.router.replaceAll([NamedRoute('trial', args: widget.plan)]);
      return;
    }
    _home();
  }

  void _home() {
    if (getIt.isRegistered<IntroStore>()) {
      unawaited(getIt<IntroStore>().setPaywallDue(false));
    }
    context.router.replaceAll([const NamedRoute('parentHome')]);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _beta) setState(() => _beta = false);
      },
      child: Scaffold(
        backgroundColor: AppColors.bgParent,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    24,
                    AppSpacing.xl,
                    24,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: _beta
                        ? const _IphoneBeta(key: ValueKey('kidPhone.beta'))
                        : _question(s),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  8,
                  AppSpacing.xl,
                  12,
                ),
                child: Semantics(
                  identifier: 'kidPhone.next',
                  container: true,
                  child: DsPrimaryButton(
                    key: const ValueKey('kidPhone.next'),
                    label: s.continueAction,
                    enabled: _phone != null,
                    onTap: _beta ? _home : _answer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _question(S s) {
    final name = widget.plan?.name.trim() ?? '';
    return Column(
      key: const ValueKey('kidPhone.question'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(child: Fini(size: 96, pose: FiniPose.point)),
        const SizedBox(height: 16),
        Text(
          name.isEmpty
              ? s.introKidPhoneTitleNoName
              : s.introKidPhoneTitle(name),
          style: AppText.title1,
        ),
        const SizedBox(height: 10),
        Text(s.introKidPhoneBody, style: AppText.subtitle),
        const SizedBox(height: 24),
        for (final (phone, label, icon) in [
          (ChildPhone.android, s.obAndroid, Icons.android_rounded),
          (ChildPhone.iphone, s.obIphone, Icons.apple_rounded),
        ]) ...[
          IntroOption(
            key: ValueKey('kidPhone.${phone.name}'),
            selected: _phone == phone,
            onTap: () => setState(() => _phone = phone),
            child: Row(
              children: [
                Icon(icon, size: 26, color: AppColors.ink),
                const SizedBox(width: 12),
                Expanded(child: Text(label, style: AppText.rowTitleLg)),
                IntroRadio(on: _phone == phone),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

/// After an iPhone answer: kid mode is a beta, tasks and app limits are there
/// to try, Pro for iPhone is on its way.
class _IphoneBeta extends StatelessWidget {
  const _IphoneBeta({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Center(child: Fini(size: 96, pose: FiniPose.wave)),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              s.introIphoneBetaBadge,
              style: AppText.metaSm.copyWith(
                color: AppColors.textOnPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(s.introIphoneBetaTitle, style: AppText.title1),
        const SizedBox(height: 10),
        Text(s.introIphoneBetaBody, style: AppText.subtitle),
        const SizedBox(height: 10),
        Text(s.introIphoneBetaPro, style: AppText.subtitle),
        const SizedBox(height: 16),
        Text(
          s.introIphoneBetaStayTuned,
          style: AppText.subtitle.copyWith(
            color: AppColors.ink,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
