import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';

/// Public App Store metadata, separate from Safini's authenticated API client.
/// Bundle identifiers stay authoritative; no Apple tokens, child identifiers,
/// Safini credentials or usage data enter these requests.
class IosAppMetadataCache {
  IosAppMetadataCache({Dio? publicClient, DateTime Function()? now})
    : _client =
          publicClient ??
          Dio(BaseOptions(connectTimeout: const Duration(seconds: 3))),
      _now = now ?? DateTime.now;

  static final shared = IosAppMetadataCache();
  final Dio _client;
  final DateTime Function() _now;
  final _entries = <String, _Entry>{};
  final _bundleBySlug = <String, String>{};
  final _calls = <DateTime>[];
  Future<void>? _loading;

  static bool isPublicArtwork(Uri uri) =>
      uri.scheme == 'https' &&
      uri.host.endsWith('.mzstatic.com') &&
      uri.userInfo.isEmpty &&
      uri.port == 443;

  /// Catalog misses leave the app visible. Cache misses too, so a sideloaded
  /// QA app or a regional listing never holds up app selection or rule saves.
  Future<IosAppInventory> enrich(IosAppInventory inventory) async {
    if (inventory.apps.isEmpty) return inventory;
    for (final app in inventory.apps) {
      final slug = app.appSlug;
      if (slug != null) _bundleBySlug[slug] = app.packageName;
    }
    final missing = inventory.apps
        .map((app) => app.packageName)
        .where((id) => !(_entries[id]?.expires.isAfter(_now()) ?? false))
        .toSet();
    var operation = _loading;
    if (operation == null && missing.isNotEmpty) {
      operation = _lookup(missing).whenComplete(() => _loading = null);
      _loading = operation;
    }
    if (operation != null) {
      try {
        await operation.timeout(const Duration(seconds: 3));
      } on TimeoutException {
        // The bounded background batches can fill the cache for the next read.
      }
    }
    final decorated =
        inventory.apps.map((app) {
          final entry = _entries[app.packageName];
          return InstalledApp(
            packageName: app.packageName,
            appName: app.appName == app.packageName
                ? entry?.name ?? app.appName
                : app.appName,
            iconUrl: app.iconUrl ?? entry?.artwork,
            iconPng: app.iconPng,
            iconSha256: app.iconSha256,
            appSlug: app.appSlug,
            alwaysAllowed: app.alwaysAllowed,
            storeCategory: app.storeCategory,
          );
        }).toList()..sort(
          (a, b) => a.appName.toLowerCase().compareTo(b.appName.toLowerCase()),
        );
    return IosAppInventory(
      availability: inventory.availability,
      updatedAt: inventory.updatedAt,
      observedAt: inventory.observedAt,
      apps: List.unmodifiable(decorated),
    );
  }

  /// Resolve retained iPhone rules without pretending they are still installed.
  String? bundleForRule(String slug) =>
      _bundleBySlug[slug] ??
      (slug.startsWith('ios:') ? slug.substring(4) : _curated[slug]);

