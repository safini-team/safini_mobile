import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The store side of a rating: the OS review sheet and the store listing.
/// A seam so tests can stand in for the platform plugin.
abstract class ReviewPlatform {
  Future<bool> isAvailable();

  /// Asks the OS for its native rating sheet. The OS decides whether it
  /// actually shows (Apple: at most 3 times a year; Google: an unpublished
  /// quota), and never tells the app what the user did.
  Future<void> requestReview();

  /// Opens the app's store page (Play listing / App Store "write a review").
  Future<void> openStoreListing({required String appStoreId});
}

class InAppReviewPlatform implements ReviewPlatform {
  const InAppReviewPlatform();

  @override
  Future<bool> isAvailable() => InAppReview.instance.isAvailable();

  @override
  Future<void> requestReview() => InAppReview.instance.requestReview();

  @override
  Future<void> openStoreListing({required String appStoreId}) =>
      InAppReview.instance.openStoreListing(appStoreId: appStoreId);
}

/// Asks a parent for a store rating once Safini has earned it: after the
/// third task they approve. Only parents approve tasks, so a child never sees
/// the sheet.
///
/// Store policy shapes this: the OS sheet is shown as-is (no "do you like
/// Safini?" gate in front of it, no coins or rewards for rating), and it is
/// asked for once per phone. The settings row opens the store page instead,
/// because the OS sheet must not be tied to a button.
///
/// Every call is a no-op when the prefs plugin is missing.
class AppRatingService {
  AppRatingService(
    this._prefs, {
    ReviewPlatform platform = const InAppReviewPlatform(),
    this.promptDelay = const Duration(milliseconds: 1200),
  }) : _platform = platform;

  final SharedPreferences? _prefs;
  final ReviewPlatform _platform;

  /// Lets the review sheet close and the "approved" toast land first.
  final Duration promptDelay;

  /// App Store id of `com.safini.app` (see `kAppStoreListingUrl`).
  static const String appStoreId = '6761075183';

  static const int approvalsBeforePrompt = 3;

  static const String approvalsKey = 'rating.approvedTasks.v1';
  static const String promptedKey = 'rating.prompted.v1';

  bool get hasPrompted => _prefs?.getBool(promptedKey) ?? false;

  int get approvedTasks => _prefs?.getInt(approvalsKey) ?? 0;

  /// Call after a task is approved. Never throws.
  Future<void> taskApproved() async {
    final prefs = _prefs;
    if (prefs == null || hasPrompted) return;
    try {
      final count = approvedTasks + 1;
      await prefs.setInt(approvalsKey, count);
      if (count < approvalsBeforePrompt) return;

      // Unavailable means the OS can't ask at all right now (no Play Store,
      // no activity): keep the one ask for a later approval. Note that a
      // sideloaded or `flutter run` build on a phone with Play still reports
      // available, and Play then shows nothing, so a test device spends its
      // ask silently. Test the sheet from a Play testing track.
      if (!await _platform.isAvailable()) return;
      await prefs.setBool(promptedKey, true);
      await Future<void>.delayed(promptDelay);
      await _platform.requestReview();
    } catch (e) {
      debugPrint('[AppRating] review prompt failed: $e');
    }
  }

  /// The settings row: always opens the store page. Never throws.
  Future<void> openStoreListing() async {
    try {
      await _platform.openStoreListing(appStoreId: appStoreId);
    } catch (e) {
      debugPrint('[AppRating] opening the store listing failed: $e');
    }
  }
}
