import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:safini/core/share/app_share.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/constants/app_constants.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/share_win/win.dart';
import 'package:safini/features/share_win/win_card.dart';

/// Sends the card picture and a line of text to the OS share sheet.
typedef WinSharer =
    Future<ShareOutcome> Function(Uint8List png, {required String text});

Future<ShareOutcome> _shareToOs(Uint8List png, {required String text}) =>
    sharePng(png, fileName: 'safini-win.png', text: text);

/// The parent's look at the card before it leaves the phone: the picture as
/// it will be sent, a switch for the child's name, and Share.
///
/// Returns true once the parent shared. Closing the OS sheet without a
/// target leaves this sheet open, so they can try again or switch the name.
Future<bool> openWinShare(
  BuildContext context,
  Win win, {
  WinSharer share = _shareToOs,
}) async {
  final shared = await showDsSheet<bool>(
    context: context,
    builder: (_) => WinShareSheet(win: win, share: share),
  );
  return shared ?? false;
}

class WinShareSheet extends StatefulWidget {
  const WinShareSheet({super.key, required this.win, required this.share});

  final Win win;
  final WinSharer share;

  @override
  State<WinShareSheet> createState() => _WinShareSheetState();
}

class _WinShareSheetState extends State<WinShareSheet> {
  final _cardKey = GlobalKey();
  bool _showName = true;
  bool _busy = false;

  Future<void> _share() async {
    if (_busy) return;
    setState(() => _busy = true);
    final s = S.of(context);
    var outcome = ShareOutcome.failed;
    try {
      final png = await _capture();
      if (png != null) {
        outcome = await widget.share(
          png,
          text: '${s.shareAppMessage} ${AppConstants.shareUrl}',
        );
      }
    } catch (_) {
      outcome = ShareOutcome.failed;
    }
    if (!mounted) return;
    setState(() => _busy = false);
    switch (outcome) {
      case ShareOutcome.shared:
        Navigator.of(context).pop(true);
      case ShareOutcome.dismissed:
        break;
      case ShareOutcome.failed:
        AppSnackBar.error(context, s.shareAppFailed);
    }
  }

  /// The card at 1080 px, whatever size the preview is drawn at.
  Future<Uint8List?> _capture() async {
    final boundary =
        _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 1080 / winCardSide);
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data?.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final hasName = widget.win.childName.trim().isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(s.winShareTitle, style: AppText.title3),
        const SizedBox(height: 16),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: FittedBox(
                  child: RepaintBoundary(
                    key: _cardKey,
                    child: WinCard(win: widget.win, showName: _showName),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (hasName) ...[
          const SizedBox(height: 6),
          DsRow(
            title: s.winShareShowName,
            subtitle: s.winShareShowNameHint,
            onTap: () => setState(() => _showName = !_showName),
            trailing: DsSwitch(
              key: const ValueKey('win-share-name'),
              value: _showName,
              onChanged: (value) => setState(() => _showName = value),
            ),
          ),
        ],
        const SizedBox(height: 12),
        DsPrimaryButton(
          key: const ValueKey('win-share'),
          label: s.winShareButton,
          icon: const Icon(
            Icons.ios_share_rounded,
            size: 20,
            color: AppColors.textOnPrimary,
          ),
          busy: _busy,
          onTap: _share,
        ),
      ],
    );
  }
}
