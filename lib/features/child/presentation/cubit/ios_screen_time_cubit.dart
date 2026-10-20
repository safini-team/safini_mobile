import 'ios_usage_sharing_cubit.dart';
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';

class IosScreenTimeState {
  final bool busy;
  final Map<String, dynamic> status;
  final List<Map<String, dynamic>> rules;
  final String? error;

  /// The native `FamilyControlsError` code behind [error], so the UI can show
  /// localized copy instead of Apple's English `errorDescription`.
  final String? errorCode;
  final bool syncFailed;
  final IosAppInventory? inventory;
  final bool inventorySyncFailed;
  const IosScreenTimeState({
    this.busy = false,
    this.status = const {},
    this.rules = const [],
    this.error,
    this.errorCode,
    this.syncFailed = false,
    this.inventory,
    this.inventorySyncFailed = false,
  });
  bool get authorized => status['authorization'] == 'approved';
  bool get monitoring => status['monitoring_active'] == true;
  Set<String> get mapped =>
      (status['mapped_slugs'] as List? ?? []).cast<String>().toSet();
  Set<String> get required =>
      (status['required_slugs'] as List? ??
              rules.map((r) => r['app_slug']).toList())
          .cast<String>()
          .toSet();
  bool get ready =>
      status["policy_loaded"] == true &&
      status["all_mapped"] == true &&
      authorized &&
      (required.isEmpty || monitoring) &&
      required.every(mapped.contains);
}

/// Policy, operational state and separately authorized inventory metadata sync.
/// DeviceActivityReport data and Apple tokens stay native. An optional separate
/// cubit handles explicit public-API usage exports.
class IosScreenTimeCubit extends Cubit<IosScreenTimeState> {
  final ScreenTimeService native;
  final Dio dio;
  String? _childId;

  /// Bound from the session-verified profile by IosScreenTimeGate. Pairing
  /// state is intentionally not used: it is empty after an ordinary sign-in.
  String? get boundChildId => _childId;
  int _generation = 0;
  bool _acting = false;
  Future<void>? _refreshing;
  final IosUsageSharingCubit? usageSharing;
  IosScreenTimeCubit(this.native, this.dio, {this.usageSharing})
    : super(const IosScreenTimeState());

  Future<void> start(String childId) async {
    if (_childId != childId) {
      _generation++;
      _childId = childId;
      _refreshing = null;
      emit(const IosScreenTimeState());
    }
    await refresh();
  }

  void endSession() {
    usageSharing?.endSession();
    _generation++;
    _childId = null;
    _refreshing = null;
    emit(const IosScreenTimeState());
    unawaited(native.endShieldPresentationSession());
    // Signing out must not lift parental restrictions. Revocation is managed
    // by the parent in Apple's Screen Time settings.
  }

  Future<void> refresh() {
    if (_acting || _childId == null || !native.isSupported) {
      return Future.value();
    }
    if (_refreshing != null) return _refreshing!;
    final generation = _generation;
    final future = _sync(generation, _childId!);
    _refreshing = future;
    return future.whenComplete(() {
      if (generation == _generation) _refreshing = null;
    });
  }

