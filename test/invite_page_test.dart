import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/invites/invite_link.dart';
import 'package:safini/core/invites/pending_invite.dart';
import 'package:safini/core/network/auth_token_provider.dart';
import 'package:safini/core/network/authenticated_http_client.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/common/auth/data/auth_apple_sign_in_service.dart';
import 'package:safini/features/common/auth/data/auth_email_sign_in_service.dart';
import 'package:safini/features/common/auth/data/auth_google_sign_in_service.dart';
import 'package:safini/features/common/auth/data/user_me_service.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/invites/invite_page.dart';

/// The confirm screen a tapped invite link lands on.
///
/// Set `INVITE_SHOTS_DIR` to also write a PNG of each state there, for a PR.
/// They are widget-test renders in a stand-in font, not device shots.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final shotsDir = Platform.environment['INVITE_SHOTS_DIR'];
  setUpAll(() async {
    if (shotsDir != null) await _loadFont();
  });

  late PendingInvite store;
  late _SeededAuth auth;

  setUp(() {
    store = PendingInvite(null);
    getIt.registerSingleton<PendingInvite>(store);
    auth = _SeededAuth();
  });

  tearDown(() async {
    await auth.close();
    await GetIt.I.reset();
  });

  Future<void> open(
    WidgetTester tester,
    InviteLink invite, {
    String locale = 'en',
    String? shot,
  }) async {
    tester.view
      ..physicalSize = const Size(402, 874) * 2
      ..devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await store.park(invite);
    await tester.pumpWidget(
      RepaintBoundary(
        child: BlocProvider<AuthSessionCubit>.value(
          value: auth,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: shotsDir == null
                ? AppTheme.light
                : AppTheme.light.copyWith(
                    textTheme: AppTheme.light.textTheme.apply(
                      fontFamily: 'Shot',
                    ),
                  ),
            locale: Locale(locale),
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(disableAnimations: true),
              child: DefaultTextStyle.merge(
                style: const TextStyle(fontFamily: 'Shot'),
                child: child ?? const SizedBox.shrink(),
              ),
            ),
            home: const InvitePage(),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    if (shot != null && shotsDir != null) {
      await _save(tester, '$shotsDir/$shot-$locale.png');
    }
  }

  for (final locale in ['en', 'ru']) {
    testWidgets('a signed-out phone is told what the link is for ($locale)', (
      tester,
    ) async {
      await open(
        tester,
        const InviteLink(InviteKind.child, 'K7PQ'),
        locale: locale,
        shot: 'invite-child-signed-out',
      );
      final s = await S.load(Locale(locale));
      expect(find.text(s.inviteChildTitle), findsOneWidget);
      expect(find.text('K7PQ'), findsOneWidget);
      // Nothing is connected before sign-in and a second, explicit tap.
      expect(find.text(s.inviteSignInAction), findsOneWidget);
      expect(find.text(s.inviteConnectAction), findsNothing);
      expect(find.text(s.inviteNotNow), findsOneWidget);
    });

    testWidgets('a new account is asked before joining as a parent ($locale)', (
      tester,
    ) async {
      auth.seed(null);
      await open(
        tester,
        const InviteLink(InviteKind.parent, 'PRNT'),
        locale: locale,
        shot: 'invite-parent-confirm',
      );
      final s = await S.load(Locale(locale));
      expect(find.text(s.inviteParentTitle), findsOneWidget);
      expect(find.text('PRNT'), findsOneWidget);
      expect(find.text(s.inviteJoinAction), findsOneWidget);
      // The invite is still pending: showing the screen accepted nothing.
      expect(store.current, const InviteLink(InviteKind.parent, 'PRNT'));
    });

    testWidgets(
      'a new account is asked before becoming a kid phone ($locale)',
      (tester) async {
        auth.seed(null);
        await open(
          tester,
          const InviteLink(InviteKind.child, 'K7PQ'),
          locale: locale,
          shot: 'invite-child-confirm',
        );
        final s = await S.load(Locale(locale));
        expect(find.text(s.inviteChildBody), findsOneWidget);
        expect(find.text(s.inviteConnectAction), findsOneWidget);
      },
    );

    testWidgets('a parent is not offered another family ($locale)', (
      tester,
    ) async {
      auth.seed('parent');
      await open(
        tester,
        const InviteLink(InviteKind.parent, 'PRNT'),
        locale: locale,
        shot: 'invite-already-parent',
      );
      final s = await S.load(Locale(locale));
      expect(find.text(s.inviteAlreadyParent), findsOneWidget);
      expect(find.byKey(const ValueKey('invite-accept')), findsNothing);
      expect(find.text('PRNT'), findsNothing);
    });
  }

  testWidgets('a parent who taps a child link is sent to the kid phone', (
    tester,
  ) async {
    auth.seed('parent');
    await open(tester, const InviteLink(InviteKind.child, 'K7PQ'));
    final s = await S.load(const Locale('en'));
    expect(find.text(s.inviteParentOnChildLink), findsOneWidget);
    expect(find.byKey(const ValueKey('invite-accept')), findsNothing);
  });

  testWidgets('a paired kid phone is not re-paired by a link', (tester) async {
    auth.seed('child');
    await open(tester, const InviteLink(InviteKind.child, 'K7PQ'));
    final s = await S.load(const Locale('en'));
    expect(find.text(s.inviteAlreadyChild), findsOneWidget);
    expect(find.byKey(const ValueKey('invite-accept')), findsNothing);
  });
}

class _FakeTokens implements AuthTokenProvider {
  @override
  bool hasSession = true;

  @override
  String? currentAccessToken;

  @override
  Future<String?> getAccessToken() async => currentAccessToken;

  @override
  Future<String?> refreshAfterUnauthorized(String? rejectedAccessToken) async =>
      currentAccessToken;
}

class _SeededAuth extends AuthSessionCubit {
  _SeededAuth()
    : super(
        AuthGoogleSignInService(),
        AuthAppleSignInService(),
        AuthEmailSignInService(),
        UserMeService(AuthenticatedHttpClient(_FakeTokens())),
        _FakeTokens(),
      );

  void seed(String? accountType) => emit(
    AuthSessionState(
      status: AuthSessionStatus.authenticated,
      userId: 'user-1',
      accountType: accountType,
    ),
  );
}

Future<void> _loadFont() async {
  final loader = FontLoader('Shot');
  var any = false;
  for (final path in [
    '/System/Library/Fonts/Supplemental/Arial.ttf',
    '/System/Library/Fonts/Supplemental/Arial Bold.ttf',
    '/usr/share/fonts/truetype/noto/NotoSans-Regular.ttf',
    '/usr/share/fonts/truetype/noto/NotoSans-Bold.ttf',
  ]) {
    final file = File(path);
    if (!file.existsSync()) continue;
    final data = file.readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(data.buffer)));
    any = true;
  }
  if (any) await loader.load();
}

Future<void> _save(WidgetTester tester, String path) async {
  await tester.runAsync(() async {
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byType(RepaintBoundary).first,
    );
    final image = await boundary.toImage(pixelRatio: 2);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File(path);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(data!.buffer.asUint8List());
  });
}
