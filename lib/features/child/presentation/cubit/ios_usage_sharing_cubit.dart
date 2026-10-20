import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';

class IosUsageSharingState {
  const IosUsageSharingState({
    this.enabled = false,
    this.busy = false,
    this.availability = 'disabled',
    this.updatedAt,
    this.failed = false,
  });
  final bool enabled, busy, failed;
  final String availability;
  final DateTime? updatedAt;
}

/// This optional path cannot stop policy synchronization. Sharing is off by
/// default and only this child's explicit action enables it on the backend.
class IosUsageSharingCubit extends Cubit<IosUsageSharingState> {
  IosUsageSharingCubit(this.native, this.dio)
    : super(const IosUsageSharingState());
  final ScreenTimeService native;
  final Dio dio;
  String? _child, _zone;
  int _generation = 0;
  bool _syncing = false;
  int? _syncGeneration;
  DateTime? _lastAttempt;

  void bind(String child, String zone) {
    if (_child != child || _zone != zone) {
      _generation++;
      _child = child;
      _zone = zone;
      _lastAttempt = null;
      emit(const IosUsageSharingState());
    }
    unawaited(refresh());
  }

  void endSession() {
    _generation++;
    _child = null;
    _zone = null;
    _lastAttempt = null;
    emit(const IosUsageSharingState());
  }

  Future<void> setEnabled(bool enabled) async {
    if (_child == null ||
        (enabled &&
            (state.busy || (_syncing && _syncGeneration == _generation)))) {
      return;
    }
    if (!enabled) _generation++;
    final child = _child!, generation = _generation;
    emit(
      IosUsageSharingState(
        enabled: state.enabled,
        busy: true,
        availability: state.availability,
        updatedAt: state.updatedAt,
      ),
    );
    try {
      await dio.put<dynamic>(
        '/v1/children/$child/ios-usage-sharing',
        data: {'enabled': enabled},
      );
      if (generation != _generation || isClosed) return;
      emit(
        IosUsageSharingState(
          enabled: enabled,
          availability: enabled ? 'not_synced' : 'disabled',
        ),
      );
      _lastAttempt = null;
      await refresh(force: true);
    } catch (_) {
      if (generation == _generation && !isClosed) {
        emit(
          IosUsageSharingState(
            enabled: state.enabled,
            availability: state.availability,
            updatedAt: state.updatedAt,
            failed: true,
          ),
        );
      }
    }
  }

  Future<void> refresh({bool force = false}) async {
    if (!native.isSupported ||
        _child == null ||
        _zone == null ||
        (_syncing && _syncGeneration == _generation)) {
      return;
    }
    if (!force &&
        _lastAttempt != null &&
        DateTime.now().difference(_lastAttempt!) < const Duration(minutes: 2)) {
      return;
    }
    final child = _child!, zone = _zone!, generation = _generation;
    bool current() => !isClosed && generation == _generation;
    _syncing = true;
    _syncGeneration = generation;
    _lastAttempt = DateTime.now();
    try {
      final sharing =
          (await dio.get<Map<String, dynamic>>(
            '/v1/children/$child/ios-usage-sharing',
          )).data ??
          {};
      if (!current()) return;
      if (sharing['child_id'] != child) throw StateError('Child mismatch');
      if (sharing['enabled'] != true) {
        emit(const IosUsageSharingState());
        return;
      }
      final consent = sharing['consent_id'];
      if (consent is! String || consent.isEmpty) {
        throw StateError('Missing consent');
      }
      emit(
        IosUsageSharingState(
          enabled: true,
          busy: true,
          availability: state.availability,
          updatedAt: state.updatedAt,
        ),
      );
      final data = await native.authorizedUsage(child, zone);
      if (!current()) return;
      final availability = data['availability'];
      if (availability == 'permission_required') {
        await dio.put<dynamic>(
          '/v1/children/$child/ios-usage-sharing',
          data: {'enabled': false},
        );
        if (current()) {
          emit(const IosUsageSharingState(availability: 'permission_required'));
        }
        return;
      }
      if (availability != 'available') {
        emit(
          IosUsageSharingState(
            enabled: true,
            availability: availability as String? ?? 'unavailable',
            updatedAt: state.updatedAt,
            failed: true,
          ),
        );
        return;
      }
      if (data['child_id'] != child ||
          data['family_timezone'] != zone ||
          data['usage_date'] is! String ||
          data['source_updated_at'] is! String ||
          data['apps'] is! List) {
        throw StateError('Invalid activity snapshot');
      }
      final apps = <Map<String, dynamic>>[];
      final ids = <String>{};
      for (final raw in data['apps'] as List) {
        if (raw is! Map ||
            raw['bundle_identifier'] is! String ||
            raw['app_name'] is! String ||
            raw['used_seconds'] is! int ||
            raw['used_seconds'] < 0 ||
            raw['used_seconds'] > 90000 ||
            !ids.add(raw['bundle_identifier'])) {
          throw StateError('Invalid app total');
        }
        apps.add({
          for (final key in ['bundle_identifier', 'app_name', 'used_seconds'])
            key: raw[key],
        });
      }
      if (apps.length > 1000) throw StateError('Snapshot too large');
      // An explicit allowlist, separate from status and installed-app requests.
      await dio.put<dynamic>(
        '/v1/children/$child/ios-usage',
        data: {
          'consent_id': consent,
          'usage_date': data['usage_date'],
          'family_timezone': zone,
          'source_updated_at': data['source_updated_at'],
          'apps': apps,
        },
      );
      if (current()) {
        emit(
          IosUsageSharingState(
            enabled: true,
            availability: 'available',
            updatedAt: DateTime.tryParse(data['source_updated_at']),
          ),
        );
      }
    } catch (_) {
      if (current()) {
        emit(
          IosUsageSharingState(
            enabled: state.enabled,
            availability: state.availability,
            updatedAt: state.updatedAt,
            failed: true,
          ),
        );
      }
    } finally {
      if (_syncGeneration == generation) _syncing = false;
    }
  }
}
