import 'package:flutter/material.dart';
import 'package:safini/core/app_icons/app_icon_tile.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';

/// One app in an [AppIconGrid].
class AppGridItem {
  const AppGridItem({
    required this.name,
    required this.emoji,
    required this.onTap,
    this.iconUrl,
    this.dimmed = false,
    this.badge,
    this.key,
  });

  final String name;
  final String emoji;
  final String? iconUrl;
  final VoidCallback onTap;

  /// Grey and faded: off, not chosen.
  final bool dimmed;

  /// A small mark on the icon's corner: chosen, limited, blocked.
  final AppGridBadge? badge;
  final Key? key;
}

enum AppGridBadge { chosen, limited, blocked }

/// Apps as a phone's home screen shows them: icon and name, four to a row.
/// Easier to scan than a long list, and nothing but what a parent knows the
/// app by.
class AppIconGrid extends StatelessWidget {
  const AppIconGrid({super.key, required this.items, this.columns = 4});

  final List<AppGridItem> items;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth / columns;
        return Wrap(
          children: [
            for (final item in items)
              SizedBox(
                key: item.key,
                width: width,
                child: _Cell(item: item),
              ),
          ],
        );
      },
    );
  }
}

const _greyscale = ColorFilter.matrix(<double>[
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0, 0, 0, 1, 0, //
]);

class _Cell extends StatelessWidget {
  const _Cell({required this.item});

  final AppGridItem item;

  @override
  Widget build(BuildContext context) {
    Widget icon = AppIconTile(
      emoji: item.emoji,
      iconUrl: item.iconUrl,
      size: 56,
      radius: 16,
      fontSize: 28,
    );
    if (item.dimmed) {
      icon = Opacity(
        opacity: 0.45,
        child: ColorFiltered(colorFilter: _greyscale, child: icon),
      );
    }
    return Semantics(
      button: true,
      label: item.name,
      child: Pressable(
        onTap: item.onTap,
        scale: 0.92,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 64,
                height: 62,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(left: 4, top: 4, child: icon),
                    if (item.badge != null)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: _Badge(kind: item.badge!),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppText.metaSm.copyWith(
                    color: item.dimmed ? AppColors.textTertiary : AppColors.ink,
                    fontWeight: FontWeight.w600,
                    height: 1.15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.kind});

  final AppGridBadge kind;

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (kind) {
      AppGridBadge.chosen => (AppColors.primary, Icons.check_rounded),
      AppGridBadge.limited => (AppColors.coin, Icons.timer_outlined),
      AppGridBadge.blocked => (AppColors.ink, Icons.lock_rounded),
    };
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.surface, width: 2),
      ),
      child: Icon(icon, size: 13, color: AppColors.surface),
    );
  }
}
