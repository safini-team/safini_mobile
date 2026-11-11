import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:safini/core/app/app_router.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/invites/invite_failure.dart';
import 'package:safini/core/invites/invite_link.dart';
import 'package:safini/core/invites/invite_share.dart';
import 'package:safini/core/invites/pending_invite.dart';
import 'package:safini/core/notifications/push_deep_links.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/invites/invite_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('InviteLink.parse', () {
    test('reads the kind and the code from a shared link', () {
      expect(
        InviteLink.parse(Uri.parse('https://safini.fun/join/child/k7pq')),
        const InviteLink(InviteKind.child, 'K7PQ'),
      );
      expect(
        InviteLink.parse(Uri.parse('https://safini.fun/join/parent/PRNT/')),
        const InviteLink(InviteKind.parent, 'PRNT'),
      );
      // The landing page hands over through the app's own scheme.
      expect(
        InviteLink.parse(Uri.parse('safini://join/child/K7PQ')),
        const InviteLink(InviteKind.child, 'K7PQ'),
      );
    });

    test('ignores everything that is not exactly an invite', () {
      for (final other in [
        'https://safini.fun/get',
        'https://safini.fun/join',
        'https://safini.fun/join/child',
        'https://safini.fun/join/admin/K7PQ',
        'https://safini.fun/join/child/K7PQ/extra',
        'https://safini.fun/join/child/TOOLONG',
        'https://safini.fun/join/child/K7-Q',
        'https://evil.example/join/child/K7PQ',
        'http://safini.fun/join/child/K7PQ',
        'safini://children/child-7/protection',
        'safini://join/child',
      ]) {
        expect(InviteLink.parse(Uri.parse(other)), isNull, reason: other);
      }
    });

    test('the shared link parses back to the same invite', () {
      const invite = InviteLink(InviteKind.parent, 'PRNT');
      expect(invite.url.toString(), 'https://safini.fun/join/parent/PRNT');
      expect(InviteLink.parse(invite.url), invite);
    });
  });

  group('PendingInvite', () {
    const invite = InviteLink(InviteKind.child, 'K7PQ');

    test('survives an app restart until it is cleared', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      await PendingInvite(prefs).park(invite);

      final afterRestart = PendingInvite(prefs);
      expect(afterRestart.current, invite);

      await afterRestart.clear();
      expect(PendingInvite(prefs).current, isNull);
    });

    test('is dropped once the code behind it has expired', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final parkedAt = DateTime(2026, 11, 11, 9);
      await PendingInvite(prefs, now: () => parkedAt).park(invite);

      expect(
        PendingInvite(
          prefs,
          now: () => parkedAt.add(const Duration(hours: 23)),
        ).current,
        invite,
      );
      expect(
        PendingInvite(
          prefs,
          now: () => parkedAt.add(const Duration(hours: 25)),
        ).current,
        isNull,
      );
    });

    test('works without the preferences plugin', () async {
      final store = PendingInvite(null);
      await store.park(invite);
      expect(store.current, invite);
    });
  });

  group('routing', () {
    late PendingInvite store;

    setUp(() {
      store = PendingInvite(null);
      getIt.registerSingleton<PendingInvite>(store);
      getIt.registerSingleton<PushDeepLinks>(PushDeepLinks());
    });

    tearDown(() => GetIt.I.reset());

    test('an invite link is parked and enters through the splash', () {
      final route = AppRouter.inviteRouteFor(
        Uri.parse('https://safini.fun/join/parent/PRNT'),
      );
      expect(route, '/');
      expect(store.current, const InviteLink(InviteKind.parent, 'PRNT'));
    });

    test('other links are not taken for invites', () {
      for (final other in [
        'safini://children/child-7/protection',
        'https://safini.fun/get',
        'com.googleusercontent.apps.82130591868-abc:/oauth2redirect',
      ]) {
        expect(AppRouter.inviteRouteFor(Uri.parse(other)), isNull);
      }
      expect(store.hasPending, isFalse);
    });
  });

  group('who can take an invite', () {
    const child = InviteLink(InviteKind.child, 'K7PQ');
    const parent = InviteLink(InviteKind.parent, 'PRNT');

    InviteBlock? block(
      InviteLink invite, {
      String? accountType,
      bool childMode = true,
    }) => inviteBlockFor(
      invite,
      accountType: accountType,
      childModeAvailable: childMode,
    );

    test('a new or signed-out account is offered either invite', () {
      expect(block(child), isNull);
      expect(block(parent), isNull);
    });

    test('a parent cannot be moved to another family or made a child', () {
      expect(block(parent, accountType: 'parent'), InviteBlock.alreadyParent);
      expect(
        block(child, accountType: 'parent'),
        InviteBlock.parentOnChildLink,
      );
    });

    test('a paired child phone is not re-paired by a link', () {
      expect(block(child, accountType: 'child'), InviteBlock.alreadyChild);
      expect(block(parent, accountType: 'child'), InviteBlock.alreadyChild);
    });

    test('a child invite says so where child mode is off', () {
      expect(block(child, childMode: false), InviteBlock.childModeOff);
      // A parent invite does not need child mode.
      expect(block(parent, childMode: false), isNull);
    });
  });

  group('refusals', () {
    test('the server names the reason in a header', () {
      expect(InviteError.fromHeader('invite_expired'), InviteError.expired);
      expect(InviteError.fromHeader('invite_not_found'), InviteError.notFound);
      expect(
        InviteError.fromHeader('already_in_family'),
        InviteError.alreadyInFamily,
      );
      expect(InviteError.fromHeader('already_child'), InviteError.alreadyChild);
      expect(
        InviteError.fromHeader('parent_account'),
        InviteError.parentAccount,
      );
      // An older server sends none; a newer one may send more.
      expect(InviteError.fromHeader(null), isNull);
      expect(InviteError.fromHeader('something_new'), isNull);
    });

    test('a named refusal is still a validation failure', () {
      const failure = InviteFailure(InviteError.expired, 'expired');
      expect(failure, isA<ValidationFailure>());
    });
  });

  group('the shared message', () {
    for (final locale in S.delegate.supportedLocales) {
      test('carries the link and the code in ${locale.languageCode}', () async {
        final s = await S.load(locale);
        for (final invite in const [
          InviteLink(InviteKind.child, 'K7PQ'),
          InviteLink(InviteKind.parent, 'PRNT'),
        ]) {
          final text = inviteShareText(s, invite);
          expect(text, contains(invite.url.toString()));
          // The code is there too, apart from the link, for a phone that has
          // to install the app first.
          expect(
            text.replaceAll(invite.url.toString(), ''),
            contains(invite.code),
          );
          // The link picks the store; the message never names a platform.
          for (final word in ['Android', 'iOS', 'iPhone', 'Google Play']) {
            expect(text, isNot(contains(word)));
          }
        }
      });
    }
  });

  testWidgets('the confirm screen strings exist in every language', (
    tester,
  ) async {
    for (final locale in S.delegate.supportedLocales) {
      final s = await S.load(locale);
      for (final text in [
        s.inviteChildTitle,
        s.inviteParentTitle,
        s.inviteConnectAction,
        s.inviteJoinAction,
        s.inviteExpired,
      ]) {
        expect(text.trim(), isNotEmpty, reason: locale.languageCode);
      }
    }
  });
}
