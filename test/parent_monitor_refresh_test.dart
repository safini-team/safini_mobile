import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/models/data/services/device_usage_service.dart';
import 'package:safini/features/models/domain/models/device_usage.dart';
import 'package:safini/features/models/domain/models/family_model.dart';
import 'package:safini/features/models/domain/models/phone_status.dart';
import 'package:safini/features/parent/domain/models/child_app_usage_model.dart';
import 'package:safini/features/parent/domain/repositories/i_parent_app_usage_repository.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_state.dart';
import 'package:safini/features/parent/presentation/cubit/parent_monitor_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_monitor_state.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_state.dart';
import 'package:safini/features/parent/domain/models/screen_time_model.dart';
import 'package:safini/features/fini/demo/fini_demo.dart';
import 'package:safini/features/fini/demo/fini_demo_repository.dart';
import 'package:safini/features/fini/domain/fini_models.dart';

/// Coins and the streak on the Today card come from the child rows in the
/// family, and the monitor only fetched the family when it had none. Approving
/// a task or the child spending on the block screen left the card showing the
/// balance from app start, while the usage under it updated.
FamilyModel _family(Map<String, int> coinsByChild) => FamilyModel.fromJson({
  'id': 'family',
  'children': [
    for (final entry in coinsByChild.entries)
      {'id': entry.key, 'nickname': entry.key, 'coins_balance': entry.value},
  ],
});

class _Family extends Fake implements ParentFamilyCubit {
  _Family(this._family);

  FamilyModel _family;
  int loads = 0;
  final _controller = StreamController<ParentFamilyState>.broadcast();

  void serve(FamilyModel family) => _family = family;

  @override
  ParentFamilyState get state => ParentFamilyState.initial(family: _family);

  @override
  Stream<ParentFamilyState> get stream => _controller.stream;

  @override
  Future<void> loadCurrentFamily({bool refresh = false}) async {
    if (refresh) loads++;
  }
}

class _Usage extends Fake implements IParentAppUsageRepository {
  final requested = <String>[];

  @override
  Future<Either<Failure, ChildAppUsageSnapshot>> fetchAppUsage(
    String childId,
  ) async {
    requested.add(childId);
    return const Right(ChildAppUsageSnapshot.empty);
  }

  @override
  Future<String?> fetchChildFaceEmoji(String childId) async => null;
}

class _DeviceUsage extends Fake implements DeviceUsageService {
  @override
  Future<PhoneStatus?> fetchPhoneStatus(String childId) async => null;

  _DeviceUsage({this.today});

  /// The family-local day the API answers with; null like an older fake.
  final String? today;
  final requested = <String>[];
  final weeks = <(String, String)>[];

  @override
  Future<Either<Failure, WeekUsage>> fetchWeek(
    String childId,
    String today,
  ) async {
    weeks.add((childId, today));
    return Right(
      WeekUsage(
        days: [DayUsage(date: DateTime(2026, 9, 25), minutes: 90)],
        apps: [DeviceUsageApp(displayName: childId, usedMinutes: 90)],
      ),
    );
  }

  @override
  Future<Either<Failure, DeviceUsage>> fetch(String childId) async {
    requested.add(childId);
    return Right(
      DeviceUsage(
        usageDate: today,
        usageAvailable: true,
        totalMinutes: 40,
        apps: [DeviceUsageApp(displayName: childId, usedMinutes: 40)],
      ),
    );
  }
}

/// A phone with no app time today.
class _QuietUsage extends _DeviceUsage {
  final asked = <String>[];

  @override
  Future<Either<Failure, DeviceUsage>> fetch(String childId) async =>
      const Right(DeviceUsage.empty);

  @override
  Future<PhoneStatus?> fetchPhoneStatus(String childId) async {
    asked.add(childId);
    return const PhoneStatus(status: 'signed_out');
  }
}

class _CountingFini extends FiniDemoRepository {
  _CountingFini() : super(FiniDemoState.runningPlan);

  final asked = <String>[];

  @override
  Future<List<FiniPool>> pools(String childId) {
    asked.add(childId);
    return super.pools(childId);
  }
}

