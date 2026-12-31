import 'package:safini/features/parent/presentation/widgets/family/oldest_first.dart';
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/utils/tab_freshness.dart';
import 'package:safini/features/models/data/services/device_usage_service.dart';
import 'package:safini/features/models/domain/models/device_usage.dart';
import 'package:safini/features/models/domain/models/family_model.dart';
import 'package:safini/features/parent/domain/models/child_app_usage_model.dart';
import 'package:safini/features/parent/domain/models/screen_time_model.dart';
import 'package:safini/features/parent/domain/repositories/i_parent_app_usage_repository.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_monitor_state.dart';

class ParentMonitorCubit extends Cubit<ParentMonitorState> {
  final ParentFamilyCubit _familyCubit;
  final IParentAppUsageRepository _appUsageRepo;
  final DeviceUsageService? _deviceUsage;
  StreamSubscription? _familySub;

  List<ChildSummaryModel> _children = const [];
  int _selectedIndex = 0;
  int _loadGeneration = 0;
  List<ChildAppUsageModel> _appUsage = const [];
  ScreenTimeModel _screenTime = ScreenTimeModel.none;
  DateTime? _loadedAt;

  // Every child seen this session, so a switch shows them at once and
  // refetches only when the copy is stale.
  final _byChild = <String, ParentMonitorLoaded>{};
  final _usageByChild = <String, ChildAppUsageSnapshot>{};
  final _loadedAtByChild = <String, DateTime>{};
  bool _prefetched = false;

  ParentMonitorCubit(
    this._familyCubit,
    this._appUsageRepo, {
    DeviceUsageService? deviceUsage,
  }) : _deviceUsage = deviceUsage,
       super(const ParentMonitorInitial()) {
    _familySub = _familyCubit.stream.listen((familyState) {
      if (familyState.family == null) return;
      final selectedId = _children.elementAtOrNull(_selectedIndex)?.id;
      _children = _childrenFromFamily(familyState.family);
      if (_children.isEmpty) {
        emit(const ParentMonitorNoChild());
        return;
      }
      if (state is ParentMonitorLoaded) {
        final index = _children.indexWhere((child) => child.id == selectedId);
        if (index == -1) {
          unawaited(loadMonitorData());
          return;
        }
        _selectedIndex = index;
        emit(
          (state as ParentMonitorLoaded).copyWith(
            children: _children,
            selectedIndex: _selectedIndex,
          ),
        );
      }
    });
  }

  @override
  void onChange(Change<ParentMonitorState> change) {
    super.onChange(change);
    final next = change.nextState;
    final id = next is ParentMonitorLoaded ? next.selectedChild?.id : null;
    if (id != null) _byChild[id] = next as ParentMonitorLoaded;
  }

  /// Puts a cached child on screen. False when there is none.
  bool _showCached(String childId) {
    final cached = _byChild[childId];
    final index = _children.indexWhere((child) => child.id == childId);
    if (cached == null || index == -1) return false;
    ++_loadGeneration;
    _selectedIndex = index;
    final usage = _usageByChild[childId] ?? ChildAppUsageSnapshot.empty;
    _appUsage = usage.apps;
    _screenTime = usage.screenTime;
    _loadedAt = _loadedAtByChild[childId];
    emit(cached.copyWith(children: _children, selectedIndex: index));
    return true;
  }

  @override
  Future<void> close() {
    _familySub?.cancel();
    return super.close();
  }

  List<ChildSummaryModel> _childrenFromFamily(FamilyModel? family) {
    if (family == null) return const [];
    return oldestFirst(family.children.where((c) => c.id.isNotEmpty));
  }

  /// Whether switching back to Today can skip the refetch for [childId].
  ///
  /// Another child that is cached and fresh is put on screen right here.
  bool isFreshFor(String? childId) {
    final current = state;
    final shown = current is ParentMonitorLoaded
        ? current.selectedChild?.id
        : null;
    if (childId == null || childId == shown) {
      return current is ParentMonitorLoaded && isTabFresh(_loadedAt);
    }
    return isTabFresh(_loadedAtByChild[childId]) && _showCached(childId);
  }

