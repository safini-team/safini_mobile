import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/analytics/creator_attribution.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/subscription/pro_cubit.dart';

/// Where a signed-in account goes: the child or parent home, the role
/// chooser for a new account, or, when this phone holds onboarding answers
/// and the account has no family yet, the setup that turns them into one
/// (SAF-298). Splash, sign-in and onboarding all route through here.
Future<void> routeSignedIn(BuildContext context, String? accountType) async {
  final router = context.router;
  final store = getIt.isRegistered<IntroStore>() ? getIt<IntroStore>() : null;
  await store?.markSignedIn();
  final pending = store?.pending;
  final wantsChild = store?.wantsChild ?? false;
  if (wantsChild) await store?.setWantsChild(false);

  FunnelAnalytics.shared?.role = accountType == 'child' ? 'child' : 'parent';
  if (accountType != 'child') unawaited(_sendAttribution());

  switch (accountType) {
    case 'child':
      if (pending != null) await store?.clear();
      router.replace(const NamedRoute('childHome'));
    case 'parent':
      if (!context.mounted) return;
      final family = context.read<ParentFamilyCubit>();
      await family.loadCurrentFamily(refresh: true);
      if (!context.mounted) return;
      final auth = context.read<AuthSessionCubit>().state;
      if (auth.status == AuthSessionStatus.unauthenticated) {
        router.replace(const NamedRoute('login'));
        return;
      }
      if (pending != null && !family.state.hasFamily) {
        router.replaceAll([const NamedRoute('introSetup')]);
        return;
      }
      // An existing family keeps what it has; the answers were for a new one.
      if (pending != null) await store?.clear();
      if (store != null && store.paywallDue && await _stillNeedsPro()) {
        router.replaceAll([const NamedRoute('trial')]);
        return;
      }
      router.replace(const NamedRoute('parentHome'));
    default:
      // "I'm a child" on the welcome: straight to the parent's code (SAF-307).
      if (wantsChild) {
        router.replaceAll([const NamedRoute('enterInviteCode')]);
      } else if (pending != null) {
        router.replaceAll([const NamedRoute('introSetup')]);
      } else {
        router.replace(const NamedRoute('roleSelection'));
      }
  }
}

/// A hard paywall was left open (SAF-302): it comes back unless the family
/// got Pro since, from this phone or another parent.
Future<bool> _stillNeedsPro() async {
  if (!sellsInApp()) return false;
  final pro = getIt<ProCubit>();
  await pro.refresh();
  if (pro.state.isPro) {
    await getIt<IntroStore>().setPaywallDue(false);
    return false;
  }
  return true;
}

/// The creator code or Play referrer this phone came with goes to the
/// signed-in parent's account once (SAF-143). Never blocks routing.
Future<void> _sendAttribution() async {
  if (!getIt.isRegistered<CreatorAttribution>() || !getIt.isRegistered<Dio>()) {
    return;
  }
  final installId = await FunnelAnalytics.shared?.installId();
  await getIt<CreatorAttribution>().sendAfterSignIn(
    getIt<Dio>(),
    installId: installId,
  );
}
