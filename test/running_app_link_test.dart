import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/app/app_router.dart';

/// A link that reaches an app already on screen goes through
/// `setNewRoutePath`, which drops any address that matches no route. The
/// invite then never opened (SAF-380), though a cold start worked.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<UrlState> parse(String link) async {
    final parser = AppRouter().config().routeInformationParser!;
    final parsed = await parser.parseRouteInformation(
      RouteInformation(uri: Uri.parse(link)),
    );
    return parsed as UrlState;
  }

  for (final link in [
    'https://safini.fun/join/child/K7PW',
    'https://safini.fun/join/parent/PRNT',
    'safini://join/child/K7PW',
    'safini://children/child-1/protection',
  ]) {
    test('$link is not dropped by a running app', () async {
      final state = await parse(link);

      expect(state.hasSegments, isTrue);
      expect(state.segments.single.path, '/');
      // The link itself still reaches the handler that reads the code.
      expect(state.uri, Uri.parse(link));
    });
  }

  test('any other link is not sent to the splash', () async {
    expect((await parse('https://safini.fun/nowhere')).hasSegments, isFalse);
  });
}
