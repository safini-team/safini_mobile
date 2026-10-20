import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What brought this install: a creator code typed on the welcome screen, or
/// the Google Play install referrer from a creator's link (SAF-143).
///
/// Held on the phone until a parent signs in, then sent once with
/// `POST /v1/me/acquisition`. Only the code and the campaign tags travel,
/// never anything about the family.
class CreatorAttribution {
  CreatorAttribution({
    required Future<SharedPreferences?> Function() preferences,
    MethodChannel? channel,
    bool? isAndroid,
  }) : _preferences = preferences,
       _channel =
           channel ?? const MethodChannel('com.safini.app/install_referrer'),
       _isAndroid =
           isAndroid ?? defaultTargetPlatform == TargetPlatform.android;

  static const codeKey = 'safini.attribution.code';
  static const sourceKey = 'safini.attribution.source';
  static const utmKey = 'safini.attribution.utm';
  static const referrerReadKey = 'safini.attribution.referrerRead';
  static const sentKey = 'safini.attribution.sent';

  final Future<SharedPreferences?> Function() _preferences;
  final MethodChannel _channel;
  final bool _isAndroid;

  /// Spaces, dashes and case do not matter; anything else is not a code.
  static String? normalize(String? raw) {
    if (raw == null) return null;
    final code = raw.replaceAll(RegExp(r'[\s-]'), '').toUpperCase();
    return RegExp(r'^[A-Z0-9]{3,32}$').hasMatch(code) ? code : null;
  }

  /// `utm_source=creator&utm_campaign=AIGUL` from a Play referrer. The
  /// campaign is the creator code; other keys are dropped.
  static Map<String, String> parseReferrer(String? referrer) {
    if (referrer == null || referrer.isEmpty) return const {};
    Map<String, String> params;
    try {
      params = Uri.splitQueryString(referrer);
    } catch (_) {
      return const {};
    }
    final token = RegExp(r'^[A-Za-z0-9._-]{1,64}$');
    return {
      for (final key in const ['utm_source', 'utm_medium', 'utm_campaign'])
        if (params[key] != null && token.hasMatch(params[key]!))
          key: params[key]!,
    };
  }

  Future<String?> code() async => (await _preferences())?.getString(codeKey);

  /// Reads Play's install referrer once per install. Never throws.
  Future<void> readInstallReferrer() async {
    if (!_isAndroid) return;
    final prefs = await _preferences();
    if (prefs == null || (prefs.getBool(referrerReadKey) ?? false)) return;
    try {
      final raw = await _channel.invokeMethod<String>('read');
      await prefs.setBool(referrerReadKey, true);
      final utm = parseReferrer(raw);
      if (utm.isEmpty) return;
      await prefs.setString(utmKey, Uri(queryParameters: utm).query);
      final fromLink = normalize(utm['utm_campaign']);
      if (fromLink != null && prefs.getString(codeKey) == null) {
        await prefs.setString(codeKey, fromLink);
        await prefs.setString(sourceKey, 'play_referrer');
      }
    } catch (error) {
      // The service can be missing (sideloads, emulators) or busy; try again
      // next launch.
      debugPrint('install referrer unavailable: ${error.runtimeType}');
    }
  }

  /// A code the parent typed wins over the referrer's.
  Future<void> saveTyped(String code) async {
    final prefs = await _preferences();
    await prefs?.setString(codeKey, code);
    await prefs?.setString(sourceKey, 'code');
    await prefs?.remove(sentKey);
  }

  /// After a parent signs in. Sends once; a failure retries next sign-in.
  Future<void> sendAfterSignIn(Dio dio, {String? installId}) async {
    final prefs = await _preferences();
    if (prefs == null || (prefs.getBool(sentKey) ?? false)) return;
    final code = prefs.getString(codeKey);
    final utm = Uri.splitQueryString(prefs.getString(utmKey) ?? '');
    if (code == null && utm.isEmpty) return;
    try {
      await dio.post<void>(
        '/v1/me/acquisition',
        data: {
          'source': prefs.getString(sourceKey) ?? 'play_referrer',
          'creator_code': ?code,
          ...utm,
          'install_id': ?installId,
        },
      );
      await prefs.setBool(sentKey, true);
    } on DioException catch (error) {
      // 404: the code was switched off since it was checked. Nothing to retry.
      if (error.response?.statusCode == 404) await prefs.setBool(sentKey, true);
    } catch (_) {}
  }
}
