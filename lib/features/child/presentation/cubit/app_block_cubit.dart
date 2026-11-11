import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/config/supabase_config.dart';
import 'package:safini/features/child/data/services/app_block_service.dart';
import 'package:safini/features/child/data/services/child_app_rules_service.dart';
import 'package:safini/features/child/presentation/cubit/app_block_state.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';

class ChildAppBlockCubit extends Cubit<AppBlockState> {
  final AppBlockService _blockService;
  final ChildAppRulesService _rulesService;
  final ProfileController _profileController;
  bool _busy = false;
  // A refresh asked for while one runs (Done tapped right after coming back
  // from Settings) runs once more afterwards instead of being dropped.
  bool _again = false;
  ChildAppBlockCubit(
    this._blockService,
    this._rulesService,
    this._profileController,
  ) : super(const AppBlockState.initial());
  Future<void> start() => refreshPermissions();
  Future<void> onResumed() => refreshPermissions();
  Future<void> requestUsageAccess() => _blockService.requestUsageAccess();
  Future<void> requestOverlayPermission() =>
      _blockService.requestOverlayPermission();
  Future<void> requestBatterySettings() =>
      _blockService.requestBatterySettings();
  Future<void> requestDeviceAdmin() => _blockService.requestDeviceAdmin();
  Future<void> requestBatteryExemption() async {
    await _blockService.requestBatteryExemption();
    if (!isClosed) emit(state.copyWith(batteryAsked: true));
  }

  Future<void> skipBatteryStep() async {
    await _blockService.skipBatteryStep();
    await refreshPermissions();
  }

  Future<void> openAutostart() => _blockService.openAutostart();

  Future<void> requestLocationPermission() =>
      _blockService.requestLocationPermission();
  Future<void> requestBackgroundLocation() =>
      _blockService.requestBackgroundLocation();
  Future<void> openLocationSettings() => _blockService.openLocationSettings();

  Future<void> confirmAutostart() async {
    await _blockService.confirmAutostart();
    await refreshPermissions();
  }

  Future<void> syncNow() => _blockService.syncNow();

  Future<void> refreshPermissions() async {
    if (isClosed) return;
    if (_busy) {
      _again = true;
      return;
    }
    if (!_blockService.isSupported) {
      emit(state.copyWith(status: AppBlockStatus.unsupported));
      return;
    }
    _busy = true;
    emit(state.copyWith(isChecking: true));
    try {
      final (usage, overlay, admin, asksBattery, battery, autostart) = await (
        _blockService.hasUsageAccess(),
        _blockService.hasOverlayPermission(),
        _blockService.hasDeviceAdmin(),
        _blockService.batteryStepNeeded(),
        _blockService.hasBatteryExemption(),
        _blockService.needsAutostart(),
      ).wait;
      if (isClosed) return;
      emit(
        state.copyWith(
          hasUsageAccess: usage,
          hasOverlayPermission: overlay,
          hasDeviceAdmin: admin,
          asksBattery: asksBattery,
          hasBatteryExemption: battery,
          needsAutostart: autostart,
        ),
      );
      // All three are part of a complete setup: the two permissions enforcement
      // needs, plus the device-admin guard that keeps a child from quietly
      // uninstalling Safini. We pair and start the service only once they are all
      // on, so the very first heartbeat reports the guard true and later
      // revocation is a real alert, not a setup-time false alarm.
      if (!usage || !overlay || !admin) {
        emit(
          state.copyWith(
            status: AppBlockStatus.needsPermissions,
            isChecking: false,
          ),
        );
        return;
      }
      final profile = await _profileController.fetchMe();
      final id = profile.fold(
        (f) => throw StateError(f.message),
        (p) => p.childId,
      );
      if (id == null || id.isEmpty) throw StateError('Child account required.');
      if (!await _blockService.isConfigured(id)) {
        final pairing = await _rulesService.pairDevice(id);
        await _blockService.configure({
          'baseUrl': SupabaseConfig.apiBaseUrl,
          'childId': id,
          'token': pairing['device_token'],
          'expiresAt': pairing['expires_at'],
        });
      }
      await _blockService.startService();
      // Whether a parent turned location on comes with the sync startService
      // just waited for, so location is read after it (SAF-362).
      final (sharing, location, background, locationOn) = await (
        _blockService.locationSharing(),
        _blockService.hasLocationPermission(),
        _blockService.hasBackgroundLocation(),
        _blockService.isLocationEnabled(),
      ).wait;
      if (isClosed) return;
      emit(
        state.copyWith(
          locationSharing: sharing,
          hasLocationPermission: location,
          hasBackgroundLocation: background,
          locationEnabled: locationOn,
        ),
      );
      // The service runs either way, but until the phone stops killing it the
      // limits only hold while Safini is open, so setup asks for the rest.
      // Location is asked the same way once a parent has turned it on.
      if (!isClosed) {
        emit(
          state.copyWith(
            status: state.keepsRunning && state.locationReady
                ? AppBlockStatus.active
                : AppBlockStatus.needsPermissions,
            isChecking: false,
          ),
        );
      }
      // Native owns the background path. A failed native PUT (older API that
      // still wants a bearer on this route) falls back while the UI is open.
      if (!await _blockService.syncInstalledApps()) {
        final apps = await _blockService.installedApps();
        if (apps.isNotEmpty) {
          await _rulesService.reportInstalledApps(id, apps);
        }
      }
    } catch (e) {
      // A network failure retains the native service's cached budgets.
      final cached = await _blockService.hasSnapshot();
      if (cached) {
        // Start the cached native policy even when the profile API is offline.
        // A sync error does not stop the foreground service.
        try {
          await _blockService.startService();
        } catch (_) {}
      }
      final running = cached && await _blockService.isRunning();
      if (!isClosed) {
        emit(
          state.copyWith(
            status: running ? AppBlockStatus.active : AppBlockStatus.error,
            isChecking: false,
            errorMessage: e.toString(),
          ),
        );
      }
    } finally {
      _busy = false;
      if (_again && !isClosed) {
        _again = false;
        await refreshPermissions();
      }
    }
  }
}
