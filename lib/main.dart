import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show PlatformDispatcher;
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/analytics/meta_app_events.dart';
import 'package:safini/core/app/app.dart';
import 'package:safini/core/config/supabase_bootstrap.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/home_widgets/home_widget_sync.dart';
import 'package:safini/core/home_widgets/parent_widget_refresh.dart';
import 'package:safini/core/network/auth_token_provider.dart';
import 'package:safini/core/network/app_client_headers.dart';
import 'package:safini/core/utils/constants/api_const.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: 'assets/env/app.env', isOptional: true);

  // Reads google-services.json / GoogleService-Info.plist, so there is no
  // generated options file to keep in sync. A build without them still runs,
  // just without protection alerts.
  var firebaseReady = false;
  try {
    await Firebase.initializeApp();
    firebaseReady = true;
  } catch (error) {
    debugPrint('Firebase unavailable, push alerts are off: $error');
  }

  // A push that arrives while Safini is closed still updates the parent's
  // home-screen widget (Android). Display is untouched: FCM still draws it.
  if (firebaseReady) {
    FirebaseMessaging.onBackgroundMessage(onBackgroundPush);
  }

  await configureDependencies(firebaseReady: firebaseReady);

  await initializeSupabaseIfConfigured();

  // The parent widget's background refresh asks this isolate to fetch, so
  // only one Supabase client ever rotates the session.
  ParentWidgetRefresh.listenInApp();

  startFunnel();
  MetaAppEvents.shared = MetaAppEvents()..attach();

  // RevenueCat starts before anyone signs in, so an experiment can choose
  // this phone's onboarding (SAF-297). It reuses the last signed-in parent.
  unawaited(getIt<ProCubit>().boot());

  runApp(const MyApp());
}

/// SAF-143: onboarding steps, sent to our own API only, with the session's
/// token once signed in so the funnel counts people, not installs.
void startFunnel() {
  Future<SharedPreferences?> preferences() async =>
      getIt.isRegistered<SharedPreferences>()
      ? getIt<SharedPreferences>()
      : null;
  final funnel = FunnelAnalytics.forApi(
    baseUrl: ApiConst.baseUrl,
    platform: detectAppPlatform(),
    preferences: preferences,
    accessToken: () async => getIt.isRegistered<AuthTokenProvider>()
        ? getIt<AuthTokenProvider>().getAccessToken()
        : null,
  )..lang = PlatformDispatcher.instance.locale.languageCode;
  FunnelAnalytics.shared = funnel;
  unawaited(() async {
    try {
      funnel.appVersion = (await PackageInfo.fromPlatform()).version;
    } catch (_) {}
    await funnel.installId();
  }());
}


/// Runs in a background isolate for pushes that arrive while the app is not
/// in the foreground. Only touches the home-screen widget.
@pragma('vm:entry-point')
Future<void> onBackgroundPush(RemoteMessage message) async {
  if (message.data['type'] == 'task_submitted') {
    await HomeWidgetSync.bumpParentPending(message.data['child_id']);
  }
}