  /// [childId] switches to that child, e.g. the one a tapped push is about.
  ///
  /// A refresh of the child already on screen keeps it there and swaps the new
  /// numbers in when they land. Only a first load or a different child shows
  /// the skeleton, so switching tabs never blanks Today.
  Future<void> loadMonitorData({String? childId}) async {
    final onScreen = state is ParentMonitorLoaded
        ? (state as ParentMonitorLoaded).selectedChild?.id
        : null;
    if (childId != null && childId != onScreen) _showCached(childId);
    final generation = ++_loadGeneration;
    final shown = state is ParentMonitorLoaded
        ? state as ParentMonitorLoaded
        : null;
    final sameChild =
        shown != null &&
        (childId == null || shown.selectedChild?.id == childId);
    if (!sameChild) emit(const ParentMonitorLoading());

    // Always refetch the family. The coin balance and the streak on the card
    // come from the child rows in it, so skipping this when a family was
    // already loaded left a pull-to-refresh showing the balance from app
    // start, while the usage below it updated.
    final selectedId =
        childId ??
        (_children.length > _selectedIndex
            ? _children[_selectedIndex].id
            : null);
    await _familyCubit.loadCurrentFamily(refresh: true);

    if (isClosed || generation != _loadGeneration) return;
    _children = _childrenFromFamily(_familyCubit.state.family);
    // Keep looking at the same child across a refresh; only fall back to the
    // first one when that child is gone.
    final keptIndex = _children.indexWhere((c) => c.id == selectedId);
    _selectedIndex = keptIndex == -1 ? 0 : keptIndex;

    if (_children.isEmpty) {
      emit(const ParentMonitorNoChild());
      return;
    }

    final child = _children[_selectedIndex];
    // The past week is fetched after Today is up; keep the one on screen so
    // the chart does not drop out and come back on every refresh.
    final keptWeek = shown?.selectedChild?.id == child.id
        ? shown?.weekUsage
        : null;
    final keptStatus = shown?.selectedChild?.id == child.id
        ? shown?.phoneStatus
        : null;
    // All three together: face emoji used to wait for the usage call.
    final deviceUsage = _fetchDeviceUsage(child.id);
    final faceEmojiFuture = _appUsageRepo.fetchChildFaceEmoji(child.id);
    final result = await _appUsageRepo.fetchAppUsage(child.id);
    final faceEmoji = await faceEmojiFuture;
    final deviceSnapshot = await deviceUsage;
    if (isClosed || generation != _loadGeneration) return;
    result.fold(_clearUsage, _takeUsage);
    _loadedAt = DateTime.now();
    _usageByChild[child.id] = ChildAppUsageSnapshot(
      apps: _appUsage,
      screenTime: _screenTime,
    );
    _loadedAtByChild[child.id] = _loadedAt!;
    emit(
      ParentMonitorLoaded(
        children: _children,
        selectedIndex: _selectedIndex,
        faceEmoji: faceEmoji,
        // TODO(backend): no GET endpoint for steps yet (only POST /steps).
        stepsToday: 0,
        stepsChange: '',
        // TODO(backend): no "lessons" concept exposed by the API yet.
        lessonsToday: '0/0',
        lessonsChange: '',
        // TODO(backend): app-usage only returns today; no weekly aggregation.
        weeklyUsage: const [0, 0, 0, 0, 0, 0, 0],
        appLimits: _appUsage.map(_toLimitMap).toList(),
        screenTime: _screenTime,
        deviceUsage: deviceSnapshot,
        weekUsage: keptWeek,
        phoneStatus: keptStatus,
      ),
    );
    await Future.wait([
      _loadWeek(generation, child.id, deviceSnapshot),
      _loadPhoneStatus(generation, child.id, deviceSnapshot),
    ]);
    if (!_prefetched && !isClosed) {
      _prefetched = true;
      unawaited(_prefetch());
    }
  }

  /// Loads the other children quietly, one after another, so the first
  /// switch to them is instant. Nothing on screen changes.
  Future<void> _prefetch() async {
    for (final child in List.of(_children)) {
      if (isClosed) return;
      if (_byChild.containsKey(child.id)) continue;
      final deviceUsage = _fetchDeviceUsage(child.id);
      final faceEmojiFuture = _appUsageRepo.fetchChildFaceEmoji(child.id);
      final result = await _appUsageRepo.fetchAppUsage(child.id);
      final faceEmoji = await faceEmojiFuture;
      final deviceSnapshot = await deviceUsage;
      final date = deviceSnapshot?.usageDate;
      final week =
          _deviceUsage != null &&
              date != null &&
              deviceSnapshot!.usageAvailable
          ? (await _deviceUsage.fetchWeek(
              child.id,
              date,
            )).fold((_) => null, (week) => week)
          : null;
      final phoneStatus = _isQuiet(deviceSnapshot)
          ? await _deviceUsage?.fetchPhoneStatus(child.id)
          : null;
      if (isClosed || _byChild.containsKey(child.id)) continue;
      final usage = result.fold(
        (_) => ChildAppUsageSnapshot.empty,
        (snapshot) => snapshot,
      );
      final index = _children.indexWhere((c) => c.id == child.id);
      if (index == -1) continue;
      _usageByChild[child.id] = usage;
      _loadedAtByChild[child.id] = DateTime.now();
      _byChild[child.id] = ParentMonitorLoaded(
        children: _children,
        selectedIndex: index,
        faceEmoji: faceEmoji,
        stepsToday: 0,
        stepsChange: '',
        lessonsToday: '0/0',
        lessonsChange: '',
        weeklyUsage: const [0, 0, 0, 0, 0, 0, 0],
        appLimits: usage.apps.map(_toLimitMap).toList(),
        screenTime: usage.screenTime,
        deviceUsage: deviceSnapshot,
        weekUsage: week,
        phoneStatus: phoneStatus,
      );
    }
  }

