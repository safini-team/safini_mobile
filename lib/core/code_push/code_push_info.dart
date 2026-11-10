import 'package:flutter/foundation.dart';
import 'package:shorebird_code_push/shorebird_code_push.dart';

/// Which Shorebird patch the running app is on. See docs/shorebird.md.
///
/// The store version (`1.0.9+34`) says which binary is installed; the patch
/// number says which Dart code is actually running on top of it. Null means
/// the base release: no patch installed yet, a `flutter run` / debug build, or
/// a plain `flutter build` that Shorebird never saw.
///
/// Applying patches is left to Shorebird's built-in updater (`auto_update:
/// true` in shorebird.yaml): it checks on launch and the patch runs from the
/// next cold start. [downloadIfNewer] adds the same check on resume.
class CodePushInfo {
  CodePushInfo({Future<int?> Function()? readPatchNumber})
    : _read = readPatchNumber ?? _readFromEngine;

  final Future<int?> Function() _read;
  Future<int?>? _cached;

  /// The running patch can only change on a cold start, so one read per
  /// process is enough. Never throws.
  Future<int?> currentPatchNumber() => _cached ??= _safeRead();

  Future<int?> _safeRead() async {
    try {
      return await _read();
    } catch (error) {
      debugPrint('Shorebird patch read failed: $error');
      return null;
    }
  }

  /// Downloads a newer patch when one is out, for the next cold start.
  ///
  /// The engine already checks on launch; calling this when the app comes
  /// back from the background means a parent who only ever resumes the app
  /// still picks up the patch. Never throws.
  static Future<void> downloadIfNewer() async {
    try {
      final updater = ShorebirdUpdater();
      if (!updater.isAvailable) return;
      if (await updater.checkForUpdate() == UpdateStatus.outdated) {
        await updater.update();
      }
    } catch (error) {
      debugPrint('Shorebird update check failed: $error');
    }
  }

  static Future<int?> _readFromEngine() async {
    final updater = ShorebirdUpdater();
    if (!updater.isAvailable) return null;
    final patch = await updater.readCurrentPatch();
    return patch?.number;
  }
}
