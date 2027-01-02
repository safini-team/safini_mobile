import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/core/version_gate/update_rocket.dart';
import 'package:safini/core/version_gate/version_gate_cubit.dart';
import 'package:safini/core/version_gate/version_gate_state.dart';

String versionGateCopy(String? remote, String localized, Locale locale) {
  // The policy contract has one English message, without locale variants.
  if (locale.languageCode != 'en') return localized;
  final value = remote?.trim();
  if (value == null || value.isEmpty) return localized;
  return value;
}

/// Non-dismissible full-screen hard gate. Same surface for parent and child.
class HardUpdateGate extends StatelessWidget {
  const HardUpdateGate({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<VersionGateCubit, VersionGateState>(
      builder: (context, state) {
        final message = state.policy?.message;
        final locale = Localizations.localeOf(context);
        final title = versionGateCopy(
          message?.hardTitle,
          s.updateHardTitle,
          locale,
        );
        final body = versionGateCopy(
          message?.hardBody,
          s.updateHardBody,
          locale,
        );

        return PopScope(
          canPop: false,
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light.copyWith(
              statusBarColor: Colors.transparent,
            ),
            child: Material(
              color: AppColors.primaryDeep,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [AppColors.ink, AppColors.primary],
                      ),
                    ),
                  ),
                  const UpdateSky(),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.gutter,
                        28,
                        AppSpacing.gutter,
                        16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Gives way first on a small phone or with large text.
                          const Expanded(child: _RocketInHalo()),
                          const SizedBox(height: 20),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: AppText.title1.copyWith(
                              color: AppColors.textOnPrimary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            body,
                            textAlign: TextAlign.center,
                            style: AppText.bodyRegular.copyWith(
                              color: AppColors.primaryTint,
                            ),
                          ),
                          const SizedBox(height: 32),
                          DsPrimaryButton(
                            key: const ValueKey('version-gate-hard-update'),
                            label: s.updateCta,
                            background: AppColors.surface,
                            foreground: AppColors.primary,
                            shadow: const [],
                            busy: state.openingStore,
                            onTap: () =>
                                context.read<VersionGateCubit>().openStore(),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            s.updateKeeps,
                            textAlign: TextAlign.center,
                            style: AppText.meta.copyWith(
                              color: AppColors.primaryPale,
                            ),
                          ),
                          if (state.installedVersion.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              state.installedVersion,
                              textAlign: TextAlign.center,
                              style: AppText.caption.copyWith(
                                color: AppColors.primaryBar,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RocketInHalo extends StatelessWidget {
  const _RocketInHalo();

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320, maxHeight: 320),
      child: AspectRatio(
        aspectRatio: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.07),
          ),
          child: const FractionallySizedBox(
            widthFactor: 0.86,
            heightFactor: 0.86,
            child: UpdateRocket(),
          ),
        ),
      ),
    ),
  );
}
