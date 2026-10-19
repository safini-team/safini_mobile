import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/parent/data/services/parent_app_blocking_service.dart';
import 'package:safini/features/parent/presentation/cubit/parent_installed_apps_state.dart';

/// Loads the apps installed on a child's device for the parent to browse.
///
/// The child device uploads its list (see `ChildAppRulesService`); this only
/// reads it back via `GET /children/{id}/installed-apps`. A 404 (no child, or a
/// stale build) is treated as "nothing synced yet" rather than a hard error —
/// the screen then shows its empty state. A live child that has simply never
/// synced comes back as `200` with `updated_at: null`.
class ParentInstalledAppsCubit extends Cubit<ParentInstalledAppsState> {
  final ParentAppBlockingService _service;

  String? _childId;

  ParentInstalledAppsCubit(this._service)
    : super(const ParentInstalledAppsLoading());

  Future<void> load(String childId) async {
    _childId = childId;
    if (childId.isEmpty) {
      emit(const ParentInstalledAppsLoaded([]));
      return;
    }

    emit(const ParentInstalledAppsLoading());
    final result = await _service.fetchInstalledApps(childId);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (failure is NotFoundFailure) {
          emit(const ParentInstalledAppsLoaded([], endpointMissing: true));
        } else {
          emit(ParentInstalledAppsError(failure.message));
        }
      },
      (snapshot) async {
        final sorted = [...snapshot.apps]
          ..sort(
            (a, b) =>
                a.appName.toLowerCase().compareTo(b.appName.toLowerCase()),
          );
        // An old Android inventory can remain after moving to an iPhone.
        // Compare report times before choosing the parent picker.
        // An iPhone never syncs apps, so "when they open Safini the apps show
        // up" would have the parent waiting forever (SAF-191).
        final ios = await _service.isIosDevice(
          childId,
          installedAppsUpdatedAt: snapshot.updatedAt,
        );
        if (isClosed) return;
        emit(
          ParentInstalledAppsLoaded(
            sorted,
            updatedAt: snapshot.updatedAt,
            iosDevice: ios,
          ),
        );
      },
    );
  }

  Future<void> refresh() => _childId == null ? Future.value() : load(_childId!);
}
