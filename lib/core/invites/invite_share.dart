import 'package:flutter/widgets.dart';
import 'package:safini/core/invites/invite_link.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:share_plus/share_plus.dart';

/// The message a parent sends: the invite link, then the code for the case
/// where the link cannot carry it (a phone that has to install Safini first).
///
/// The child's message is written to the kid, who is the one reading it.
String inviteShareText(S s, InviteLink invite) {
  final link = invite.url.toString();
  return switch (invite.kind) {
    InviteKind.child => s.pairingShareText(link, invite.code),
    InviteKind.parent => s.parentInviteShareText(link, invite.code),
  };
}

/// Opens the OS share sheet with the invite. [button] is the context of the
/// button that was tapped, which a tablet needs to anchor the sheet.
Future<void> shareInvite(BuildContext button, InviteLink invite) async {
  final text = inviteShareText(S.of(button), invite);
  final box = button.findRenderObject() as RenderBox?;
  try {
    await SharePlus.instance.share(
      ShareParams(
        text: text,
        sharePositionOrigin: box == null || !box.hasSize
            ? null
            : box.localToGlobal(Offset.zero) & box.size,
      ),
    );
  } catch (_) {
    // No share sheet on this device; the code on screen still works.
  }
}
