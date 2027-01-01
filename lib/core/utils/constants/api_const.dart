import 'package:safini/core/config/supabase_config.dart';

class ApiConst {
  /// Resolved in one place, see [SupabaseConfig.apiBaseUrl]. Override a debug
  /// build with `--dart-define=API_BASE_URL=http://10.0.2.2:8000` or with
  /// `assets/env/app.env`; both move every call, not just the Dio ones.
  static String get baseUrl => SupabaseConfig.apiBaseUrl;
  static const String me = '/v1/me';

  /// GET - public min/recommended versions for this binary (SAF-203).
  /// Auth is optional; the gate runs before sign-in. Matches
  /// safini-api `GET /v1/system/version-policy`. Do not vendor this path
  /// in `api.json` until production serves it (CI diffs the spec against
  /// production).
  static const String versionPolicy = '/v1/system/version-policy';

  /// Public availability flags. Missing endpoint or a failed read stays off.
  /// Vendor into api.json only once production serves the new route.

  /// PUT/DELETE/GET - this handset's push token, parent or child, so
  /// notifications reach whoever is signed in while the app is closed.
  static const String pushDevices = '/v1/me/push-devices';

  /// GET/PATCH - the Alerts switches on parent Settings.
  static const String notificationPreferences =
      '/v1/me/notification-preferences';

  /// GET - the bell on parent Today: everything this account was sent.
  static const String notifications = '/v1/me/notifications';

  /// GET - the bell's badge.
  static const String notificationsUnread = '/v1/me/notifications/unread-count';

  /// POST - mark `ids` read, or everything with no body.
  static const String notificationsRead = '/v1/me/notifications/read';

  /// GET on every parent launch, POST `/dismiss` when closed: the day-3
  /// interview offer (a month of Pro for a call).
  static const String interviewOffer = '/v1/me/interview-offer';
  static const String interviewOfferDismiss = '/v1/me/interview-offer/dismiss';

  /// POST `{whatsapp}` - the parent's number for the interview call.
  static const String interviewLead = '/v1/me/interview-lead';
  static const String currentFamily = '/v1/families/current';

  /// GET - the family's Safini Pro plan, whoever paid and however (SAF-208).
  static const String familySubscription = '/v1/families/current/subscription';

  static const String promoRedeem = '/v1/billing/promo-codes/redeem';
  static const String proGift = '/v1/billing/pro-gift';
  static const String webLink = '/v1/billing/web-link';
  static const String children = '/v1/families/current/children';

  static String childById(String childId) => '/v1/children/$childId';

  /// Closed app mode (SAF-369): the parent's settings for one child.
  static String childAppMode(String childId) =>
      '/v1/children/$childId/app-mode';
  static String childAppModeFallback(String childId) =>
      '/v1/children/$childId/app-mode/fallback';
  static String childAppModeEssentials(String childId) =>
      '/v1/children/$childId/app-mode/essentials';
  static String childAppModeWeek(String childId) =>
      '/v1/children/$childId/app-mode/week';
  static String childAppModeDecisions(String childId) =>
      '/v1/children/$childId/app-mode/decisions';
  static String childAppModeAnswer(String childId, String requestId) =>
      '/v1/children/$childId/app-mode/requests/$requestId/answer';
  static String childTasks(String childId) => '/v1/children/$childId/tasks';
  static String task(String taskId) => '/v1/tasks/$taskId';
  static String childHome(String childId) => '/v1/children/$childId/home';

  /// The coin balance and the last 50 ledger rows, newest first.
  static String childWallet(String childId) => '/v1/children/$childId/wallet';

  /// GET/POST the child's friends. DELETE one friend at [childFriend].
  /// SAF-202. The list has no rank and no wallet.
  static String childFriends(String childId) => '/v1/children/$childId/friends';
  static String childFriend(String childId, String friendChildId) =>
      '/v1/children/$childId/friends/$friendChildId';
  static String childToday(String childId) => '/v1/children/$childId/today';
  static String submitTask(String taskId) => '/v1/tasks/$taskId/submit';
  static String taskProofUploadUrl(String childId) =>
      '/v1/children/$childId/task-proofs/upload-url';
  static String taskVoiceUploadUrl(String childId) =>
      '/v1/children/$childId/task-voice/upload-url';
  static String taskVoice(String taskId) => '/v1/tasks/$taskId/voice';
  static String reviewTask(String taskId) => '/v1/tasks/$taskId/review';
  static String childDashboard(String childId) =>
      '/v1/children/$childId/dashboard';
  static String childAvatar(String childId) => '/v1/children/$childId/avatar';

