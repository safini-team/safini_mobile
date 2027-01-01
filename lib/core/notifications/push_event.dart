import 'package:safini/core/notifications/push_deep_links.dart';

/// Every push the API sends, by the `type` in its data.
///
/// Mirrors `KINDS` in safini-api `app/services/notifications.py`, plus the
/// protection alert, which keeps its own payload. A type this build does not
/// know is ignored: the system still shows the notification, and tapping it
/// just opens the app.
enum PushType {
  protectionAlert('protection_alert'),
  taskSubmitted('task_submitted'),
  appLimitReached('app_limit_reached'),
  screenTimeReached('screen_time_reached'),
  weeklyDigest('weekly_digest'),
  dailySummary('daily_summary'),
  childConnected('child_connected'),
  parentJoined('parent_joined'),
  taskApproved('task_approved'),
  taskRejected('task_rejected'),
  tasksAssigned('tasks_assigned'),
  streakReminder('streak_reminder'),
  prizeRequested('prize_requested'),
  wishRequested('wish_requested'),
  prizeAdded('prize_added'),
  prizeGiven('prize_given'),
  prizeDeclined('prize_declined'),
  signoutRequested('signout_requested'),
  appRequests('app_requests'),
  setupReminder('setup_reminder'),
  addChildReminder('add_child_reminder'),
  comeback('comeback'),
  finiTrialEnding('fini_trial_ending'),
  storeTrialEnding('store_trial_ending'),
  promoEnding('promo_ending'),
  finiTimeRequest('fini_time_request'),
  finiAppSorted('fini_app_sorted'),
  finiAppSort('fini_app_sort'),
  finiReport('fini_report'),
  finiTimeGranted('fini_time_granted'),
  finiTimeDeclined('fini_time_declined'),
  appTimeLow('app_time_low'),
  screenTimeLow('screen_time_low'),
  timePurchased('time_purchased'),
  taskCompleted('task_completed'),
  signoutApproved('signout_approved'),
  signoutDenied('signout_denied'),
  dailyTasks('daily_tasks'),
  friendAdded('friend_added'),
  interviewInvite('interview_invite'),
  zoneArrived('zone_arrived'),
  zoneLeft('zone_left');

  const PushType(this.wire);

  final String wire;

  static PushType? parse(Object? value) {
    for (final type in values) {
      if (type.wire == value) return type;
    }
    return null;
  }
}

/// Where tapping a push lands. Parent and child shells each take only their own.
enum PushDestination {
  parentToday,
  parentTasks,
  parentLimits,
  parentFini,
  parentFamily,
  // On Family: the unpaired child's sheet with a fresh code to type or send.
  parentPairChild,
  // On Family: the add-child form.
  parentAddChild,
  // Not a tab: the child's map opens over Today (SAF-362).
  parentMap,
  // Not a tab: the parent shell opens the interview form over Today.
  parentInterview,
  childToday,
  childTasks,
  childStore,
  childFriends;

  bool get isParent => index <= parentInterview.index;
}

class PushTarget {
  const PushTarget(this.destination, {this.childId, this.taskId});

  final PushDestination destination;
  final String? childId;
  final String? taskId;

  @override
  bool operator ==(Object other) =>
      other is PushTarget &&
      other.destination == destination &&
      other.childId == childId &&
      other.taskId == taskId;

  @override
  int get hashCode => Object.hash(destination, childId, taskId);

  @override
  String toString() => 'PushTarget($destination, $childId, $taskId)';
}

/// One push the app understood.
class PushEvent {
  const PushEvent(this.type, {this.childId, this.taskId});

  final PushType type;
  final String? childId;
  final String? taskId;

  /// Null for anything that is not a Safini push, or that names ids this
  /// build cannot trust. A payload never steers the app anywhere else.
  static PushEvent? fromData(Map<String, dynamic> data) {
    final type = PushType.parse(data['type']);
    if (type == null) return null;
    if (type == PushType.protectionAlert) {
      // Protection alerts predate the generic payload; their link is the
      // source of truth and `child_id` only a fallback.
      final link = data['deep_link'];
      final uri = link is String ? Uri.tryParse(link) : null;
      final fromLink = uri == null ? null : PushDeepLinks.parseChildId(uri);
      final childId = fromLink ?? _id(data['child_id']);
      return childId == null ? null : PushEvent(type, childId: childId);
    }
    return PushEvent(
      type,
      childId: _id(data['child_id']),
      taskId: _id(data['task_id']),
    );
  }

  static final RegExp _idShape = RegExp(r'^[A-Za-z0-9-]{1,64}$');

  static String? _id(Object? value) =>
      value is String && _idShape.hasMatch(value) ? value : null;

  PushTarget get target => switch (type) {
    PushType.protectionAlert ||
    PushType.appLimitReached ||
    PushType.screenTimeReached ||
    PushType.timePurchased => PushTarget(
      PushDestination.parentLimits,
      childId: childId,
    ),
    PushType.taskSubmitted => PushTarget(
      PushDestination.parentTasks,
      childId: childId,
      taskId: taskId,
    ),
    PushType.taskCompleted => PushTarget(
      PushDestination.parentTasks,
      childId: childId,
    ),
    PushType.weeklyDigest ||
    PushType.dailySummary ||
    PushType.prizeRequested ||
    PushType.wishRequested ||
    PushType.comeback ||
    PushType.appRequests ||
    PushType.signoutRequested => PushTarget(
      PushDestination.parentToday,
      childId: childId,
    ),
    PushType.childConnected || PushType.parentJoined => PushTarget(
      PushDestination.parentFamily,
      childId: childId,
    ),
    // Straight to a fresh code, not just the list it would be found in.
    PushType.setupReminder => PushTarget(
      PushDestination.parentPairChild,
      childId: childId,
    ),
    PushType.addChildReminder => const PushTarget(
      PushDestination.parentAddChild,
    ),
    PushType.finiTrialEnding ||
    PushType.storeTrialEnding ||
    PushType.promoEnding ||
    PushType.finiTimeRequest ||
    PushType.finiAppSorted ||
    PushType.finiAppSort ||
    PushType.finiReport => const PushTarget(PushDestination.parentFini),
    PushType.taskApproved ||
    PushType.streakReminder ||
    PushType.finiTimeGranted ||
    PushType.finiTimeDeclined ||
    PushType.appTimeLow ||
    PushType.screenTimeLow ||
    PushType.signoutApproved ||
    PushType.signoutDenied => const PushTarget(PushDestination.childToday),
    PushType.taskRejected || PushType.tasksAssigned || PushType.dailyTasks =>
      PushTarget(PushDestination.childTasks, taskId: taskId),
    PushType.prizeAdded ||
    PushType.prizeGiven ||
    PushType.prizeDeclined => const PushTarget(PushDestination.childStore),
    PushType.friendAdded => const PushTarget(PushDestination.childFriends),
    PushType.interviewInvite => const PushTarget(
      PushDestination.parentInterview,
    ),
    PushType.zoneArrived || PushType.zoneLeft => PushTarget(
      PushDestination.parentMap,
      childId: childId,
    ),
  };
}
