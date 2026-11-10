import 'dart:async';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The pre-signup steps the API accepts (SAF-143). Everything after sign-up
/// is read from the app's own tables on the server, so it is never sent.
enum FunnelEvent {
  appFirstOpen('app_first_open'),
  onboardingStep('onboarding_step'),
  signinView('signin_view'),
  roleChosen('role_chosen'),
  paywallView('paywall_view'),
  paywallDismiss('paywall_dismiss');

  const FunnelEvent(this.wire);
  final String wire;
}

/// Funnel steps, sent to our own API and nowhere else.
///
/// Keyed by a random install id made on first open. Once someone is signed
/// in the batch also carries their token, so the server ties the install to
/// the account and counts a parent once across reinstalls and phones.
/// Steps are ids such as `pain` or `play`, never text the parent typed, and a
/// call never throws or waits: losing an event is fine, slowing a screen is
/// not. The server stores nothing until collection is switched on there.
class FunnelAnalytics {
  FunnelAnalytics({
    required Future<SharedPreferences?> Function() preferences,
    required Future<void> Function(Map<String, Object?> body) send,
    required String platform,
    Duration flushDelay = const Duration(seconds: 2),
  }) : _preferences = preferences,
       _send = send,
       _platform = platform,
       _flushDelay = flushDelay;

  static const installIdKey = 'safini.analytics.installId';
  static const maxBatch = 20;

  /// The app's instance; null in tests and previews, which makes every
  /// [trackFunnel] a no-op.
  static FunnelAnalytics? shared;

  /// What the app is: `parent` or `child` once the role is known.
  String? role;

  /// The creator code this install came with, attached to every batch.
  String? creatorCode;
  String? lang;
  String? appVersion;

  final Future<SharedPreferences?> Function() _preferences;
  final Future<void> Function(Map<String, Object?> body) _send;
  final String _platform;
  final Duration _flushDelay;
  final List<Map<String, Object?>> _queue = [];
  Timer? _timer;
  String? _installId;

  /// Makes the install id on first open and reports that open once.
  Future<String> installId() async {
    if (_installId != null) return _installId!;
    final prefs = await _preferences();
    final stored = prefs?.getString(installIdKey);
    if (stored != null && stored.isNotEmpty) return _installId = stored;
    final made = newInstallId();
    await prefs?.setString(installIdKey, made);
    _installId = made;
    track(FunnelEvent.appFirstOpen);
    return made;
  }

  void track(FunnelEvent event, {String? step}) {
    try {
      _queue.add({
        'name': event.wire,
        if (step != null) 'step': stepId(step),
        'occurred_at': DateTime.now().toUtc().toIso8601String(),
      });
      if (_queue.length >= maxBatch) {
        unawaited(flush());
      } else {
        _timer ??= Timer(_flushDelay, () => unawaited(flush()));
      }
    } catch (_) {}
  }

  Future<void> flush() async {
    _timer?.cancel();
    _timer = null;
    if (_queue.isEmpty) return;
    final events = List<Map<String, Object?>>.of(_queue.take(maxBatch));
    _queue.removeRange(0, events.length);
    try {
      await _send({
        'install_id': await installId(),
        'surface': 'app',
        'platform': _platform,
        if (role != null) 'app_role': role,
        if (creatorCode != null) 'creator_code': creatorCode,
        if (lang != null && RegExp(r'^[a-z]{2}$').hasMatch(lang!)) 'lang': lang,
        if (appVersion != null && appVersion!.isNotEmpty)
          'app_version': appVersion,
        'events': events,
      });
    } catch (error) {
      debugPrint('funnel events not sent: ${error.runtimeType}');
    }
    if (_queue.isNotEmpty) unawaited(flush());
  }

  /// `signIn` -> `sign_in`; anything that is not a lowercase id is dropped
  /// to `other`, so a stray string can never carry text to the server.
  static String stepId(String raw) {
    final snake = raw
        .replaceAllMapped(RegExp(r'[A-Z]'), (m) => '_${m[0]!.toLowerCase()}')
        .replaceFirst(RegExp(r'^_'), '');
    return RegExp(r'^[a-z0-9_]{1,32}$').hasMatch(snake) ? snake : 'other';
  }

  static String newInstallId() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
  }

  /// The app's instance: a plain Dio, outside the app's 401 refresh and
  /// retry. [accessToken] is the signed-in session's token or null; a missing
  /// or stale one only makes the batch anonymous.
  static FunnelAnalytics forApi({
    required String baseUrl,
    required String platform,
    required Future<SharedPreferences?> Function() preferences,
    Future<String?> Function()? accessToken,
    Dio? dio,
  }) {
    final client =
        dio ??
        Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 5),
          ),
        );
    return FunnelAnalytics(
      preferences: preferences,
      platform: platform,
      send: (body) async {
        String? token;
        try {
          token = await accessToken?.call();
        } catch (_) {}
        await client.post<void>(
          '/v1/analytics/events',
          data: body,
          options: Options(
            headers: {
              if (token != null && token.isNotEmpty)
                'Authorization': 'Bearer $token',
            },
          ),
        );
      },
    );
  }
}

/// Screens that are steps by themselves, seen from the router so the pages
/// stay untouched.
class FunnelRouteObserver extends NavigatorObserver {
  static const steps = {
    'login': FunnelEvent.signinView,
    'trial': FunnelEvent.paywallView,
  };

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final event = steps[route.settings.name];
    if (event == null) return;
    trackFunnel(event, step: event == FunnelEvent.paywallView ? 'trial' : null);
  }
}

/// Fire-and-forget helpers for screens; no-ops when analytics is not set up
/// (tests, previews).
void trackFunnel(FunnelEvent event, {String? step}) =>
    FunnelAnalytics.shared?.track(event, step: step);