  // The parent's map (SAF-362).
  static String childLocation(String childId) =>
      '/v1/children/$childId/location';
  static String childLocations(String childId) =>
      '/v1/children/$childId/locations';
  static String childLocationSharing(String childId) =>
      '/v1/children/$childId/location-sharing';
  static String childSafeZones(String childId) =>
      '/v1/children/$childId/safe-zones';
  static String childSafeZone(String childId, String zoneId) =>
      '/v1/children/$childId/safe-zones/$zoneId';
  static String childEnforcementStatus(String childId) =>
      '/v1/children/$childId/enforcement/status';
  static String childPause(String childId) => '/v1/children/$childId/pause';
  static String childStore(String childId) => '/v1/children/$childId/store';
  static String redeemAppTime(String childId) =>
      '/v1/children/$childId/redemptions/app-time';
  static String redeemAvatarItem(String childId) =>
      '/v1/children/$childId/redemptions/avatar-items';

  // Prizes (SAF-190)
  static String childPrizes(String childId) => '/v1/children/$childId/prizes';
  static String childWishes(String childId) => '/v1/children/$childId/wishes';
  static String prize(String prizeId) => '/v1/prizes/$prizeId';
  static String askForPrize(String prizeId) => '/v1/prizes/$prizeId/requests';
  static const String prizeRequests = '/v1/prize-requests';

  /// Fini, the AI assistant (SAF-266). Parent-only.
  static String finiSettings(String childId) =>
      '/v1/children/$childId/fini/settings';
  static String finiGoals(String childId) => '/v1/children/$childId/fini/goals';
  static String finiGoal(String goalId) => '/v1/fini/goals/$goalId';

  /// The parent skips the rest of a budget goal's plan (SAF-274).
  static String finiGoalJump(String goalId) => '/v1/fini/goals/$goalId/jump';

  /// The parent sorts one new app on one child's phone: another category
  /// ("not a game") and/or its own minutes a day ("allow 15 min a day").
  static String finiApp(String childId, String packageName) =>
      '/v1/children/$childId/fini/apps/${Uri.encodeComponent(packageName)}';

  /// Fini's Sunday reports for one child (SAF-278).
  static String finiReports(String childId) =>
      '/v1/children/$childId/fini/reports';

  /// Budget goals as shared pools, with today's minutes (SAF-274).
  static String finiPools(String childId) => '/v1/children/$childId/fini/pools';

  /// The child's own view of Fini and their ask for more time (SAF-275).
  static String finiKid(String childId) => '/v1/children/$childId/fini/kid';
  static String finiAsk(String childId) => '/v1/children/$childId/fini/ask';
  static String finiProposals(String childId) =>
      '/v1/children/$childId/fini/proposals';
  static String finiActivity(String childId) =>
      '/v1/children/$childId/fini/activity';
  static String finiDecision(String proposalId, String action) =>
      '/v1/fini/proposals/$proposalId/$action';
  static const String finiInbox = '/v1/fini/inbox';

  /// GET the family's 14-day Fini trial; POST `start` begins it (SAF-273).
  static const String finiTrial = '/v1/fini/trial';
  static const String finiTrialStart = '/v1/fini/trial/start';

  /// A child asks a parent before signing out (SAF-191).
  static String childSignoutRequests(String childId) =>
      '/v1/children/$childId/signout-requests';
  static String childSignoutRequest(String childId, String requestId) =>
      '/v1/children/$childId/signout-requests/$requestId';
  static const String familySignoutRequests =
      '/v1/families/current/signout-requests';
  static String approvePrizeRequest(String requestId) =>
      '/v1/prize-requests/$requestId/approve';
  static String declinePrizeRequest(String requestId) =>
      '/v1/prize-requests/$requestId/decline';

  /// GET/POST — per-app usage + remaining minutes for a child.
  static String childAppUsage(String childId) =>
      '/v1/children/$childId/app-usage';

  /// GET — every app the child used today, rule or not, most used first.
  static String childDeviceUsage(String childId) =>
      '/v1/children/$childId/device-usage';

  /// PUT — upsert a controlled-app rule (limit / enabled) for a child.
  static String childAppRule(String childId, String appSlug) =>
      '/v1/children/$childId/app-rules/$appSlug';

  /// PUT (child uploads) / GET (parent or child reads) — the full list of apps
  /// installed on the child's device. Only a child token may write (parent PUT
  /// → 403). See BACKEND_TODO.md #4.
  static String childInstalledApps(String childId) =>
      '/v1/children/$childId/installed-apps';

  /// PUT (child) / GET (parent or child) — iOS Screen Time status: auth state +
  /// token counts + shield flag. The iOS analogue of `installed-apps` (Apple
  /// forbids an app list). Not deployed yet — see BACKEND_TODO.md #5 / SAF-154.
  static String childScreenTimeStatus(String childId) =>
      '/v1/children/$childId/screen-time-status';
}
