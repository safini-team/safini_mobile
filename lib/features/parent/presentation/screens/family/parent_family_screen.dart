import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:safini/core/invites/invite_link.dart';
import 'package:safini/core/invites/invite_share.dart';
import 'package:safini/core/app/locale_cubit.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/notifications/on_push.dart';
import 'package:safini/core/notifications/push_deep_links.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/models/domain/models/family_model.dart';
import 'package:safini/features/parent/presentation/cubit/parent_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_state.dart';
import 'package:safini/features/parent/presentation/screens/family/edit_child_page.dart';
import 'package:safini/features/parent/presentation/screens/family/parent_family_view.dart';
import 'package:safini/features/parent/presentation/widgets/family/family_sheets.dart';
import 'package:safini/features/parent/presentation/widgets/family/family_states.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ParentFamilyScreen extends StatefulWidget {
  const ParentFamilyScreen({super.key});

  @override
  State<ParentFamilyScreen> createState() => _ParentFamilyScreenState();
}

class _ParentFamilyScreenState extends State<ParentFamilyScreen> {
  bool _refreshed = false;
  StreamSubscription<PushTarget>? _pushTaps;
  bool _sheetOpen = false;

  @override
  void initState() {
    super.initState();
    // A setup reminder opens the child's code, an add-child reminder the
    // form: from a cold start (pending) or with the app open (stream).
    _pushTaps = getIt<PushDeepLinks>().stream
        .where((target) => _ownPush.contains(target.destination))
        .listen((_) => _takePush());
    WidgetsBinding.instance.addPostFrameCallback((_) => _takePush());
  }

  @override
  void dispose() {
    _pushTaps?.cancel();
    super.dispose();
  }

  static const _ownPush = {
    PushDestination.parentPairChild,
    PushDestination.parentAddChild,
  };

  /// Waits for the family to load: the child's card needs it, and the
  /// listener below calls back once it has.
  void _takePush() {
    if (!mounted || _sheetOpen) return;
    final links = getIt<PushDeepLinks>();
    if (links.take(PushDestination.parentAddChild) != null) {
      unawaited(_addChild());
      return;
    }
    final target = links.pending;
    final family = context.read<ParentFamilyCubit>().state.family;
    if (target?.destination != PushDestination.parentPairChild ||
        family == null) {
      return;
    }
    links.take(PushDestination.parentPairChild);
    final unpaired = family.children.where(
      (child) => (child.claimedByUserId ?? '').isEmpty,
    );
    // The child named in the push, or, if they paired or were removed in
    // the meantime, whoever is still waiting.
    final child =
        unpaired.where((child) => child.id == target!.childId).firstOrNull ??
        unpaired.firstOrNull;
    if (child != null) unawaited(_openChild(_card(child), freshCode: true));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale?>(
      builder: (context, locale) => Localizations.override(
        context: context,
        locale: locale,
        // A child signing in or a second parent joining changes this list.
        child: OnPush(
          types: const {PushType.childConnected, PushType.parentJoined},
          onPush: (_) => context.read<ParentFamilyCubit>().loadCurrentFamily(
            refresh: true,
          ),
          child: BlocListener<ParentFamilyCubit, ParentFamilyState>(
            listenWhen: (previous, next) => previous.family != next.family,
            listener: (_, _) => _takePush(),
            child: Builder(builder: _buildScreen),
          ),
        ),
      ),
    );
  }

  FamilyChildCard _card(ChildSummaryModel child) => FamilyChildCard(
    id: child.id,
    name: child.nickname,
    age: child.age,
    color: AppColors.kidColor(child.id),
    level: child.level,
    coins: child.coinsBalance,
    paired: (child.claimedByUserId ?? '').isNotEmpty,
    avatar: child.avatarLook,
  );