  static const _curated = {
    'youtube': 'com.google.ios.youtube',
    'youtube-kids': 'com.google.ios.youtubekids',
    'roblox': 'com.roblox.robloxmobile',
    'instagram': 'com.burbn.instagram',
    'tiktok': 'com.zhiliaoapp.musically',
    'telegram': 'ph.telegra.Telegraph',
    'minecraft': 'com.mojang.minecraftpe',
    'brawl-stars': 'com.supercell.laser',
    // safini-api migration 0073; mirrors CURATED_IOS_SLUGS there.
    'whatsapp': 'net.whatsapp.WhatsApp',
    'messenger': 'com.facebook.Messenger',
    'discord': 'com.hammerandchisel.discord',
    'snapchat': 'com.toyopagroup.picaboo',
    'likee': 'video.like',
    'facebook': 'com.facebook.Facebook',
    'threads': 'com.burbn.barcelona',
    'x': 'com.atebits.Tweetie2',
    'reddit': 'com.reddit.Reddit',
    'pinterest': 'pinterest',
    'capcut': 'com.lemon.lvoverseas',
    'twitch': 'tv.twitch',
    'netflix': 'com.netflix.Netflix',
    'kinopoisk': 'ru.kinopoisk',
    'spotify': 'com.spotify.client',
    'youtube-music': 'com.google.ios.youtubemusic',
    'yandex-music': 'ru.yandex.mobile.music',
    'safari': 'com.apple.mobilesafari',
    'chrome': 'com.google.chrome.ios',
    'standoff-2': 'com.axlebolt.standoff2',
    'pubg-mobile': 'com.tencent.ig',
    'free-fire': 'com.dts.freefireth',
    'call-of-duty-mobile': 'com.activision.callofduty.shooter',
    'mobile-legends': 'com.mobile.legends',
    'clash-royale': 'com.supercell.scroll',
    'clash-of-clans': 'com.supercell.magic',
    'genshin-impact': 'com.miHoYo.GenshinImpact',
    'stumble-guys': 'com.kitkagames.fallbuddies',
    'among-us': 'com.innersloth.amongus',
    'subway-surfers': 'com.kiloo.subwaysurfers',
    'geometry-dash': 'com.robtop.geometryjump',
    'candy-crush': 'com.midasplayer.apps.candycrushsaga',
    'pokemon-go': 'com.nianticlabs.pokemongo',
    'toca-boca-world': 'com.tocaboca.tocalifeworld',
  };

  Future<void> _lookup(Set<String> identifiers) async {
    final batches = <List<String>>[];
    var batch = <String>[];
    var length = 0;
    for (final id in identifiers) {
      if (batch.length >= 40 || length + id.length > 1400) {
        batches.add(batch);
        batch = [];
        length = 0;
      }
      batch.add(id);
      length += id.length + 1;
    }
    if (batch.isNotEmpty) batches.add(batch);
    // Bound total work on a cold list and stay below Apple's approximate
    // 20 requests/minute guidance. Later reads can resolve remaining batches.
    _calls.removeWhere(
      (time) => _now().difference(time) >= const Duration(minutes: 1),
    );
    final allowed = batches.take((20 - _calls.length).clamp(0, 20)).toList();
    for (var offset = 0; offset < allowed.length; offset += 4) {
      await Future.wait(allowed.skip(offset).take(4).map(_fetch));
    }
  }

  Future<void> _fetch(List<String> ids) async {
    _calls.add(_now());
    try {
      final response = await _client
          .get<String>(
            'https://itunes.apple.com/lookup',
            queryParameters: {
              'bundleId': ids.join(','),
              'entity': 'software',
              'country': 'us',
            },
            options: Options(
              responseType: ResponseType.plain,
              sendTimeout: const Duration(seconds: 3),
              receiveTimeout: const Duration(seconds: 3),
              followRedirects: false,
            ),
          )
          .timeout(const Duration(seconds: 4));
      final body = response.data ?? '';
      if (body.length > 2 * 1024 * 1024) return;
      final decoded = jsonDecode(body);
      if (decoded is! Map || decoded['results'] is! List) return;
      final found = <String, _Entry>{};
      for (final row in decoded['results'] as List) {
        if (row is! Map || !ids.contains(row['bundleId'])) continue;
        final name = row['trackName'];
        if (name is! String || name.trim().isEmpty || name.length > 255) {
          continue;
        }
        final url = row['artworkUrl100'];
        final uri = url is String ? Uri.tryParse(url) : null;
        found[row['bundleId'] as String] = _Entry(
          name: name.trim(),
          artwork: uri != null && isPublicArtwork(uri) ? uri.toString() : null,
          expires: _now().add(const Duration(hours: 24)),
        );
      }
      for (final id in ids) {
        _entries[id] =
            found[id] ?? _Entry(expires: _now().add(const Duration(hours: 6)));
      }
    } catch (_) {
      // Network or catalog errors do not erase the actual installed-app list.
    }
  }
}

class _Entry {
  const _Entry({this.name, this.artwork, required this.expires});
  final String? name;
  final String? artwork;
  final DateTime expires;
}
