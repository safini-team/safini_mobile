import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_shadows.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/core/version_gate/hard_update_gate.dart';
import 'package:safini/core/version_gate/update_rocket.dart';
import 'package:safini/core/version_gate/version_gate_cubit.dart';
import 'package:safini/core/version_gate/version_gate_state.dart';

/// Persistent dismissible banner. Not a modal; stays until Update or Not now.
class SoftUpdateBanner extends StatelessWidget {
  const SoftUpdateBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<VersionGateCubit, VersionGateState>(
      builder: (context, state) {
        final message = state.policy?.message;
        final locale = Localizations.localeOf(context);
        final title = versionGateCopy(
          message?.softTitle,
          s.updateSoftTitle,
          locale,
        );
        final body = versionGateCopy(
          message?.softBody,
          s.updateSoftBody,
          locale,
        );

        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.gutter,
            8,
            AppSpacing.gutter,
            0,
          ),
          child: Material(
            color: Colors.transparent,
            child: Container(
              key: const ValueKey('version-gate-soft-banner'),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryDeep, AppColors.primary],
                ),
                borderRadius: BorderRadius.circular(AppRadius.feature),
                boxShadow: AppShadows.card,
              ),
              child: Stack(
                children: [
                  const Positioned.fill(child: UpdateSky()),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      18,
                      16,
                      12,
                      16,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                title,
                                style: AppText.section.copyWith(
                                  color: AppColors.textOnPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                body,
                                style: AppText.meta.copyWith(
                                  color: AppColors.primaryTint,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  DsInlineButton(
                                    key: const ValueKey(
                                      'version-gate-soft-update',
                                    ),
                                    label: s.updateCta,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 18,
                                    ),
                                    background: AppColors.surface,
                                    foreground: AppColors.primary,
                                    onTap: state.openingStore
                                        ? null
                                        : () => context
                                              .read<VersionGateCubit>()
                                              .openStore(),
                                  ),
                                  DsInlineButton(
                                    key: const ValueKey(
                                      'version-gate-soft-dismiss',
                                    ),
                                    label: s.updateDismiss,
                                    background: Colors.transparent,
                                    foreground: AppColors.primaryTint,
                                    onTap: () => context
                                        .read<VersionGateCubit>()
                                        .dismissSoft(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const SizedBox.square(
                          dimension: 116,
                          child: UpdateRocket(),
                        ),
                      ],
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
