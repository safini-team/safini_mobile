import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/invites/pending_invite.dart';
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

  // A tapped invite link comes first, whoever is signed in: its screen
  // either asks them to accept or says why this account cannot.
  if (hasPendingInvite()) {
    router.replaceAll([const NamedRoute('invite')]);
    return;
  }

  final pending = store?.pending;
  final wantsChild = store?.wantsChild ?? false;
  if (wantsChild) await store?.setWantsChild(false);

  final role = funnelRole(
    accountType,
    wantsChild: wantsChild,
    hasAnswers: pending != null,
  );
  if (role != null) FunnelAnalytics.shared?.role = role;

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

bool hasPendingInvite() =>
    getIt.isRegistered<PendingInvite>() && getIt<PendingInvite>().hasPending;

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

/// The funnel role of a signed-in account, or null while it is neither: a
/// kid who tapped "I'm a child" signs in before entering the parent's code,
/// and a returning account without a family has not chosen yet.
String? funnelRole(
  String? accountType, {
  required bool wantsChild,
  required bool hasAnswers,
}) => switch (accountType) {
  'child' => 'child',
  'parent' => 'parent',
  _ when wantsChild => 'child',
  _ when hasAnswers => 'parent',
  _ => null,
};
