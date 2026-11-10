import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/interview/interview_offer.dart';
import 'package:safini/features/interview/interview_offer_screen.dart';

/// The day-3 interview offer (October 2026): a month of Pro for a call.
class _Service extends InterviewOfferService {
  _Service({this.answer}) : super(Dio());

  InterviewSendError? answer;
  final sent = <String>[];
  int dismissed = 0;

  @override
  Future<InterviewSendError?> submit(String whatsapp) async {
    sent.add(whatsapp);
    return answer;
  }

  @override
  Future<void> dismiss() async => dismissed++;
}

Future<void> _pump(
  WidgetTester tester,
  InterviewOffer offer,
  _Service service,
) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    InterviewOfferScreen(offer: offer, service: service),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  // Fini floats forever, so no pumpAndSettle: build the route, then let it in.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
}

void main() {
  test('the server decides; a blank name means no name', () {
    final offer = InterviewOffer.fromJson({
      'show': true,
      'has_pro': true,
      'name': '  ',
    });
    expect(offer.show, isTrue);
    expect(offer.hasPro, isTrue);
    expect(offer.submitted, isFalse);
    expect(offer.name, isNull);
  });

  test('the push opens the form in the parent shell', () {
    final event = PushEvent.fromData({'type': 'interview_invite'})!;
    expect(event.target.destination, PushDestination.parentInterview);
    expect(event.target.destination.isParent, isTrue);
    expect(PushDestination.childToday.isParent, isFalse);
  });

  testWidgets('a bad number keeps the form, a good one says thanks', (
    tester,
  ) async {
    final service = _Service(answer: InterviewSendError.badNumber);
    await _pump(tester, const InterviewOffer(name: 'Dilnoza'), service);
    expect(find.text('Hi, Dilnoza!'), findsOneWidget);
    expect(find.textContaining('Share your experience with Safini'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('interview-number')),
      '+996 555',
    );
    await tester.tap(find.byKey(const ValueKey('interview-send')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('country code'), findsOneWidget);

    service.answer = null;
    await tester.enterText(
      find.byKey(const ValueKey('interview-number')),
      '+996 555 123 456',
    );
    await tester.tap(find.byKey(const ValueKey('interview-send')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(service.sent, ['+996 555', '+996 555 123 456']);
    expect(find.text('Thank you!'), findsOneWidget);

    // Closing after sending is not a dismissal.
    await tester.tap(find.byKey(const ValueKey('interview-done')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(service.dismissed, 0);
    expect(find.text('open'), findsOneWidget);
  });

  testWidgets('a family with Pro is offered a month more; Not now ends it', (
    tester,
  ) async {
    final service = _Service();
    await _pump(tester, const InterviewOffer(hasPro: true), service);
    expect(find.text('Hi!'), findsOneWidget);
    expect(
      find.textContaining('add 1 month to your Safini Pro'),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('interview-not-now')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(service.dismissed, 1);
    expect(service.sent, isEmpty);
  });

  testWidgets('a parent who already sent a number only sees the thanks', (
    tester,
  ) async {
    await _pump(tester, const InterviewOffer(submitted: true), _Service());
    expect(find.text('Thank you!'), findsOneWidget);
    expect(find.byKey(const ValueKey('interview-number')), findsNothing);
  });
}
