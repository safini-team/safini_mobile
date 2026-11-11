import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/config/platform_support.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/invites/invite_failure.dart';
import 'package:safini/core/invites/invite_link.dart';
import 'package:safini/core/invites/pending_invite.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/common/auth/presentation/cubit/child_claim_cubit.dart';
import 'package:safini/features/common/auth/presentation/pages/child_coming_soon_page.dart';
import 'package:safini/features/intro/after_sign_in.dart';
import 'package:safini/features/intro/intro_store.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/parent/presentation/widgets/family/family_sheets.dart';
import 'package:safini/features/subscription/free_limit.dart';

/// Why this phone or account cannot take the invite at all, known before
/// asking the server.
enum InviteBlock {
  childModeOff,
  alreadyParent,
  parentOnChildLink,
  alreadyChild,
}

/// What the confirm screen shows for [invite], given who is signed in.
/// Null means the invite can be offered.
InviteBlock? inviteBlockFor(
  InviteLink invite, {
  required String? accountType,
  required bool childModeAvailable,
}) {
  if (accountType == 'child') return InviteBlock.alreadyChild;
  if (accountType == 'parent') {
    return invite.kind == InviteKind.parent
        ? InviteBlock.alreadyParent
        : InviteBlock.parentOnChildLink;
  }
  if (invite.kind == InviteKind.child && !childModeAvailable) {
    return InviteBlock.childModeOff;
  }
  return null;
}

/// Where a tapped invite link lands: what the invite is, and one button to
/// accept it.
///
/// A link never joins anyone by itself. Otherwise a link sent to the wrong
/// person, or sent on purpose by a stranger, would put a phone under someone
/// else's parental controls with a single tap.
class InvitePage extends StatefulWidget {
  const InvitePage({super.key});

  @override
  State<InvitePage> createState() => _InvitePageState();
}

class _InvitePageState extends State<InvitePage> {
  late final PendingInvite _store = getIt<PendingInvite>();
  late final InviteLink? _invite = _store.current;

  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    // Opened without an invite (a stale route): nothing to show.
    if (_invite == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _leave());
    }
  }

  @override
  Widget build(BuildContext context) {
    final invite = _invite;
    if (invite == null) {
      return const Scaffold(backgroundColor: AppColors.bgParent);
    }
    return BlocBuilder<AuthSessionCubit, AuthSessionState>(
      builder: (context, auth) => ChildModeAvailability(
        builder: (context, childModeAvailable) => Scaffold(
          backgroundColor: AppColors.bgParent,
          body: DsScreenEntrance(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 28, 22, 40),
                child: _content(
                  context,
                  invite,
                  signedIn: auth.status == AuthSessionStatus.authenticated,
                  block: inviteBlockFor(
                    invite,
                    accountType: auth.status == AuthSessionStatus.authenticated
                        ? auth.accountType
                        : null,
                    childModeAvailable: childModeAvailable,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(
    BuildContext context,
    InviteLink invite, {
    required bool signedIn,
    required InviteBlock? block,
  }) {
    final s = S.of(context);
    if (block != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (block == InviteBlock.childModeOff)
            ChildComingSoonMessage(s: s, compact: true)
          else
            Text(switch (block) {
              InviteBlock.alreadyParent => s.inviteAlreadyParent,
              InviteBlock.parentOnChildLink => s.inviteParentOnChildLink,
              _ => s.inviteAlreadyChild,
            }, style: AppText.title3),
          const SizedBox(height: 26),
          DsPrimaryButton(
            key: const ValueKey('invite-dismiss'),
            label: signedIn ? s.continueAction : s.ok,
            onTap: _leave,
          ),
        ],
      );
    }

    final isChild = invite.kind == InviteKind.child;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          isChild ? s.inviteChildTitle : s.inviteParentTitle,
          style: AppText.title1,
        ),
        const SizedBox(height: 10),
        Text(
          isChild ? s.inviteChildBody : s.inviteParentBody,
          style: AppText.bodyRegular,
        ),
        const SizedBox(height: 22),
        DsCodePanel(caption: s.inviteCodeCaption, code: invite.code),
        if (_error != null) ...[
          const SizedBox(height: 16),
          Text(
            _error!,
            key: const ValueKey('invite-error'),
            textAlign: TextAlign.center,
            style: AppText.metaSm.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.dangerDeep,
            ),
          ),
        ],
        const SizedBox(height: 22),
        DsPrimaryButton(
          key: const ValueKey('invite-accept'),
          label: !signedIn
              ? s.inviteSignInAction
              : isChild
              ? s.inviteConnectAction
              : s.inviteJoinAction,
          busy: _busy,
          onTap: signedIn ? () => _accept(invite) : _signIn,
        ),
        const SizedBox(height: 9),
        DsPrimaryButton.secondary(
          key: const ValueKey('invite-dismiss'),
          label: s.inviteNotNow,
          enabled: !_busy,
          onTap: _leave,
        ),
      ],
    );
  }

  /// Sign-in comes back through `routeSignedIn`, which opens this screen
  /// again while the invite is still pending.
  void _signIn() => context.router.push(const NamedRoute('login'));

  Future<void> _accept(InviteLink invite) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final failure = invite.kind == InviteKind.child
        ? await context.read<ChildClaimCubit>().claimChild(invite.code)
        : await context.read<ParentFamilyCubit>().joinFamily(invite.code);
    if (!mounted) return;

    if (failure != null) {
      if (failure is UnauthorizedFailure) {
        context.router.replaceAll([const NamedRoute('login')]);
        return;
      }
      setState(() {
        _busy = false;
        _error = _messageFor(S.of(context), failure);
      });
      return;
    }

    await _store.clear();
    // The parent's onboarding answers were for a family of their own.
    if (invite.kind == InviteKind.parent && getIt.isRegistered<IntroStore>()) {
      await getIt<IntroStore>().clear();
    }
    if (!mounted) return;
    final router = context.router;
    final auth = context.read<AuthSessionCubit>();
    await auth.retryFetchProfile();
    if (auth.state.status == AuthSessionStatus.unauthenticated &&
        auth.state.isUnauthorized) {
      return;
    }
    // The backend can lag on `account_type`, but the invite was accepted, so
    // go by what it was for.
    router.replaceAll([
      NamedRoute(invite.kind == InviteKind.child ? 'childHome' : 'parentHome'),
    ]);
  }

  String _messageFor(S s, Failure failure) {
    if (failure is InviteFailure) {
      return switch (failure.reason) {
        InviteError.notFound || InviteError.expired => s.inviteExpired,
        InviteError.alreadyInFamily => s.inviteAlreadyParent,
        InviteError.alreadyChild => s.inviteAlreadyChild,
        InviteError.parentAccount => s.inviteParentOnChildLink,
      };
    }
    if (failure is FreeLimitFailure) return s.inviteFamilyFull;
    if (failure is NetworkFailure) return s.networkError;
    // An older server refuses without naming the reason; a refused code is
    // nearly always an expired or used one.
    if (failure is ValidationFailure) return s.inviteExpired;
    return s.inviteFailed;
  }

  /// Declined, or not possible here: forget the invite and carry on to
  /// wherever this phone would have opened without it.
  Future<void> _leave() async {
    await _store.clear();
    if (!mounted) return;
    final auth = context.read<AuthSessionCubit>().state;
    if (auth.status == AuthSessionStatus.authenticated) {
      await routeSignedIn(context, auth.accountType);
    } else {
      context.router.replaceAll([const NamedRoute('intro')]);
    }
  }
}
