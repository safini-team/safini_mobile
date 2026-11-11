import 'package:safini/core/utils/error/failures.dart';

/// Why the server refused an invite code. It names the reason in the
/// `X-Safini-Error` header so the app can say it in the user's language
/// instead of showing the server's English sentence.
enum InviteError {
  notFound,
  expired,
  alreadyInFamily,
  alreadyChild,
  parentAccount;

  static const String header = 'x-safini-error';

  static InviteError? fromHeader(String? value) => switch (value) {
    'invite_not_found' => InviteError.notFound,
    'invite_expired' => InviteError.expired,
    'already_in_family' => InviteError.alreadyInFamily,
    'already_child' => InviteError.alreadyChild,
    'parent_account' => InviteError.parentAccount,
    _ => null,
  };
}

/// A refused invite code with a known [reason]. Still a [ValidationFailure],
/// so screens that only show [message] keep working.
class InviteFailure extends ValidationFailure {
  const InviteFailure(this.reason, super.message);

  final InviteError reason;
}
