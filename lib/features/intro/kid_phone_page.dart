import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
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

/// Right after onboarding's setup: which phone the kid uses. iPhone kid mode
/// is in beta, so an iPhone answer says so and skips the paywall; Pro for
/// iPhone is not on sale yet. The answer is kept on the family for the
/// funnel. Free Pro comes from the server once the kid's iPhone connects,
/// never from this answer.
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
  final _scroll = ScrollController();
  Timer? _reveal;
  ChildPhone? _phone;

  @override
  void initState() {
    super.initState();
    trackFunnel(FunnelEvent.onboardingStep, step: 'kid_phone');
  }

  @override
  void dispose() {
    _reveal?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _pick(ChildPhone phone) {
    setState(() => _phone = phone);
    if (phone != ChildPhone.iphone) return;
    // The beta note can open below the fold (Russian, small iPhones): bring
    // it up once it has grown in.
    _reveal?.cancel();
    _reveal = Timer(const Duration(milliseconds: 240), () {
      if (!mounted || !_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    });
  }

  bool get _sells =>
      widget.sells ??
      (getIt.isRegistered<ProCubit>() && getIt<ProCubit>().canSell);

  Future<void> _sendToApi(ChildPhone phone) => getIt<Dio>().put<void>(
    '/v1/families/current/kid-phone',
    data: {'platform': phone == ChildPhone.iphone ? 'ios' : 'android'},
  );

  void _continue() {
    final phone = _phone;
    if (phone == null) return;
    // Fire-and-forget: a lost answer must never hold up onboarding.
    unawaited(
      (widget.send ?? _sendToApi)(phone).catchError((Object error) {
        debugPrint('kid phone answer not sent: ${error.runtimeType}');
      }),
    );
    final router = context.router;
    if (phone == ChildPhone.android && _sells) {
      router.replaceAll([NamedRoute('trial', args: widget.plan)]);
      return;
    }
    if (getIt.isRegistered<IntroStore>()) {
      unawaited(getIt<IntroStore>().setPaywallDue(false));
    }
    router.replaceAll([const NamedRoute('parentHome')]);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final name = widget.plan?.name.trim() ?? '';
    return Scaffold(
      backgroundColor: AppColors.bgParent,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  24,
                  AppSpacing.xl,
                  24,
                ),
                child: Column(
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
                      (ChildPhone.iphone, s.obIphone, Icons.apple_rounded),
                      (ChildPhone.android, s.obAndroid, Icons.android_rounded),
                    ]) ...[
                      IntroOption(
                        key: ValueKey('kidPhone.${phone.name}'),
                        selected: _phone == phone,
                        onTap: () => _pick(phone),
                        child: Row(
                          children: [
                            Icon(icon, size: 26, color: AppColors.ink),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(label, style: AppText.rowTitleLg),
                            ),
                            IntroRadio(on: _phone == phone),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: _phone == ChildPhone.iphone
                          ? const Padding(
                              padding: EdgeInsets.only(top: 8),
                              child: _IphoneBeta(),
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                  ],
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
                  onTap: _continue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What an iPhone family gets for now: beta kid mode, Pro free once the
/// kid's iPhone connects, and word when Pro for iPhone is ready.
class _IphoneBeta extends StatelessWidget {
  const _IphoneBeta();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      key: const ValueKey('kidPhone.beta'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryTint,
        borderRadius: BorderRadius.circular(AppRadius.control),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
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
          const SizedBox(height: 10),
          Text(s.introIphoneBetaTitle, style: AppText.title3),
          const SizedBox(height: 6),
          Text(s.introIphoneBetaBody, style: AppText.body),
          const SizedBox(height: 8),
          Text(s.introIphoneBetaPro, style: AppText.body),
          const SizedBox(height: 8),
          Text(
            s.introIphoneBetaStayTuned,
            style: AppText.body.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
