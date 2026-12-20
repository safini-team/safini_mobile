import 'package:safini/features/child/presentation/screens/screen_time/ios_screen_time_screen.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/core/di/injection.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:safini/features/onboarding/first_run_tour.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/app/locale_cubit.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_shadows.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/core/utils/widgets/language_sheet.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/home/home_cubit.dart';
import 'package:safini/features/child/presentation/cubit/profile_cubit.dart';
import 'package:safini/features/child/presentation/cubit/profile_state.dart';
import 'package:safini/features/child/presentation/screens/dev/child_apps_debug_screen.dart';
import 'package:safini/features/child/presentation/screens/profile/child_me_view.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/child_claim_cubit.dart';
import 'package:safini/features/common/auth/presentation/account_deletion_flow.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';
import 'package:safini/features/signout/kid_signout_sheet.dart';
import 'package:safini/features/signout/signout_request.dart';

class ChildProfileScreen extends StatelessWidget {
  const ChildProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale?>(
      builder: (context, locale) => Localizations.override(
        context: context,
        locale: locale,
        child: const _ChildMeScreen(),
      ),
    );
  }
}

class _ChildMeScreen extends StatelessWidget {
  const _ChildMeScreen();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final coins = context.watch<CoinsCubit>().state;

        return ChildMeView(
          footer: const ChildMeSettings(),
          data: ChildMeData(
            name: state.name,
            faceEmoji: state.equippedFaceEmoji,
            avatarColor: AppColors.avatarPalette[1],
            characterId: state.characterId,
            accessoryEmoji: state.equippedBadgeEmoji.isEmpty
                ? null
                : state.equippedBadgeEmoji,
            levelLine: s.levelHero(state.level),
            xpProgress: state.xpProgress,
            xpCaption: s.percentToNextLevel((state.xpProgress * 100).round()),
            coins: coins,
            questsDone: state.questsDone,
            streakDays: state.dayStreak,
            badges: [
              MeBadge(
                emoji: '✅',
                label: s.badgeTasksDone(state.questsDone),
                earned: state.questsDone > 0,
              ),
              MeBadge(
                emoji: '🔥',
                label: s.nDayStreak(state.dayStreak),
                earned: state.dayStreak > 0,
              ),
              MeBadge(
                emoji: '🪙',
                label: s.badgeCoins(coins),
                earned: coins > 0,
              ),
            ],
          ),
          onChangeAvatar: () => _openAvatar(context),
          onEditName: () => _editName(context, state, s),
          onRefresh: () => context.read<ProfileCubit>().loadProfile(
            fallbackChild: context.read<ChildClaimCubit>().state.child,
          ),
        );
      },
    );
  }

  Future<void> _openAvatar(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();
    final homeCubit = context.read<ChildHomeCubit>();
    final claim = context.read<ChildClaimCubit>();
    final result = await context.router.push(const NamedRoute('avatar'));
    if (!context.mounted) return;
    cubit.loadProfile(fallbackChild: claim.state.child);
    if (result is int) homeCubit.selectTab(result);
  }

  Future<void> _editName(BuildContext context, ProfileState state, S s) async {
    final cubit = context.read<ProfileCubit>();
    final controller = TextEditingController(text: state.name);

    final name = await showDsSheet<String>(
      context: context,
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(s.editProfile, style: AppText.title3),
          const SizedBox(height: 18),
          DsSheetPanel(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  SizedBox(
                    width: 56,
                    child: Text(s.name, style: AppText.field),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      autofocus: true,
                      textCapitalization: TextCapitalization.words,
                      cursorColor: AppColors.primary,
                      style: AppText.rowTitleLg,
                      decoration: const InputDecoration(
                        filled: false,
                        isDense: true,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          DsPrimaryButton(
            label: s.save,
            onTap: () => Navigator.of(context).pop(controller.text.trim()),
          ),
        ],
      ),
    );

    controller.dispose();
    if (name == null || name.isEmpty || name == state.name) return;

    final failure = await cubit.updateDisplayName(name);
    if (!context.mounted) return;
    if (failure != null) {
      AppSnackBar.error(context, failure.message);
      return;
    }
    AppSnackBar.success(context, s.profileUpdated);
  }
}

