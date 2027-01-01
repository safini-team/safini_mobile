import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/features/location/location_service.dart';
import 'package:safini/features/subscription/free_limit.dart';

class ParentMapState {
  const ParentMapState({
    this.loading = true,
    this.failed = false,
    this.saving = false,
    this.sharing = false,
    this.latest,
    this.trail = const [],
    this.zones = const [],
    this.phone = const PhoneLocationStatus(),
    required this.day,
  });

  final bool loading;
  final bool failed;

  /// A switch or zone change is on its way to the server.
  final bool saving;

  /// The parent's per-child switch. Off: the phone shares nothing.
  final bool sharing;
  final ChildLocation? latest;

  /// The selected day's points, oldest first.
  final List<ChildLocation> trail;
  final List<SafeZone> zones;
  final PhoneLocationStatus phone;

  /// Local midnight of the day the trail is for.
  final DateTime day;

  bool get canAddZone => zones.length < SafeZone.maxZones;

  ParentMapState copyWith({
    bool? loading,
    bool? failed,
    bool? saving,
    bool? sharing,
    ChildLocation? latest,
    List<ChildLocation>? trail,
    List<SafeZone>? zones,
    PhoneLocationStatus? phone,
    DateTime? day,
  }) => ParentMapState(
    loading: loading ?? this.loading,
    failed: failed ?? this.failed,
    saving: saving ?? this.saving,
    sharing: sharing ?? this.sharing,
    latest: latest ?? this.latest,
    trail: trail ?? this.trail,
    zones: zones ?? this.zones,
    phone: phone ?? this.phone,
    day: day ?? this.day,
  );
}

DateTime _midnight(DateTime t) => DateTime(t.year, t.month, t.day);

/// The parent's map for one child: where the phone is, the day's trail and
/// the safe zones (SAF-362). Refreshes once a minute while open.
class ParentMapCubit extends Cubit<ParentMapState> {
  ParentMapCubit(
    this._service,
    this.childId, {
    DateTime Function()? clock,
    Duration refreshEvery = const Duration(minutes: 1),
  }) : _clock = clock ?? DateTime.now,
       _refreshEvery = refreshEvery,
       super(ParentMapState(day: _midnight((clock ?? DateTime.now)())));

  final LocationService _service;
  final String childId;
  final DateTime Function() _clock;
  final Duration _refreshEvery;
  Timer? _timer;

  /// The last save failed because the free plan has no more places. The
  /// parent was already offered Pro (see [FreeLimitAlerts]).
  bool hitFreeLimit = false;

  /// History is kept 30 days on the server.
  static const historyDays = 30;

  DateTime get today => _midnight(_clock());

  Future<void> start() async {
    await load();
    _timer?.cancel();
    _timer = Timer.periodic(_refreshEvery, (_) => load(quiet: true));
  }

  Future<void> load({bool quiet = false}) async {
    if (!quiet) emit(state.copyWith(loading: true, failed: false));
    try {
      final (latest, trail, zones, phone) = await (
        _service.latest(childId),
        _service.trail(childId, state.day),
        _service.zones(childId),
        _service.phone(childId),
      ).wait;
      if (isClosed) return;
      final sharing = latest.$1;
      // While the parent has sharing off, the stored trail stays hidden; it
      // comes back if they turn sharing on again within the 30 days.
      emit(
        ParentMapState(
          loading: false,
          sharing: sharing,
          latest: sharing ? latest.$2 : null,
          trail: sharing ? trail : const [],
          zones: zones,
          phone: phone,
          day: state.day,
        ),
      );
    } catch (_) {
      // A quiet refresh keeps what is on screen.
      if (!isClosed && !quiet) {
        emit(state.copyWith(loading: false, failed: true));
      }
    }
  }

  Future<void> selectDay(DateTime day) async {
    final picked = _midnight(day);
    if (picked.isAfter(today) ||
        picked.isBefore(today.subtract(const Duration(days: historyDays)))) {
      return;
    }
    emit(state.copyWith(day: picked, trail: const []));
    try {
      final trail = await _service.trail(childId, picked);
      if (!isClosed && state.day == picked) emit(state.copyWith(trail: trail));
    } catch (_) {}
  }

  /// Returns false when the server did not take it; the switch stays put.
  Future<bool> setSharing(bool enabled) => _save(() async {
    await _service.setSharing(childId, enabled);
    if (!isClosed) {
      // Off: the pin and the trail leave the map at once.
      emit(
        enabled
            ? state.copyWith(sharing: true)
            : ParentMapState(
                loading: false,
                sharing: false,
                zones: state.zones,
                phone: state.phone,
                day: state.day,
              ),
      );
    }
    await load(quiet: true);
  });

  Future<bool> addZone({
    required String name,
    required double lat,
    required double lng,
    required int radiusM,
  }) => _save(() async {
    final zone = await _service.addZone(
      childId,
      name: name,
      lat: lat,
      lng: lng,
      radiusM: radiusM,
    );
    if (!isClosed) emit(state.copyWith(zones: [...state.zones, zone]));
  });

  Future<bool> updateZone(SafeZone zone, {String? name, int? radiusM}) => _save(
    () async {
      final updated = await _service.updateZone(
        childId,
        zone.id,
        name: name,
        radiusM: radiusM,
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            zones: [for (final z in state.zones) z.id == zone.id ? updated : z],
          ),
        );
      }
    },
  );

  Future<bool> deleteZone(SafeZone zone) => _save(() async {
    await _service.deleteZone(childId, zone.id);
    if (!isClosed) {
      emit(
        state.copyWith(
          zones: [
            for (final z in state.zones)
              if (z.id != zone.id) z,
          ],
        ),
      );
    }
  });

  Future<bool> _save(Future<void> Function() change) async {
    if (state.saving) return false;
    hitFreeLimit = false;
    emit(state.copyWith(saving: true));
    try {
      await change();
      return true;
    } catch (error) {
      if (error is DioException) {
        final response = error.response;
        hitFreeLimit =
            FreeLimit.fromResponse(
              response?.statusCode,
              response?.headers.value(FreeLimit.header),
            ) !=
            null;
      }
      return false;
    } finally {
      if (!isClosed) emit(state.copyWith(saving: false));
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
