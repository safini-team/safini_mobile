import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/closed_mode/closed_mode_today.dart';
import 'package:safini/features/location/location_service.dart';
import 'package:safini/features/location/places_today.dart';
import 'package:safini/features/onboarding/onboarding_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Service extends LocationService {
  _Service() : super(Dio());

  List<SafeZone> places = [];
  bool android = true;
  bool offline = false;

  @override
  Future<List<SafeZone>> zones(String childId) async =>
      offline ? throw StateError('offline') : places;

  @override
  Future<PhoneLocationStatus> phone(String childId) async =>
      PhoneLocationStatus(paired: android);
}

const _school = SafeZone(id: 'z', name: 'School', lat: 1, lng: 1, radiusM: 200);

final _card = find.byKey(const ValueKey('places-card'));

Future<void> _show(
  WidgetTester tester,
  _Service service, {
  bool connected = true,
  VoidCallback? onOpenMap,
  String lang = 'ru',
}) async {
  final store = OnboardingStore(await SharedPreferences.getInstance());
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      locale: Locale(lang),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: Scaffold(
        body: PlacesTodayHost(
          key: UniqueKey(),
          childId: 'kid',
          childName: 'Umar',
          connected: connected,
          onOpenMap: onOpenMap ?? () {},
          service: service,
          store: store,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('a connected phone without places offers the map', (
    tester,
  ) async {
    final service = _Service();
    var opened = 0;
    await _show(tester, service, onOpenMap: () => opened++);
    expect(find.text('Узнавайте, что Umar уже в школе'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('places-open')));
    expect(opened, 1);

    service.places = [_school];
    closedModeTodayRefresh.value++;
    await tester.pumpAndSettle();
    expect(_card, findsNothing);
  });

  testWidgets('closed once, it stays closed', (tester) async {
    await _show(tester, _Service());
    await tester.tap(find.byKey(const ValueKey('places-hide')));
    await tester.pumpAndSettle();
    expect(_card, findsNothing);
    await _show(tester, _Service());
    expect(_card, findsNothing);
  });

  testWidgets('nothing without a phone, on an iPhone, or offline', (
    tester,
  ) async {
    await _show(tester, _Service(), connected: false);
    expect(_card, findsNothing);
    await _show(tester, _Service()..android = false);
    expect(_card, findsNothing);
    await _show(tester, _Service()..offline = true);
    expect(_card, findsNothing);
  });

  testWidgets('every language fits a small phone', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 640) * 2
      ..devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    for (final locale in S.delegate.supportedLocales) {
      await _show(tester, _Service(), lang: locale.languageCode);
      expect(_card, findsOneWidget, reason: '$locale');
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });
}