  /// After Today is on screen, so the past week never holds it up.
  Future<void> _loadWeek(
    int generation,
    String childId,
    DeviceUsage? today,
  ) async {
    final service = _deviceUsage;
    final date = today?.usageDate;
    if (service == null || date == null || !today!.usageAvailable) return;
    final result = await service.fetchWeek(childId, date);
    if (isClosed || generation != _loadGeneration) return;
    final current = state;
    if (current is! ParentMonitorLoaded) return;
    result.fold((_) {}, (week) => emit(current.copyWith(weekUsage: week)));
  }

  /// No app time to show, on a phone that would report it.
  static bool _isQuiet(DeviceUsage? today) =>
      today == null || (today.usageAvailable && today.apps.isEmpty);

  /// Only when Today has no apps: the reason is all the screen can show.
  Future<void> _loadPhoneStatus(
    int generation,
    String childId,
    DeviceUsage? today,
  ) async {
    final service = _deviceUsage;
    if (service == null || !_isQuiet(today)) return;
    final status = await service.fetchPhoneStatus(childId);
    if (isClosed || generation != _loadGeneration || status == null) return;
    final current = state;
    if (current is! ParentMonitorLoaded) return;
    emit(current.copyWith(phoneStatus: status));
  }

  /// Started before the other requests and awaited after them, so the three
  /// load together. A failure leaves the list on the rule rows.
  Future<DeviceUsage?> _fetchDeviceUsage(String childId) async {
    final service = _deviceUsage;
    if (service == null) return null;
    final result = await service.fetch(childId);
    return result.fold((_) => null, (usage) => usage);
  }

  /// Called when the parent swipes the progress card to another child.
  Future<void> selectChild(int index) async {
    if (index < 0 || index >= _children.length) return;
    final id = _children[index].id;
    if (isFreshFor(id)) return;
    await loadMonitorData(childId: id);
  }

  void _clearUsage(Object _) {
    _appUsage = const [];
    _screenTime = ScreenTimeModel.none;
  }

  void _takeUsage(ChildAppUsageSnapshot snapshot) {
    _appUsage = snapshot.apps;
    _screenTime = snapshot.screenTime;
  }

  Map<String, dynamic> _toLimitMap(ChildAppUsageModel app) {
    return {
      'slug': app.appSlug,
      'name': app.displayName,
      'used': app.usedMinutes,
      'limit': app.dailyLimitMinutes,
      'icon': app.iconUrl,
      'isLimited': app.isLimited,
      'canRedeem': app.canRedeem,
      'cost': app.redeemCoinCost,
      'reward': app.redeemRewardMinutes,
    };
  }

  /// Toggles whether the daily limit applies for the selected child and
  /// persists it via PUT /children/{id}/app-rules/{slug}. Optimistic with
  /// revert on failure.
  Future<void> toggleAppLimit(String appSlug, bool isLimited) async {
    final current = state;
    if (current is! ParentMonitorLoaded) return;
    final child = current.selectedChild;
    if (child == null) return;

    final index = _appUsage.indexWhere((a) => a.appSlug == appSlug);
    if (index == -1) return;

    final previous = _appUsage;
    _appUsage = List.of(_appUsage)
      ..[index] = _appUsage[index].copyWith(isLimited: isLimited);
    emit(current.copyWith(appLimits: _appUsage.map(_toLimitMap).toList()));

    final result = await _appUsageRepo.updateAppRule(
      child.id,
      _appUsage[index],
    );

    result.fold((_) {
      // Revert on failure.
      _appUsage = previous;
      if (state is ParentMonitorLoaded) {
        emit(
          (state as ParentMonitorLoaded).copyWith(
            appLimits: _appUsage.map(_toLimitMap).toList(),
          ),
        );
      }
    }, (_) {});
  }
}
