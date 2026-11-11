/// Who an invite is for: a child's phone, or another parent.
enum InviteKind { child, parent }

/// An invite as it travels in a shared link: the kind and the same short code
/// a parent could read out.
///
/// The link only carries the invite to the right screen. Nothing is joined or
/// claimed until the person taps to accept there.
class InviteLink {
  const InviteLink(this.kind, this.code);

  final InviteKind kind;
  final String code;

  static const String host = 'safini.fun';
  static const int codeLength = 4;

  static final RegExp _code = RegExp('^[A-Za-z0-9]{$codeLength}\$');

  /// `https://safini.fun/join/<child|parent>/<code>`, or the same path behind
  /// the app's own scheme (`safini://join/...`), and nothing else.
  ///
  /// Anything that does not match returns null, so a malformed or hostile
  /// link cannot steer the app somewhere it should not go.
  static InviteLink? parse(Uri uri) {
    final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    final List<String> rest;
    if (uri.scheme == 'https' && uri.host == host) {
      if (segments.isEmpty || segments.first != 'join') return null;
      rest = segments.sublist(1);
    } else if (uri.scheme == 'safini' && uri.host == 'join') {
      rest = segments;
    } else {
      return null;
    }
    if (rest.length != 2 || !_code.hasMatch(rest[1])) return null;
    final kind = switch (rest[0]) {
      'child' => InviteKind.child,
      'parent' => InviteKind.parent,
      _ => null,
    };
    if (kind == null) return null;
    return InviteLink(kind, rest[1].toUpperCase());
  }

  /// The link to share. The page behind it sends a phone without Safini to
  /// its store and shows the code.
  Uri get url => Uri.https(host, '/join/${kind.name}/$code');

  @override
  bool operator ==(Object other) =>
      other is InviteLink && other.kind == kind && other.code == code;

  @override
  int get hashCode => Object.hash(kind, code);

  @override
  String toString() => 'InviteLink(${kind.name}, $code)';
}