  Future<void> _sync(int generation, String childId) async {
    final previous = state;
    emit(
      IosScreenTimeState(
        busy: true,
        status: previous.status,
        rules: previous.rules,
        inventory: previous.inventory,
      ),
    );
    Map<String, dynamic> status = previous.status;
    List<Map<String, dynamic>> rules = previous.rules;
    Object? failure;
    IosAppInventory? inventory = previous.inventory;
    bool inventorySyncFailed = false;
    bool observedNativeStatus = false;
    void readStatus(Map<String, dynamic> value) {
      // A cached policy belongs to a child, not to whichever session happens
      // to be open now. Never report or spend against another child's policy.
      status = value['child_id'] == childId ? value : {};
      observedNativeStatus = status.isNotEmpty;
      if (status['rules'] case final List cached) {
        rules = cached.map((r) => Map<String, dynamic>.from(r as Map)).toList();
      } else if (status.isEmpty) {
        rules = [];
      }
    }

    try {
      readStatus(await native.releaseStatus());
      if (generation != _generation) return;
      final response = await dio.get<Map<String, dynamic>>(
        '/v1/children/$childId/screen-time-policy',
      );
      if (generation != _generation) return;
      final policy = response.data!;
      if (policy['child_id'] != childId) {
        throw StateError('Policy child mismatch');
      }
      final incomingRules = (policy['apps'] as List)
          .map((r) => Map<String, dynamic>.from(r as Map))
          .toList();
      // Optional export work runs independently and cannot hold up enforcement.
      if (policy['family_timezone'] case final String zone) {
        usageSharing?.bind(childId, zone);
      }
      readStatus(await native.configurePolicy(policy));
      if (generation != _generation) return;
      if (status.isEmpty) throw StateError('Native policy child mismatch');
      rules = incomingRules;
      try {
        inventory = await native.installedAppInventory(childId);
        if (generation != _generation) return;
        final uploaded = await dio.put<dynamic>(
          '/v1/children/$childId/ios-installed-apps',
          data: inventory.toRequest(),
        );
        if (generation != _generation) return;
        if (inventory.available) {
          final confirmed = IosAppInventory.fromJson(
            Map<String, dynamic>.from(uploaded.data as Map? ?? {}),
          );
          if (!confirmed.available) {
            throw StateError('Inventory was not confirmed.');
          }
          try {
            await native.bindAppInventory(childId, confirmed);
            if (generation != _generation) return;
            readStatus(await native.configurePolicy(policy));
          } catch (error) {
            failure = error;
            rethrow;
          }
          if (generation != _generation) return;
          inventory = confirmed;
        }
        // A rejected or unavailable data-access read may change readiness.
        readStatus(await native.releaseStatus());
      } catch (_) {
        inventorySyncFailed = true;
        readStatus(await native.releaseStatus());
      }
    } catch (e) {
      failure = e;
      // Installation may have rolled back. Report what is actually installed,
      // even when the policy endpoint or the monitor could not be updated.
      observedNativeStatus = false;
      try {
        readStatus(await native.releaseStatus());
      } catch (_) {
        // Keep the last observation; purchases remain disabled on sync failure.
      }
    }
    if (generation != _generation) return;
    if (observedNativeStatus && status.isNotEmpty) {
      try {
        // Explicit allowlist: never forward mapped slugs, Apple tokens or report data.
        await dio.put(
          '/v1/children/$childId/screen-time-status',
          data: {
            'platform': 'ios',
            for (final key in [
              'authorization',
              'selected_applications',
              'selected_categories',
              'shield_active',
              'monitoring_active',
            ])
              key: status[key],
          },
        );
      } catch (e) {
        failure ??= e;
      }
    }
    if (generation != _generation || isClosed) return;
    emit(
      IosScreenTimeState(
        status: status,
        rules: rules,
        syncFailed: failure != null,
        error: failure is ScreenTimeException ? failure.message : null,
        errorCode: failure is ScreenTimeException ? failure.code : null,
        inventory: inventory,
        inventorySyncFailed: inventorySyncFailed,
      ),
    );
  }

  Future<void> authorize() async {
    await _action(() async {
      await native.requestAuthorization(member: ScreenTimeMember.individual);
    });
  }

  Future<void> select(String slug) => _action(() async {
    await native.selectRule(slug);
  });
  Future<void> _action(Future<void> Function() action) async {
    if (state.busy) return;
    final generation = _generation;
    emit(
      IosScreenTimeState(
        busy: true,
        status: state.status,
        rules: state.rules,
        inventory: state.inventory,
      ),
    );
    try {
      _acting = true;
      await action();
      _acting = false;
      if (generation == _generation) await refresh();
    } catch (e) {
      _acting = false;
      if (generation == _generation) {
        emit(
          IosScreenTimeState(
            status: state.status,
            rules: state.rules,
            error: e is ScreenTimeException ? e.message : null,
            errorCode: e is ScreenTimeException ? e.code : null,
            syncFailed: e is! ScreenTimeException,
            inventory: state.inventory,
          ),
        );
      }
    }
  }

  bool canPurchase(String childId, String slug) =>
      _childId == childId &&
      !state.busy &&
      !state.syncFailed &&
      state.ready &&
      state.monitoring &&
      state.mapped.contains(slug) &&
      state.status["global_blocked"] != true &&
      state.rules.any(
        (r) =>
            r["app_slug"] == slug &&
            r["is_blocked"] != true &&
            r["is_limited"] == true,
      );
}
