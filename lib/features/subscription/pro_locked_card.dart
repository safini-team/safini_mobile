import 'package:flutter/material.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/onboarding/fini.dart';
import 'package:safini/features/subscription/paywall_screen.dart';
import 'package:safini/features/subscription/paywall_config.dart';

/// On Today, for a child locked after the family's Safini Pro ended: the free
/// plan keeps one child, so this one's limits, daily time and repeating
/// tasks are paused (safini-api `pro_locks`). Nothing was deleted; Pro brings
/// it all back.
class ProLockedCard extends StatelessWidget {
  const ProLockedCard({super.key, required this.childName});

  final String childName;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.gutter,
        16,
        AppSpacing.gutter,
        0,
      ),
      child: DsCard(
        key: const ValueKey('pro-locked-card'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Fini(size: 56, pose: FiniPose.oops),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    s.proLockedTitle(childName),
                    style: AppText.cardTitle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              s.proLockedBody(childName),
              style: AppText.bodyRegular.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            DsPrimaryButton(
              label: s.freeLimitSeePro,
              onTap: () => openPaywall(context, ProPlacement.freeLimit),
            ),
          ],
        ),
      ),
    );
  }
}
