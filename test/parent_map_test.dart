import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:safini/core/notifications/push_event.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/design_preview_data.dart';
import 'package:safini/features/child/data/services/app_block_service.dart';
import 'package:safini/features/location/location_service.dart';
import 'package:safini/features/location/parent_map_cubit.dart';
import 'package:safini/features/location/parent_map_screen.dart';
import 'package:safini/features/parent/presentation/screens/main/parent_main_screen.dart';
import 'package:safini/features/parent/presentation/screens/monitor/parent_today_view.dart';

class FakeLocationService extends LocationService {
  FakeLocationService() : super(Dio());

  bool sharing = false;
  ChildLocation? last;
  List<ChildLocation> points = const [];
  List<SafeZone> stored = [];
  PhoneLocationStatus status = const PhoneLocationStatus();
  bool failSave = false;
  bool freeLimit = false;
  final days = <DateTime>[];
  final switches = <bool>[];

  @override
  Future<(bool, ChildLocation?)> latest(String childId) async =>
      (sharing, last);

  @override
  Future<List<ChildLocation>> trail(String childId, DateTime day) async {
    days.add(day);
    return points;
  }

  @override
  Future<PhoneLocationStatus> phone(String childId) async => status;

  @override
  Future<List<SafeZone>> zones(String childId) async => stored;

  @override
  Future<void> setSharing(String childId, bool enabled) async {
    if (failSave) throw StateError('offline');
    switches.add(enabled);
    sharing = enabled;
  }

  @override
  Future<SafeZone> addZone(
    String childId, {
    required String name,
    required double lat,
    required double lng,
    required int radiusM,
  }) async {
    if (failSave) throw StateError('offline');
    if (freeLimit) {
      final options = RequestOptions();
      throw DioException(
        requestOptions: options,
        response: Response(
          requestOptions: options,
          statusCode: 402,
          headers: Headers.fromMap({
            'x-safini-limit': ['safe_zones'],
          }),
        ),
      );
    }
    final zone = SafeZone(
      id: 'z${stored.length + 1}',
      name: name,
      lat: lat,
      lng: lng,
      radiusM: radiusM,
    );
    stored = [...stored, zone];
    return zone;
  }

  @override
  Future<SafeZone> updateZone(
    String childId,
    String zoneId, {
    String? name,
    int? radiusM,
  }) async {
    final old = stored.firstWhere((z) => z.id == zoneId);
    final zone = SafeZone(
      id: zoneId,
      name: name ?? old.name,
      lat: old.lat,
      lng: old.lng,
      radiusM: radiusM ?? old.radiusM,
    );
    stored = [for (final z in stored) z.id == zoneId ? zone : z];
    return zone;
  }

  @override
  Future<void> deleteZone(String childId, String zoneId) async {
    stored = [
      for (final z in stored)
        if (z.id != zoneId) z,
    ];
  }
}

const school = SafeZone(
  id: 'z1',
  name: 'School',
  lat: 41.31,
  lng: 69.28,
  radiusM: 200,
);

ParentMapCubit cubitFor(FakeLocationService service) => ParentMapCubit(
  service,
  'child-1',
  clock: () => DateTime(2026, 11, 11, 15),
  refreshEvery: const Duration(hours: 1),
);

Widget host(Widget child, {String lang = 'en'}) => MaterialApp(
  theme: AppTheme.light,
  locale: Locale(lang),
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: child,
);

Widget standIn(
  BuildContext context,
  ParentMapState state,
  ParentMapCallbacks on,
) => GestureDetector(
  key: const ValueKey('map-stand-in'),
  onTap: () => on.onCameraMove(41.5, 69.5),
  onLongPress: () => on.onLongPress(41.3, 69.2),
  child: const ColoredBox(color: Colors.white),
);

