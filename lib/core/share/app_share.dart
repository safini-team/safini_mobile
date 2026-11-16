import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/constants/app_constants.dart';
import 'package:safini/core/utils/widgets/app_snack_bar.dart';

/// Opens the OS share sheet with a Safini referral message and link.
///
/// This is the first of several planned entry points into the OS share sheet
/// (inviting a co-parent, sharing a kid's progress); those will call
/// [shareText] directly once their copy and payloads are designed.
Future<void> shareApp(BuildContext context) async {
  final s = S.of(context);
  final ok = await shareText(
    '${s.shareAppMessage} ${AppConstants.shareUrl}',
    subject: s.shareApp,
  );
  if (!ok && context.mounted) {
    AppSnackBar.error(context, s.shareAppFailed);
  }
}

/// What became of a share sheet.
enum ShareOutcome {
  /// The person picked a target, or the platform cannot tell either way.
  shared,

  /// The sheet opened and was closed without picking anything.
  dismissed,

  /// The sheet did not open.
  failed,
}

/// The OS share sheet with a PNG picture and a line of [text] under it.
Future<ShareOutcome> sharePng(
  Uint8List png, {
  required String fileName,
  required String text,
}) async {
  try {
    final result = await SharePlus.instance.share(
      ShareParams(
        text: text,
        files: [XFile.fromData(png, mimeType: 'image/png', name: fileName)],
        fileNameOverrides: [fileName],
      ),
    );
    return result.status == ShareResultStatus.dismissed
        ? ShareOutcome.dismissed
        : ShareOutcome.shared;
  } catch (_) {
    return ShareOutcome.failed;
  }
}

/// Generic OS share sheet for a piece of text (optionally with a [subject]
/// used by email/SMS targets). Returns false if the sheet could not be
/// opened or the platform reported failure.
Future<bool> shareText(String text, {String? subject}) async {
  try {
    final result = await SharePlus.instance.share(
      ShareParams(text: text, subject: subject),
    );
    return result.status != ShareResultStatus.unavailable;
  } catch (_) {
    return false;
  }
}