/// The settings card appended under the child Me screen, and the footnote that
/// explains why account deletion is not one of its rows.
class ChildMeSettings extends StatelessWidget {
  const ChildMeSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
          child: DsGroup(
            radius: AppRadius.card,
            shadow: AppShadows.flat,
            children: [
              // DEV-only: verify the device can enumerate its installed apps.
              // Hidden in release builds (kDebugMode).
              if (kDebugMode)
                DsRow(
                  title: 'DEV · Installed apps',
                  subtitle: 'Check app enumeration on this device',
                  verticalPadding: 15,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ChildAppsDebugScreen(),
                    ),
                  ),
                  trailing: AppIcons.chevronRight(),
                ),
              if (getIt<ScreenTimeService>().isSupported)
                DsRow(
                  title: s.screenTime,
                  subtitle: s.iosScreenTimeReport,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const IosScreenTimeScreen(),
                    ),
                  ),
                  trailing: AppIcons.chevronRight(),
                ),
              DsRow(
                title: s.changeLanguage,
                verticalPadding: 15,
                onTap: () => showLanguageSheet(context),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    LanguageLabel(
                      code: Localizations.localeOf(context).languageCode,
                      style: AppText.body.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.textTertiary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    AppIcons.chevronRight(),
                  ],
                ),
              ),
              DsRow(
                key: const ValueKey('me-replay-tips'),
                title: s.tourReplay,
                verticalPadding: 15,
                onTap: () => FirstRunTour.replay.value++,
                trailing: AppIcons.chevronRight(),
              ),
              DsRow(
                title: s.privacyPolicy,
                verticalPadding: 15,
                onTap: () => openPrivacyPolicy(context),
                trailing: AppIcons.chevronRight(),
              ),
              DsRow(
                title: s.logout,
                verticalPadding: 15,
                titleColor: AppColors.danger,
                titleStyle: AppText.rowTitleStrong,
                onTap: () => _signOut(context, s),
              ),
            ],
          ),
        ),
        // Outside the group: a footnote under the card, not a row inside it.
        DsFootnote(s.askParentToDeleteAccount),
      ],
    );
  }

  /// The child profile this account holds. `known` is false when that could
  /// not be checked (offline): signing out then waits, rather than skipping
  /// the parent.
  Future<({String? id, bool known})> _childId() async {
    final claimed = getIt<ChildClaimCubit>().state.child?.id;
    if (claimed != null && claimed.isNotEmpty) {
      return (id: claimed, known: true);
    }
    final me = await getIt<ProfileController>().fetchMe();
    return me.fold((_) => (id: null, known: false), (profile) {
      final id = profile.childId?.trim();
      return (id: id == null || id.isEmpty ? null : id, known: true);
    });
  }

  Future<void> _signOut(BuildContext context, S s) async {
    final router = context.router;
    final auth = context.read<AuthSessionCubit>();

    final confirmed = await showDsSheet<bool>(
      context: context,
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(s.logoutConfirmTitle, style: AppText.title3),
          const SizedBox(height: 8),
          Text(s.logoutConfirmBody, style: AppText.bodyRegular),
          const SizedBox(height: 22),
          DsPrimaryButton(
            label: s.logout,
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
      ),
    );

    if (confirmed != true || !context.mounted) return;
    // Signing out turns app limits off, so a parent says yes first (SAF-191).
    final child = await _childId();
    if (!context.mounted) return;
    if (!child.known) {
      AppSnackBar.error(context, s.networkError);
      return;
    }
    if (child.id != null) {
      final allowed = await askParentToSignOut(
        context,
        api: getIt<SignoutApi>(),
        childId: child.id!,
      );
      if (!allowed) return;
    }
    await auth.signOut();
    if (!context.mounted) return;
    router.replaceAll([const NamedRoute('login')]);
  }
}