  Widget _buildScreen(BuildContext context) {
    if (!_refreshed) {
      _refreshed = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final cubit = context.read<ParentFamilyCubit>();
        if (cubit.state.hasFamily) cubit.loadCurrentFamily(refresh: true);
      });
    }

    return BlocBuilder<ParentFamilyCubit, ParentFamilyState>(
      builder: (context, state) {
        final cubit = context.read<ParentFamilyCubit>();

        final s = S.of(context);

        if (state.isLoading && state.family == null) {
          return const _FamilySkeleton();
        }

        if (state.errorMessage != null && state.family == null) {
          return DsScreen(
            slivers: [
              SliverToBoxAdapter(child: DsLargeTitle(title: s.myFamily)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.gutter,
                    24,
                    AppSpacing.gutter,
                    0,
                  ),
                  child: FamilyErrorState(
                    message: state.errorMessage!,
                    canRetry: state.canRetry,
                    onRetry: () => cubit.loadCurrentFamily(refresh: true),
                    onCreate: cubit.markCreateFlow,
                    onJoin: cubit.markJoinFlow,
                  ),
                ),
              ),
            ],
          );
        }

        final family = state.family;
        if (family == null) {
          return DsScreen(
            slivers: [
              SliverToBoxAdapter(child: DsLargeTitle(title: s.myFamily)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.gutter,
                    24,
                    AppSpacing.gutter,
                    0,
                  ),
                  child: FamilyEmptyState(
                    onCreate: cubit.markCreateFlow,
                    onJoin: cubit.markJoinFlow,
                  ),
                ),
              ),
            ],
          );
        }

        final currentUserId =
            Supabase.instance.client.auth.currentSession?.user.id;
        final currentParent = context.watch<ParentCubit>().state.user;

        return ParentFamilyView(
          data: ParentFamilyData(
            inviteBusy: state.isParentInviteCodeLoading,
            parents: [
              for (final parent in family.parents)
                FamilyParentRow(
                  id: parent.userId,
                  name: parent.displayName,
                  subtitle: _parentSubtitle(s, parent, family),
                  color: AppColors.kidColor(parent.userId),
                  avatarUrl:
                      parent.avatarUrl ??
                      (parent.userId == currentUserId
                          ? currentParent?.avatarUrl
                          : null),
                  isYou: parent.userId == currentUserId,
                ),
            ],
            children: [for (final child in family.children) _card(child)],
          ),
          banner: state.errorMessage == null
              ? null
              : InlineErrorBanner(
                  message: state.errorMessage!,
                  onRetry: state.canRetry
                      ? () => cubit.loadCurrentFamily(refresh: true)
                      : null,
                ),
          onRefresh: () => cubit.loadCurrentFamily(refresh: true),
          onOpenParent: (row) => _openParent(family, row),
          onInviteParent: () => _inviteParent(),
          onOpenChild: (card) => _openChild(card),
          onAddChild: () => _addChild(),
          onOpenSettings: () => _openSettings(),
        );
      },
    );
  }

  String _parentSubtitle(S s, ParentSummaryModel parent, FamilyModel family) {
    final email = parent.email;
    final role = _roleLabel(s, parent.userId == family.ownerUserId);
    if (email != null && email.trim().isNotEmpty) {
      return '$role · ${email.trim()}';
    }
    return role;
  }

  String _roleLabel(S s, bool isOwner) =>
      isOwner ? s.roleOwner : s.roleParent;

  Future<void> _openParent(FamilyModel family, FamilyParentRow row) async {
    final s = S.of(context);
    final parent = family.parents.where((p) => p.userId == row.id).firstOrNull;
    final cubit = context.read<ParentFamilyCubit>();
    final router = context.router;
    final parentCubit = context.read<ParentCubit>();

    final action = await showParentSheet(
      context,
      parent: row,
      role: _roleLabel(s, row.id == family.ownerUserId),
      since: parent?.joinedAt == null
          ? s.notRecorded
          : DateFormat.yMMM(
              Localizations.localeOf(context).toLanguageTag(),
            ).format(parent!.joinedAt!),
      canRemove: family.canRemoveParent(
        Supabase.instance.client.auth.currentUser?.id,
        row.id,
      ),
      onCreateCode: () async {
        final invite = await cubit.createParentInviteCode();
        if (invite == null && mounted) {
          final message = cubit.state.errorMessage;
          if (message != null && message.isNotEmpty) {
            AppSnackBar.error(context, message);
          }
        }
        return invite?.inviteCode;
      },
    );

    if (action == FamilySheetAction.removeParent) {
      await _removeParent(cubit, row);
      return;
    }

    if (action != FamilySheetAction.editProfile) return;
    final updated = await router.push<bool>(const NamedRoute('editProfile'));
    if (updated == true && mounted) {
      parentCubit.loadProfile();
      cubit.loadCurrentFamily(refresh: true);
    }
  }

  Future<void> _removeParent(
    ParentFamilyCubit cubit,
    FamilyParentRow row,
  ) async {
    final confirmed = await showDsSheet<bool>(
      context: context,
      builder: (context) {
        final s = S.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(s.removeParentConfirmTitle, style: AppText.title3),
            const SizedBox(height: 8),
            Text(s.removeParentConfirmBody, style: AppText.bodyRegular),
            const SizedBox(height: 22),
            DsPrimaryButton(
              label: s.removeParent,
              background: AppColors.danger,
              shadow: const [],
              onTap: () => Navigator.of(context).pop(true),
            ),
            const SizedBox(height: 9),
            DsPrimaryButton.secondary(
              label: s.cancel,
              onTap: () => Navigator.of(context).pop(false),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;

    final failure = await cubit.removeParent(row.id);
    if (!mounted) return;
    if (failure != null) {
      AppSnackBar.error(context, failure.message);
      return;
    }
    await cubit.loadCurrentFamily(refresh: true);
    if (getIt.isRegistered<ProCubit>()) {
      await getIt<ProCubit>().refresh();
    }
  }

  Future<void> _inviteParent() async {
    final cubit = context.read<ParentFamilyCubit>();
    final invite = await cubit.createParentInviteCode();
    if (!mounted) return;
    if (invite == null) {
      final message = cubit.state.errorMessage;
      if (message != null && message.isNotEmpty) {
        AppSnackBar.error(context, message);
      }
      return;
    }
    await showDsSheet<void>(
      context: context,
      builder: (context) {
        final s = S.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(s.inviteAParent, style: AppText.title3),
            const SizedBox(height: 8),
            Text(s.inviteAParentBody, style: AppText.bodyRegular),
            const SizedBox(height: 18),
            DsCodePanel(caption: s.inviteCodeValid, code: invite.inviteCode),
            const SizedBox(height: 18),
            // The other parent is rarely in the room: send them the link.
            Builder(
              builder: (button) => DsPrimaryButton(
                key: const ValueKey('share-parent-invite'),
                label: s.shareInviteLink,
                onTap: () => shareInvite(
                  button,
                  InviteLink(InviteKind.parent, invite.inviteCode),
                ),
              ),
            ),
            const SizedBox(height: 9),
            DsPrimaryButton.secondary(
              label: s.doneAction,
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  Future<void> _openChild(FamilyChildCard card, {bool freshCode = false}) async {
    final cubit = context.read<ParentFamilyCubit>();
    final navigator = Navigator.of(context);
    // Resolved up front: the callback runs after an await, so reaching for
    // `context` inside it would be a use-after-async-gap.
    final fallbackError = S.of(context).genericErrorRetry;

    _sheetOpen = true;
    final action = await showChildSheet(
      context,
      child: card,
      freshCode: freshCode,
      onCreateCode: () async {
        final invite = await cubit.createChildInviteCode(card.id);
        if (invite != null) return (code: invite.inviteCode, error: null);
        // Shown in the sheet itself; the page must not keep it as a banner.
        final message = cubit.state.errorMessage;
        cubit.clearError();
        return (
          code: null,
          error: message == null || message.isEmpty ? fallbackError : message,
        );
      },
    );
    _sheetOpen = false;

    if (action == FamilySheetAction.removeChild) {
      await _removeChild(cubit, card);
      return;
    }

    if (action != FamilySheetAction.editChild) return;
    final child = cubit.state.family?.children
        .where((c) => c.id == card.id)
        .firstOrNull;
    if (child == null) return;
    final updated = await navigator.push<bool>(
      MaterialPageRoute(builder: (_) => EditChildPage(child: child)),
    );
    if (updated == true && mounted) {
      cubit.loadCurrentFamily(refresh: true);
    }
  }

  Future<void> _removeChild(
    ParentFamilyCubit cubit,
    FamilyChildCard card,
  ) async {
    final confirmed = await showDsSheet<bool>(
      context: context,
      builder: (context) {
        final s = S.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              s.removeChildConfirmTitle(card.name),
              style: AppText.title3,
            ),
            const SizedBox(height: 8),
            Text(
              s.removeChildConfirmBody(card.name),
              style: AppText.bodyRegular,
            ),
            const SizedBox(height: 22),
            DsPrimaryButton(
              label: s.removeChild,
              background: AppColors.danger,
              shadow: const [],
              onTap: () => Navigator.of(context).pop(true),
            ),
            const SizedBox(height: 9),
            DsPrimaryButton.secondary(
              label: s.cancel,
              onTap: () => Navigator.of(context).pop(false),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;

    final s = S.of(context);
    AppSnackBar.info(context, s.removeChildInProgress);
    final outcome = await cubit.removeChild(card.id);
    if (!mounted) return;
    final failure = outcome.failure;
    if (failure != null) {
      AppSnackBar.error(context, _removeChildErrorMessage(failure, s));
      return;
    }

    await cubit.loadCurrentFamily(refresh: true);
    if (!mounted) return;
    final refreshError = cubit.state.errorMessage;
    if (refreshError != null && refreshError.isNotEmpty) {
      AppSnackBar.error(context, s.removeChildRefreshError);
      return;
    }
    // One family per child, so the API always deletes the account here
    // (`child_account_deleted` is documented as always true). The confirm sheet
    // promises exactly that, and a second "account was kept" outcome would
    // contradict it.
    AppSnackBar.success(context, s.removeChildDeletedSuccess(card.name));
  }

  String _removeChildErrorMessage(Failure failure, S s) {
    if (failure is UnauthorizedFailure) return s.removeChildUnauthorized;
    if (failure is NetworkFailure) return s.removeChildNetworkError;
    if (failure is ValidationFailure || failure is NotFoundFailure) {
      return s.removeChildNotFound;
    }
    if (failure.message.toLowerCase().contains('permission')) {
      return s.removeChildForbidden;
    }
    return s.removeChildError;
  }

  Future<void> _addChild() async {
    final cubit = context.read<ParentFamilyCubit>();
    final added = await context.router.push<bool>(const NamedRoute('addChild'));
    if (added == true && mounted) {
      await cubit.loadCurrentFamily(refresh: true);
    }
  }

  Future<void> _openSettings() async {
    final cubit = context.read<ParentFamilyCubit>();
    final parentCubit = context.read<ParentCubit>();
    final changed = await context.router.push<bool>(
      const NamedRoute('parentSettings'),
    );
    if (changed == true && mounted) {
      parentCubit.loadProfile();
      cubit.loadCurrentFamily(refresh: true);
    }
  }
}

class _FamilySkeleton extends StatelessWidget {
  const _FamilySkeleton();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return DsScreen(
      animateEntrance: false,
      slivers: [
        SliverToBoxAdapter(child: DsLargeTitle(title: s.myFamily)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.gutter,
              28,
              AppSpacing.gutter,
              0,
            ),
            child: Column(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  Container(
                    height: i == 0 ? 180 : 128,
                    decoration: BoxDecoration(
                      color: AppColors.fillPressed,
                      borderRadius: BorderRadius.circular(AppRadius.group),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
