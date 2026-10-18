import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';

/// Where a signed-in account goes: the child or parent home, the role
/// chooser for a new account, or, when this phone holds onboarding answers
/// and the account has no family yet, the setup that turns them into one
/// (SAF-298). Splash, sign-in and onboarding all route through here.
Future<void> routeSignedIn(BuildContext context, String? accountType) async {
  final router = context.router;
  final store = getIt.isRegistered<IntroStore>() ? getIt<IntroStore>() : null;
  await store?.markSignedIn();
  final pending = store?.pending;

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
      router.replace(const NamedRoute('parentHome'));
    default:
      if (pending != null) {
        router.replaceAll([const NamedRoute('introSetup')]);
      } else {
        router.replace(const NamedRoute('roleSelection'));
      }
  }
}
