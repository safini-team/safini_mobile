import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:safini/core/analytics/crash_reporting.dart';
import 'package:safini/core/analytics/creator_attribution.dart';
import 'package:safini/core/analytics/funnel_analytics.dart';
import 'package:safini/core/config/supabase_config.dart';
import 'package:safini/core/network/app_client_headers.dart';
import 'package:safini/core/utils/constants/api_const.dart';
import 'package:safini/core/app/app.dart';
import 'package:safini/core/config/supabase_bootstrap.dart';
import 'package:safini/core/di/injection.dart';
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

  await configureDependencies(firebaseReady: firebaseReady);

  await initializeSupabaseIfConfigured();

  startFunnel();

  // RevenueCat starts before anyone signs in, so an experiment can choose
  // this phone's onboarding (SAF-297). It reuses the last signed-in parent.
  unawaited(getIt<ProCubit>().boot());

  await runWithCrashReporting(
    dsn: SupabaseConfig.sentryDsn,
    environment: kReleaseMode ? 'production' : 'debug',
    release: null,
    appRunner: () => runApp(const MyApp()),
  );
}

/// SAF-143: anonymous pre-signup steps and the creator code, first-party only.
void startFunnel() {
  Future<SharedPreferences?> preferences() async =>
      getIt.isRegistered<SharedPreferences>() ? getIt<SharedPreferences>() : null;
  final funnel = FunnelAnalytics.forApi(
    baseUrl: ApiConst.baseUrl,
    platform: detectAppPlatform(),
    preferences: preferences,
  )..lang = PlatformDispatcher.instance.locale.languageCode;
  FunnelAnalytics.shared = funnel;
  final attribution = CreatorAttribution(preferences: preferences);
  if (!getIt.isRegistered<CreatorAttribution>()) {
    getIt.registerSingleton<CreatorAttribution>(attribution);
  }
  unawaited(() async {
    try {
      funnel.appVersion = (await PackageInfo.fromPlatform()).version;
    } catch (_) {}
    await attribution.readInstallReferrer();
    funnel.creatorCode = await attribution.code();
    await funnel.installId();
  }());
}
