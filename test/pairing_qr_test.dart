import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:safini/core/invites/invite_link.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/parent/presentation/widgets/family/family_sheets.dart';

Widget _host(Widget child) => MaterialApp(
  theme: AppTheme.light,
  locale: const Locale('en'),
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

void main() {
  testWidgets('a child code shows a QR and the typed code', (tester) async {
    const invite = InviteLink(InviteKind.child, 'K7PW');
    await tester.pumpWidget(
      _host(DsCodePanel(caption: 'Code', code: 'K7PW', qrLink: invite.url)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text('K7PW'), findsOneWidget);
    // What the camera reads opens the same invite.
    expect(InviteLink.parse(invite.url), invite);
  });

  testWidgets('a panel without a link has no QR', (tester) async {
    await tester.pumpWidget(
      _host(const DsCodePanel(caption: 'Code', code: 'K7PW')),
    );
    await tester.pumpAndSettle();

    expect(find.byType(QrImageView), findsNothing);
  });
}