class _DelayedUsage extends _Usage {
  final replies = <String, Completer<Either<Failure, ChildAppUsageSnapshot>>>{};
  @override
  Future<Either<Failure, ChildAppUsageSnapshot>> fetchAppUsage(String childId) {
    requested.add(childId);
    // A prefetch of a child already on its way shares the pending reply.
    return replies.putIfAbsent(childId, Completer.new).future;
  }

  void finish(String id, int minutes) => replies[id]!.complete(
    Right(
      ChildAppUsageSnapshot(
        apps: const [],
        screenTime: ScreenTimeModel(
          limitMinutes: minutes,
          usedMinutes: 0,
          remainingMinutes: minutes,
        ),
      ),
    ),
  );
}

void main() {
  test(
    'Today discards a slow response for the previously selected child',
    () async {
      final family = _Family(_family({'amir': 25, 'zilola': 40}));
      final usage = _DelayedUsage();
      final cubit = ParentMonitorCubit(family, usage);
      addTearDown(cubit.close);
      final first = cubit.loadMonitorData(childId: 'amir');
      await Future<void>.delayed(Duration.zero);
      final second = cubit.loadMonitorData(childId: 'zilola');
      await Future<void>.delayed(Duration.zero);
      usage.finish('zilola', 15);
      await second;
      usage.finish('amir', 90);
      await first;
      expect((cubit.state as ParentMonitorLoaded).selectedChild?.id, 'zilola');
      expect((cubit.state as ParentMonitorLoaded).screenTime.limitMinutes, 15);
    },
  );

  test(
    'Limits discards a slow response for the previously selected child',
    () async {
      final family = _Family(_family({'amir': 25, 'zilola': 40}));
      final usage = _DelayedUsage();
      final cubit = ParentAppsCubit(family, usage);
      addTearDown(cubit.close);
      final first = cubit.loadAppLimits(childId: 'amir');
      final second = cubit.loadAppLimits(childId: 'zilola');
      usage.finish('zilola', 15);
      await second;
      usage.finish('amir', 90);
      await first;
      expect(cubit.childId, 'zilola');
      expect((cubit.state as ParentAppsLoaded).screenTime.limitMinutes, 15);
    },
  );

  test('a reload refetches the family, so the coin balance is current', () async {
    final family = _Family(_family({'amir': 25}));
    final cubit = ParentMonitorCubit(family, _Usage());
    addTearDown(cubit.close);

    await cubit.loadMonitorData();
    expect(
      (cubit.state as ParentMonitorLoaded).selectedChild?.coinsBalance,
      25,
    );

    // The parent approves a task on this device and the child spends on theirs.
    family.serve(_family({'amir': 15}));
    await cubit.loadMonitorData();

    expect(family.loads, 2);
    expect(
      (cubit.state as ParentMonitorLoaded).selectedChild?.coinsBalance,
      15,
    );
  });

  test('a reload keeps the child the parent was looking at', () async {
    final family = _Family(_family({'amir': 25, 'zilola': 40}));
    final usage = _Usage();
    final cubit = ParentMonitorCubit(family, usage);
    addTearDown(cubit.close);

    await cubit.loadMonitorData();
    await cubit.selectChild(1);
    expect((cubit.state as ParentMonitorLoaded).selectedChild?.id, 'zilola');

    await cubit.loadMonitorData();

    expect((cubit.state as ParentMonitorLoaded).selectedChild?.id, 'zilola');
    expect(usage.requested.last, 'zilola');
  });

  test('a day with no apps asks why, for every child', () async {
    final family = _Family(_family({'amir': 25, 'zilola': 40}));
    final usage = _QuietUsage();
    final cubit = ParentMonitorCubit(family, _Usage(), deviceUsage: usage);
    addTearDown(cubit.close);

    await cubit.loadMonitorData();
    await pumpEventQueue();

    expect(
      (cubit.state as ParentMonitorLoaded).phoneStatus?.status,
      'signed_out',
    );
    // The other child is loaded ahead, so switching shows the reason at once.
    expect(usage.asked, ['amir', 'zilola']);
    await cubit.selectChild(1);
    expect((cubit.state as ParentMonitorLoaded).selectedChild?.id, 'zilola');
    expect((cubit.state as ParentMonitorLoaded).phoneStatus, isNotNull);
  });

  test('it falls back to the first child when that one is gone', () async {
    final family = _Family(_family({'amir': 25, 'zilola': 40}));
    final cubit = ParentMonitorCubit(family, _Usage());
    addTearDown(cubit.close);

    await cubit.loadMonitorData();
    await cubit.selectChild(1);
    family.serve(_family({'amir': 25}));
    await cubit.loadMonitorData();

    expect((cubit.state as ParentMonitorLoaded).selectedChild?.id, 'amir');
  });

  test('every app the child used loads with the day, per child', () async {
    final family = _Family(_family({'amir': 25, 'zilola': 40}));
    final device = _DeviceUsage();
    final cubit = ParentMonitorCubit(family, _Usage(), deviceUsage: device);
    addTearDown(cubit.close);

    await cubit.loadMonitorData();
    expect(
      (cubit.state as ParentMonitorLoaded).deviceUsage?.apps.single.displayName,
      'amir',
    );

    await cubit.selectChild(1);
    expect(device.requested.toSet(), {'amir', 'zilola'});
    expect(
      (cubit.state as ParentMonitorLoaded).deviceUsage?.apps.single.displayName,
      'zilola',
    );
  });

  test('switching to a prefetched child calls nothing', () async {
    final family = _Family(_family({'amir': 25, 'zilola': 40}));
    final device = _DeviceUsage(today: '2026-09-26');
    final usage = _Usage();
    final cubit = ParentMonitorCubit(family, usage, deviceUsage: device);
    addTearDown(cubit.close);

    await cubit.loadMonitorData();
    await pumpEventQueue();
    expect(usage.requested, ['amir', 'zilola']);

    await cubit.selectChild(1);
    await cubit.selectChild(0);
    await cubit.selectChild(1);
    final loaded = cubit.state as ParentMonitorLoaded;
    expect(loaded.selectedChild?.id, 'zilola');
    expect(loaded.weekUsage, isNotNull);
    expect(usage.requested, ['amir', 'zilola']);
    expect(family.loads, 1);
  });

  test('Limits shows a prefetched child without a skeleton or a call', () async {
    final family = _Family(_family({'amir': 25, 'zilola': 40}));
    final usage = _Usage();
    final cubit = ParentAppsCubit(family, usage);
    addTearDown(cubit.close);

    await cubit.loadAppLimits();
    await pumpEventQueue();
    final states = <Object>[];
    final sub = cubit.stream.listen(states.add);
    addTearDown(sub.cancel);

    expect(cubit.isFreshFor('zilola'), isTrue);
    await pumpEventQueue();
    expect(cubit.childId, 'zilola');
    expect(states.whereType<ParentAppsLoading>(), isEmpty);
    expect(usage.requested, ['amir', 'zilola']);
  });

  test('Limits reads Fini pools with the rules and keeps them per child', () async {
    final family = _Family(_family({'amir': 25, 'zilola': 40}));
    final fini = _CountingFini();
    final cubit = ParentAppsCubit(family, _Usage(), fini: fini);
    addTearDown(cubit.close);

    await cubit.loadAppLimits();
    await pumpEventQueue();
    final pools = (cubit.state as ParentAppsLoaded).pools;
    expect(pools.single.intent, GoalIntent.games);
    expect(pools.single.limitMinutes, 98);
    expect(fini.asked, ['amir', 'zilola']);

    expect(cubit.isFreshFor('zilola'), isTrue);
    expect((cubit.state as ParentAppsLoaded).pools, hasLength(1));
    expect(fini.asked, ['amir', 'zilola']);
  });

  test('last week loads after the day, for the day the API is on', () async {
    final family = _Family(_family({'amir': 25}));
    final device = _DeviceUsage(today: '2026-09-26');
    final cubit = ParentMonitorCubit(family, _Usage(), deviceUsage: device);
    addTearDown(cubit.close);

    await cubit.loadMonitorData();

    expect(device.weeks, [('amir', '2026-09-26')]);
    final week = (cubit.state as ParentMonitorLoaded).weekUsage;
    expect(week?.apps.single.displayName, 'amir');
    expect(week?.totalMinutes, 90);
  });
}
