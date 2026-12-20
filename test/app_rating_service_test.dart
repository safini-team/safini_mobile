import 'package:flutter_test/flutter_test.dart';
import 'package:safini/features/app_rating/app_rating_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakePlatform implements ReviewPlatform {
  bool available = true;
  bool throws = false;
  int requests = 0;
  final storeIds = <String>[];

  @override
  Future<bool> isAvailable() async {
    if (throws) throw StateError('plugin missing');
    return available;
  }

  @override
  Future<void> requestReview() async => requests++;

  @override
  Future<void> openStoreListing({required String appStoreId}) async {
    if (throws) throw StateError('no store');
    storeIds.add(appStoreId);
  }
}

void main() {
  late _FakePlatform platform;
  late SharedPreferences prefs;
  late AppRatingService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    platform = _FakePlatform();
    service = AppRatingService(
      prefs,
      platform: platform,
      promptDelay: Duration.zero,
    );
  });

  test('asks once, on the third approved task', () async {
    await service.taskApproved();
    await service.taskApproved();
    expect(platform.requests, 0);
    expect(service.hasPrompted, isFalse);

    await service.taskApproved();
    expect(platform.requests, 1);
    expect(service.hasPrompted, isTrue);

    await service.taskApproved();
    await service.taskApproved();
    expect(platform.requests, 1, reason: 'never asks a second time');
  });

  test('the count survives an app restart', () async {
    await service.taskApproved();
    await service.taskApproved();

    final restarted = AppRatingService(
      prefs,
      platform: platform,
      promptDelay: Duration.zero,
    );
    await restarted.taskApproved();
    expect(platform.requests, 1);
  });

  test('when the OS cannot ask, the ask waits for a later approval', () async {
    platform.available = false;
    for (var i = 0; i < 3; i++) {
      await service.taskApproved();
    }
    expect(platform.requests, 0);
    expect(service.hasPrompted, isFalse);

    platform.available = true;
    await service.taskApproved();
    expect(platform.requests, 1);
    expect(service.hasPrompted, isTrue);
  });

  test('a failing plugin never throws into the caller', () async {
    platform.throws = true;
    for (var i = 0; i < 3; i++) {
      await service.taskApproved();
    }
    await service.openStoreListing();
    expect(platform.requests, 0);
  });

  test('without shared preferences it does nothing', () async {
    final noPrefs = AppRatingService(
      null,
      platform: platform,
      promptDelay: Duration.zero,
    );
    for (var i = 0; i < 5; i++) {
      await noPrefs.taskApproved();
    }
    expect(platform.requests, 0);
  });

  test('the settings row opens the store page for Safini', () async {
    await service.openStoreListing();
    expect(platform.storeIds, [AppRatingService.appStoreId]);
  });
}