Future<ParentMapCubit> pumpMap(
  WidgetTester tester,
  FakeLocationService service, {
  String lang = 'en',
  MyLocator? locate,
}) async {
  tester.view
    ..physicalSize = const Size(402, 874) * 3
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final cubit = cubitFor(service);
  addTearDown(cubit.close);
  await cubit.load();
  await tester.pumpWidget(
    host(
      BlocProvider.value(
        value: cubit,
        child: ParentMapScreen(
          childName: 'Ali',
          mapBuilder: standIn,
          locate: locate ?? () async => (MyLocation.unknown, null),
        ),
      ),
      lang: lang,
    ),
  );
  await tester.pumpAndSettle();
  return cubit;
}

void main() {
  group('ParentMapCubit', () {
    test('loads the switch, the last point, the day and the zones', () async {
      final service = FakeLocationService()
        ..sharing = true
        ..last = ChildLocation(lat: 41.3, lng: 69.2, recordedAt: DateTime(2026))
        ..stored = [school];
      final cubit = cubitFor(service);
      await cubit.load();
      expect(cubit.state.loading, isFalse);
      expect(cubit.state.sharing, isTrue);
      expect(cubit.state.latest?.lat, 41.3);
      expect(cubit.state.zones, [school]);
      expect(service.days, [DateTime(2026, 11, 11)]);
      await cubit.close();
    });

    test(
      'a day outside the 30 kept, or in the future, is not asked for',
      () async {
        final service = FakeLocationService()..sharing = true;
        final cubit = cubitFor(service);
        await cubit.load();
        await cubit.selectDay(DateTime(2026, 11, 12));
        await cubit.selectDay(DateTime(2026, 10, 1));
        await cubit.selectDay(DateTime(2026, 11, 9, 18));
        expect(service.days, [DateTime(2026, 11, 11), DateTime(2026, 11, 9)]);
        expect(cubit.state.day, DateTime(2026, 11, 9));
        await cubit.close();
      },
    );

    test('a switch the server refused stays where it was', () async {
      final service = FakeLocationService()..failSave = true;
      final cubit = cubitFor(service);
      await cubit.load();
      expect(await cubit.setSharing(true), isFalse);
      expect(cubit.state.sharing, isFalse);
      expect(cubit.state.saving, isFalse);
      service.failSave = false;
      expect(await cubit.setSharing(true), isTrue);
      expect(cubit.state.sharing, isTrue);
      await cubit.close();
    });

    test(
      'with sharing off the stored trail is hidden, and back when on',
      () async {
        final point = ChildLocation(
          lat: 42.87,
          lng: 74.6,
          recordedAt: DateTime(2026, 11, 11, 9),
        );
        final service = FakeLocationService()
          ..sharing = true
          ..last = point
          ..points = [point, point];
        final cubit = cubitFor(service);
        await cubit.load();
        expect(cubit.state.latest, isNotNull);
        expect(cubit.state.trail, hasLength(2));

        await cubit.setSharing(false);
        expect(cubit.state.sharing, isFalse);
        expect(cubit.state.latest, isNull);
        expect(cubit.state.trail, isEmpty);
        // A refresh while off keeps it hidden, though the server still has it.
        await cubit.load(quiet: true);
        expect(cubit.state.latest, isNull);
        expect(cubit.state.trail, isEmpty);

        await cubit.setSharing(true);
        expect(cubit.state.latest, isNotNull);
        expect(cubit.state.trail, hasLength(2));
        await cubit.close();
      },
    );

    test('zones are added, changed and removed in place', () async {
      final service = FakeLocationService()..sharing = true;
      final cubit = cubitFor(service);
      await cubit.load();
      await cubit.addZone(name: 'Home', lat: 41.2, lng: 69.1, radiusM: 150);
      expect(cubit.state.zones.single.name, 'Home');
      await cubit.updateZone(cubit.state.zones.single, radiusM: 300);
      expect(cubit.state.zones.single.radiusM, 300);
      await cubit.deleteZone(cubit.state.zones.single);
      expect(cubit.state.zones, isEmpty);
      await cubit.close();
    });
  });

  group('PhoneLocationStatus', () {
    test('null flags are waiting, an explicit false is turned off', () {
      final waiting = PhoneLocationStatus.fromJson({'status': 'active'});
      expect(waiting.waiting, isTrue);
      expect(waiting.turnedOff, isFalse);
      final off = PhoneLocationStatus.fromJson({
        'status': 'attention_required',
        'location_enabled': false,
        'location_permission': true,
        'background_location_permission': true,
      });
      expect(off.turnedOff, isTrue);
      expect(
        PhoneLocationStatus.fromJson({'status': 'not_configured'}).paired,
        isFalse,
      );
    });
  });

  group('ParentMapScreen', () {
    testWidgets('sharing off: the switch and why, nothing else', (
      tester,
    ) async {
      final service = FakeLocationService();
      await pumpMap(tester, service);
      expect(find.text('Map'), findsOneWidget);
      expect(
        find.textContaining('Turn on location sharing to see where Ali'),
        findsOneWidget,
      );
      expect(find.text('Safe zones'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('map-sharing')));
      await tester.pumpAndSettle();
      expect(service.switches, [true]);
      expect(find.text('Safe zones'), findsOneWidget);
    });

    testWidgets('sharing on but not yet allowed says it is waiting', (
      tester,
    ) async {
      await pumpMap(tester, FakeLocationService()..sharing = true);
      expect(
        find.text('Waiting for Ali to allow location on their phone.'),
        findsOneWidget,
      );
    });

    testWidgets('location switched off on the phone is the first thing said', (
      tester,
    ) async {
      final service = FakeLocationService()
        ..sharing = true
        ..status = PhoneLocationStatus(
          lastSeenAt: DateTime.now(),
          locationEnabled: false,
          locationPermission: true,
          backgroundPermission: true,
        );
      await pumpMap(tester, service, lang: 'ru');
      expect(
        find.text('На телефоне Ali выключена геолокация.'),
        findsOneWidget,
      );
    });

    testWidgets('a long press adds a zone with a name and a radius', (
      tester,
    ) async {
      final service = FakeLocationService()..sharing = true;
      await pumpMap(tester, service);
      await tester.longPress(find.byKey(const ValueKey('map-stand-in')));
      await tester.pumpAndSettle();
      expect(find.text('New place'), findsOneWidget);
      await tester.enterText(
        find.byKey(const ValueKey('map-zone-name')),
        'School',
      );
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('map-zone-save')));
      await tester.pumpAndSettle();
      expect(service.stored.single.name, 'School');
      expect(service.stored.single.radiusM, 200);
      expect(find.text('New place'), findsNothing);
      // The list is below the fold of the panel: pull it up.
      await tester.drag(find.text('Ali'), const Offset(0, -500));
      await tester.pumpAndSettle();
      expect(find.text('School'), findsOneWidget);
      expect(find.text('Radius: 200 m'), findsOneWidget);
    });

    testWidgets('my location asks the phone, and says why when it cannot', (
      tester,
    ) async {
      var asked = 0;
      var answer = (MyLocation.denied, null as LatLng?);
      await pumpMap(
        tester,
        FakeLocationService()..sharing = true,
        locate: () async {
          asked++;
          return answer;
        },
      );
      final button = find.byKey(const ValueKey('map-my-location'));
      expect(button, findsOneWidget);

      await tester.tap(button);
      await tester.pump();
      expect(asked, 1);
      expect(
        find.text('Allow location for Safini to see where you are.'),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 5));

      answer = (MyLocation.off, null);
      await tester.tap(button);
      await tester.pump();
      expect(
        find.text('Turn on location on your phone to see where you are.'),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 5));

      answer = (MyLocation.found, const LatLng(42.87, 74.6));
      await tester.tap(button);
      await tester.pump();
      expect(asked, 3);
      expect(find.textContaining('see where you are'), findsNothing);
      await tester.pumpAndSettle();
    });

    testWidgets('the button adds a place in the middle of the map', (
      tester,
    ) async {
      final service = FakeLocationService()..sharing = true;
      await pumpMap(tester, service);
      await tester.tap(find.byKey(const ValueKey('map-add-place')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('map-centre-pin')), findsOneWidget);
      await tester.tapAt(const Offset(200, 200));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('map-place-here')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('map-zone-name')),
        'School',
      );
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('map-zone-save')));
      await tester.pumpAndSettle();
      expect(service.stored.single.lat, 41.5);
      expect(service.stored.single.lng, 69.5);
      expect(find.byKey(const ValueKey('map-centre-pin')), findsNothing);
    });

    testWidgets('a place is deleted from the list, after asking', (
      tester,
    ) async {
      final service = FakeLocationService()
        ..sharing = true
        ..stored = [school];
      await pumpMap(tester, service);
      await tester.drag(find.text('Ali'), const Offset(0, -500));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('map-zone-remove-z1')));
      await tester.pumpAndSettle();
      expect(find.text('Delete School?'), findsOneWidget);
      expect(service.stored, hasLength(1));
      await tester.tap(find.byKey(const ValueKey('map-zone-remove-yes')));
      await tester.pumpAndSettle();
      expect(service.stored, isEmpty);
    });

    testWidgets('the location button rides on the edge of the panel', (
      tester,
    ) async {
      await pumpMap(tester, FakeLocationService()..sharing = true);
      final button = find.byKey(const ValueKey('map-my-location'));
      final resting = tester.getBottomLeft(button).dy;
      await tester.drag(find.text('Ali'), const Offset(0, 120));
      await tester.pumpAndSettle();
      expect(tester.getBottomLeft(button).dy, greaterThan(resting + 60));
    });

    testWidgets('choosing a place can be cancelled', (tester) async {
      final service = FakeLocationService()..sharing = true;
      await pumpMap(tester, service);
      await tester.tap(find.byKey(const ValueKey('map-add-place')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('map-place-cancel')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('map-centre-pin')), findsNothing);
      expect(find.byKey(const ValueKey('map-add-place')), findsOneWidget);
      expect(service.stored, isEmpty);
    });

    testWidgets('past the free place the form leaves without an error', (
      tester,
    ) async {
      final service = FakeLocationService()
        ..sharing = true
        ..freeLimit = true;
      await pumpMap(tester, service);
      await tester.longPress(find.byKey(const ValueKey('map-stand-in')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('map-zone-name')),
        'Home',
      );
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('map-zone-save')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('map-zone-name')), findsNothing);
      expect(find.textContaining('save'), findsNothing);
    });

    testWidgets('no zone is added while sharing is off', (tester) async {
      final service = FakeLocationService();
      await pumpMap(tester, service);
      await tester.longPress(find.byKey(const ValueKey('map-stand-in')));
      await tester.pumpAndSettle();
      expect(find.text('New place'), findsNothing);
    });

    testWidgets('every language fits without overflow', (tester) async {
      for (final lang in [
        'en',
        'ru',
        'uz',
        'ky',
        'kk',
        'tr',
        'es',
        'pt',
        'de',
        'fr',
        'id',
        'ar',
      ]) {
        await pumpMap(
          tester,
          FakeLocationService()
            ..sharing = true
            ..stored = [school],
          lang: lang,
        );
        expect(tester.takeException(), isNull, reason: lang);
      }
    });
  });

  group('Today', () {
    testWidgets('the map button sits left of the bell and opens the map', (
      tester,
    ) async {
      var opened = 0;
      await tester.pumpWidget(
        host(
          ParentTodayView(
            data: SampleData.parentToday,
            onSelectKid: (_) {},
            onOpenSettings: () {},
            onOpenNotifications: () {},
            onOpenMap: () => opened++,
            onOpenReview: (_) {},
            onApproveReview: (_) {},
            onOpenLimits: () {},
          ),
        ),
      );
      await tester.pump();
      final map = find.byKey(const ValueKey('today-open-map'));
      expect(map, findsOneWidget);
      await tester.tap(map);
      expect(opened, 1);
    });

    testWidgets('no button without a map to open', (tester) async {
      await tester.pumpWidget(
        host(
          ParentTodayView(
            data: SampleData.parentToday,
            onSelectKid: (_) {},
            onOpenSettings: () {},
            onOpenReview: (_) {},
            onApproveReview: (_) {},
            onOpenLimits: () {},
          ),
        ),
      );
      await tester.pump();
      expect(find.byKey(const ValueKey('today-open-map')), findsNothing);
    });
  });

  group('my location on iPhone', () {
    final calls = <String>[];

    /// Answers the maps channel like AppDelegate: [statuses] one per
    /// locationStatus call, [fix] for currentLocation.
    void answer(List<String> statuses, {Object? fix}) {
      calls.clear();
      var asked = 0;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(AppBlockService.mapsChannel, (call) async {
            calls.add(call.method);
            switch (call.method) {
              case 'locationStatus':
                return statuses[asked++];
              case 'currentLocation':
                if (fix is PlatformException) throw fix;
                return fix;
            }
            return null;
          });
    }

    setUp(TestWidgetsFlutterBinding.ensureInitialized);
    tearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(AppBlockService.mapsChannel, null),
    );

    test('asks once, then takes the fix', () async {
      answer(['notDetermined', 'granted'], fix: {'lat': 42.87, 'lng': 74.6});
      expect(await locateThisIPhone(const AppBlockService()), (
        MyLocation.found,
        const LatLng(42.87, 74.6),
      ));
      expect(calls, [
        'locationStatus',
        'requestLocationPermission',
        'locationStatus',
        'currentLocation',
      ]);
    });

    test('a refusal is denied and takes no fix', () async {
      answer(['notDetermined', 'denied']);
      expect(
        (await locateThisIPhone(const AppBlockService())).$1,
        MyLocation.denied,
      );
      expect(calls, isNot(contains('currentLocation')));

      answer(['denied']);
      expect(
        (await locateThisIPhone(const AppBlockService())).$1,
        MyLocation.denied,
      );
      expect(calls, ['locationStatus']);
    });

    test('Location Services off never asks', () async {
      answer(['off']);
      expect(
        (await locateThisIPhone(const AppBlockService())).$1,
        MyLocation.off,
      );
      expect(calls, ['locationStatus']);
    });

    test('no fix or a native error is unknown', () async {
      answer(['granted']);
      expect(
        (await locateThisIPhone(const AppBlockService())).$1,
        MyLocation.unknown,
      );

      answer(['granted'], fix: PlatformException(code: 'permission'));
      expect(
        (await locateThisIPhone(const AppBlockService())).$1,
        MyLocation.unknown,
      );
    });
  });

  test('the map starts on the family city before the first point', () {
    const bishkek = LatLng(42.8746, 74.5698);
    const tashkent = LatLng(41.3111, 69.2797);
    expect(mapCenterFor('Asia/Bishkek'), bishkek);
    expect(mapCenterFor('Asia/Tashkent'), tashkent);
    expect(mapCenterFor('Asia/Almaty').latitude, closeTo(43.24, 0.01));
    // Fixed offsets are what older families stored (SAF-127).
    expect(mapCenterFor('UTC+06:00'), bishkek);
    expect(mapCenterFor('UTC+05:00'), tashkent);
    expect(mapCenterFor(null), bishkek);
    expect(mapCenterFor('Europe/Berlin'), bishkek);
  });

  test('arriving and leaving pushes open the child\'s map over Today', () {
    for (final wire in ['zone_arrived', 'zone_left']) {
      final target = PushEvent.fromData({
        'type': wire,
        'child_id': 'c-1',
      })!.target;
      expect(target.destination, PushDestination.parentMap);
      expect(target.childId, 'c-1');
      expect(target.destination.isParent, isTrue);
      expect(ParentMainScreen.tabFor(target.destination), 0);
    }
  });
}
