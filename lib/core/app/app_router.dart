import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/config/platform_support.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/invites/invite_link.dart';
import 'package:safini/core/invites/pending_invite.dart';
import 'package:safini/core/notifications/push_deep_links.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/features/common/auth/presentation/pages/child_coming_soon_page.dart';
import 'package:safini/features/common/auth/presentation/pages/create_family_page.dart';
import 'package:safini/features/common/auth/presentation/pages/enter_invite_code_page.dart';
import 'package:safini/features/common/auth/presentation/pages/family_decision_page.dart';
import 'package:safini/features/common/auth/presentation/pages/login_page.dart';
import 'package:safini/features/common/auth/presentation/pages/join_family_page.dart';
import 'package:safini/features/common/auth/presentation/pages/role_selection_page.dart';
import 'package:safini/features/common/profile/presentation/pages/edit_profile_page.dart';
import 'package:safini/features/common/splash/splash_screen.dart';
import 'package:safini/features/child/presentation/screens/main/child_main_screen.dart';
import 'package:safini/features/intro/intro_page.dart';
import 'package:safini/features/invites/invite_page.dart';
import 'package:safini/features/intro/intro_setup_page.dart';
import 'package:safini/features/intro/kid_phone_page.dart';
import 'package:safini/features/intro/trial_flow_page.dart';
import 'package:safini/features/child/presentation/screens/avatar/child_avatar_customizer_screen.dart';
import 'package:safini/features/parent/presentation/screens/family/add_child_page.dart';
import 'package:safini/features/parent/presentation/screens/main/parent_main_screen.dart';
import 'package:safini/features/parent/presentation/screens/app_lock/parent_app_lock_settings_screen.dart';
import 'package:safini/features/parent/presentation/screens/settings/parent_settings_screen.dart';
import 'package:safini/features/subscription/paywall_config.dart';
import 'package:safini/features/subscription/paywall_screen.dart';
import 'package:safini/features/subscription/paywall_v3.dart';

class AppRouter {
  late final RootStackRouter _router = RootStackRouter.build(
    routes: [
      NamedRouteDef(
        name: 'splash',
        path: '/',
        builder: (context, data) => const SplashScreen(),
      ),
      NamedRouteDef(
        name: 'login',
        path: '/login',
        builder: (context, data) => const LoginPage(),
      ),
      NamedRouteDef(
        name: 'intro',
        path: '/welcome',
        builder: (context, data) => const IntroPage(),
      ),
      NamedRouteDef(
        name: 'introSetup',
        path: '/setting-up',
        builder: (context, data) => const IntroSetupPage(),
      ),
      NamedRouteDef(
        name: 'kidPhone',
        path: '/kid-phone',
        builder: (context, data) =>
            KidPhonePage(plan: data.argsAs<PaywallPlan?>(orElse: () => null)),
      ),
      NamedRouteDef(
        name: 'trial',
        path: '/try-pro',
        builder: (context, data) =>
            TrialFlowPage(plan: data.argsAs<PaywallPlan?>(orElse: () => null)),
      ),
      NamedRouteDef(
        name: 'roleSelection',
        path: '/role-selection',
        builder: (context, data) => const RoleSelectionPage(),
      ),
      NamedRouteDef(
        name: 'familyDecision',
        path: '/family-decision',
        builder: (context, data) => const FamilyDecisionPage(),
      ),
      NamedRouteDef(
        name: 'createFamily',
        path: '/create-family',
        builder: (context, data) => const CreateFamilyPage(),
      ),
      NamedRouteDef(
        name: 'joinFamily',
        path: '/join-family',
        builder: (context, data) => const JoinFamilyPage(),
      ),
      NamedRouteDef(
        name: 'enterInviteCode',
        path: '/enter-invite-code',
        builder: (context, data) => const EnterInviteCodePage(),
      ),
      NamedRouteDef(
        name: 'invite',
        path: '/invite',
        builder: (context, data) => const InvitePage(),
      ),
      NamedRouteDef(
        name: 'editProfile',
        path: '/edit-profile',
        builder: (context, data) => const EditProfilePage(),
      ),
      NamedRouteDef(
        name: 'childHome',
        path: '/child-home',
        // Every way into child mode passes through here - sign-in, a restored
        // session, the invite claim, a deep link - so iOS is gated once.
        builder: (context, data) => ChildModeAvailability(
          builder: (context, available) =>
              available ? const ChildMainScreen() : const ChildComingSoonPage(),
        ),
      ),
      NamedRouteDef(
        name: 'parentHome',
        path: '/parent-home',
        builder: (context, data) => const ParentMainScreen(),
      ),
      NamedRouteDef(
        name: 'addChild',
        path: '/add-child',
        builder: (context, data) => const AddChildPage(),
      ),
      NamedRouteDef(
        name: 'avatar',
        path: '/avatar',
        builder: (context, data) => const ChildAvatarCustomizerScreen(),
      ),
      NamedRouteDef(
        name: 'parentSettings',
        path: '/parent-settings',
        builder: (context, data) => const ParentSettingsScreen(),
      ),
      NamedRouteDef(
        name: 'paywall',
        path: '/safini-pro',
        builder: (context, data) => PaywallScreen(
          placement: data.argsAs<ProPlacement>(
            orElse: () => ProPlacement.settings,
          ),
        ),
      ),
      NamedRouteDef(
        name: 'parentAppLock',
        path: '/parent-app-lock',
        builder: (context, data) => const ParentAppLockSettingsScreen(),
      ),
    ],
  );

  RouterConfig<Object> config() {
    return _router.config(
      deepLinkBuilder: _deepLink,
      navigatorObservers: () => [FunnelRouteObserver()],
    );
  }

  DeepLink _deepLink(PlatformDeepLink deepLink) {
    final path =
        protectionRouteFor(deepLink.uri) ?? inviteRouteFor(deepLink.uri);
    return path == null ? deepLink : DeepLink.path(path);
  }

  /// An invite link (`https://safini.fun/join/<kind>/<code>`) is parked and
  /// enters through the splash screen like a tapped alert: only the splash
  /// knows whether this phone is signed in. The confirm screen takes it from
  /// there; the link itself never joins anyone.
  ///
  /// Returns null for every other link.
  @visibleForTesting
  static String? inviteRouteFor(Uri uri) {
    final invite = InviteLink.parse(uri);
    if (invite == null) return null;
    getIt<PendingInvite>().park(invite);
    return '/';
  }

  /// `safini://children/<id>/protection` always enters through the splash
  /// screen, which is the only place that knows whether this device is signed
  /// in, and as whom. The child id is parked for the Apps tab to pick up.
  ///
  /// Returns null for every other link, including the OAuth callbacks Supabase
  /// and Google Sign-In rely on, which must reach their own handlers untouched.
  @visibleForTesting
  static String? protectionRouteFor(Uri uri) {
    final childId = PushDeepLinks.parseChildId(uri);
    if (childId == null) return null;
    getIt<PushDeepLinks>().open(
      PushTarget(PushDestination.parentLimits, childId: childId),
    );
    return '/';
  }

  void navigateToSplash() => _router.navigatePath('/');
}
