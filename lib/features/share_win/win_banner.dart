import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_motion.dart';
import 'package:safini/core/theme/app_radius.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/share_win/win.dart';
import 'package:safini/features/share_win/win_card.dart';
import 'package:safini/features/share_win/win_cubit.dart';
import 'package:safini/features/share_win/win_share_sheet.dart';

/// Hands Today's selected child to [WinCubit] and shows its win, if any.
/// Collapses to nothing, padding included, when there is none.
class WinBannerHost extends StatefulWidget {
  const WinBannerHost({
    super.key,
    required this.childId,
    required this.childName,
    required this.streakDays,
    this.coins,
    this.share = openWinShare,
  });

  final String? childId;
  final String childName;
  final int? streakDays;

  /// The child's balance: when it moves, the wallet is read again.
  final int? coins;

  /// Opens the preview sheet; true once the parent shared.
  final Future<bool> Function(BuildContext context, Win win) share;

  @override
  State<WinBannerHost> createState() => _WinBannerHostState();
}

class _WinBannerHostState extends State<WinBannerHost> {
  @override
  void initState() {
    super.initState();
    _observeAfterFrame();
  }

  @override
  void didUpdateWidget(WinBannerHost old) {
    super.didUpdateWidget(old);
    if (old.childId != widget.childId ||
        old.childName != widget.childName ||
        old.streakDays != widget.streakDays ||
        old.coins != widget.coins) {
      _observeAfterFrame();
    }
  }

  // Not during build: the first emit would rebuild this subtree mid-frame.
  void _observeAfterFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final childId = widget.childId;
      final streak = widget.streakDays;
      // The streak is null until Today has loaded; wait for real numbers.
      if (!mounted || childId == null || streak == null) return;
      unawaited(
        context.read<WinCubit>().observe(
          childId: childId,
          childName: widget.childName,
          streakDays: streak,
          coins: widget.coins,
        ),
      );
    });
  }

  Future<void> _share(Win win) async {
    final cubit = context.read<WinCubit>();
    final shared = await widget.share(context, win);
    if (shared) await cubit.done(win);
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<WinCubit, Win?>(
    builder: (context, win) => AnimatedSize(
      duration: const Duration(milliseconds: 320),
      curve: AppMotion.spring,
      alignment: Alignment.topCenter,
      child: win == null || win.childId != widget.childId
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.gutter,
                14,
                AppSpacing.gutter,
                0,
              ),
              child: WinBanner(
                win: win,
                onShare: () => _share(win),
                onClose: () => context.read<WinCubit>().done(win),
              ),
            ),
    ),
  );
}

/// "Ali · 7 days in a row" with Fini, a Share button and a cross.
class WinBanner extends StatelessWidget {
  const WinBanner({
    super.key,
    required this.win,
    required this.onShare,
    required this.onClose,
  });

  final Win win;
  final VoidCallback onShare;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final text = WinCardText.of(s, win);
    final name = win.childName.trim();
    final title = [
      if (name.isNotEmpty) name,
      '${text.number} ${text.unit}',
    ].join(' · ');
    return Container(
      key: ValueKey('win-banner-${win.key}'),
      decoration: BoxDecoration(
        color: AppColors.primaryTint,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 6, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Image.asset('assets/mascot/fini-cheer.png', height: 52),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.rowTitleStrong,
                ),
                const SizedBox(height: 2),
                Text(
                  s.winBannerHint,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.metaSm,
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 120),
                  child: DsInlineButton(
                    key: const ValueKey('win-banner-share'),
                    label: s.winShareButton,
                    onTap: onShare,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            key: const ValueKey('win-banner-close'),
            onPressed: onClose,
            tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
            icon: const Icon(
              Icons.close_rounded,
              size: 20,
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
