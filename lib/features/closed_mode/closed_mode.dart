import 'package:dio/dio.dart';
import 'package:safini/core/utils/constants/api_const.dart';

/// Closed app mode (SAF-369): everything on the child's Android phone that a
/// parent has not allowed stays closed; the child asks, a parent answers.
/// The server owns the rules (safini-api `app/services/app_mode.py`); the
/// phone enforces them (`ClosedMode.kt`).
enum ClosedModeDecisionKind { allow, limit, block }

ClosedModeDecisionKind? _decisionKind(Object? raw) => switch (raw) {
  'allow' => ClosedModeDecisionKind.allow,
  'limit' => ClosedModeDecisionKind.limit,
  'block' => ClosedModeDecisionKind.block,
  _ => null,
};

/// A parent's standing answer for one app.
class ClosedModeDecision {
  const ClosedModeDecision({
    required this.packageName,
    required this.kind,
    this.dailyMinutes,
  });

  final String packageName;
  final ClosedModeDecisionKind kind;
  final int? dailyMinutes;

  static ClosedModeDecision? fromJson(Map<String, dynamic> json) {
    final kind = _decisionKind(json['decision']);
    final package = json['package_name'];
    if (kind == null || package is! String || package.isEmpty) return null;
    return ClosedModeDecision(
      packageName: package,
      kind: kind,
      dailyMinutes: (json['daily_minutes'] as num?)?.toInt(),
    );
  }
}

/// A child's ask, waiting for an answer.
class ClosedModeRequest {
  const ClosedModeRequest({
    required this.id,
    required this.packageName,
    required this.appName,
    required this.createdAt,
    this.iconUrl,
  });

  final String id;
  final String packageName;
  final String appName;
  final DateTime? createdAt;

  /// The icon the child's phone uploaded, or null.
  final String? iconUrl;

  static ClosedModeRequest? fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final package = json['package_name'];
    if (id is! String || package is! String) return null;
    final name = json['app_name'];
    return ClosedModeRequest(
      id: id,
      packageName: package,
      appName: name is String && name.trim().isNotEmpty ? name : package,
      createdAt: DateTime.tryParse('${json['created_at']}'),
      iconUrl: _iconUrl(json['icon_url']),
    );
  }
}

String? _iconUrl(Object? value) =>
    value is String && value.trim().isNotEmpty ? value : null;

/// Coins may open an asked-for app after the wait, for this price.
class ClosedModeFallback {
  const ClosedModeFallback({
    this.enabled = true,
    this.coinCost = 50,
    this.minutes = 15,
    this.afterMinutes = 10,
  });

  final bool enabled;
  final int coinCost;
  final int minutes;
  final int afterMinutes;

  factory ClosedModeFallback.fromJson(Map<String, dynamic>? json) =>
      ClosedModeFallback(
        enabled: json?['enabled'] != false,
        coinCost: (json?['coin_cost'] as num?)?.toInt() ?? 50,
        minutes: (json?['minutes'] as num?)?.toInt() ?? 15,
        afterMinutes: (json?['after_minutes'] as num?)?.toInt() ?? 10,
      );
}

/// One child's closed app mode, as the parent's settings show it.
class ClosedModeState {
  const ClosedModeState({
    required this.closed,
    required this.since,
    required this.available,
    required this.paired,
    required this.android,
    required this.canEnforce,
    required this.fallback,
    required this.essentials,
    required this.decisions,
    required this.requests,
  });

  /// The mode is on (it may start tomorrow, see [since]).
  final bool closed;
  final DateTime? since;

  /// The rollout flag: the app offers the mode at all.
  final bool available;
  final bool paired;
  final bool android;

  /// The child's phone runs a build that closes apps.
  final bool canEnforce;
  final ClosedModeFallback fallback;
  final List<String> essentials;
  final List<ClosedModeDecision> decisions;
  final List<ClosedModeRequest> requests;

  /// The parent may be offered the mode for this child.
  bool get offerable => available && paired && android && canEnforce;

  ClosedModeState copyWith({
    List<String>? essentials,
    List<ClosedModeRequest>? requests,
  }) => ClosedModeState(
    closed: closed,
    since: since,
    available: available,
    paired: paired,
    android: android,
    canEnforce: canEnforce,
    fallback: fallback,
    essentials: essentials ?? this.essentials,
    decisions: decisions,
    requests: requests ?? this.requests,
  );

  factory ClosedModeState.fromJson(Map<String, dynamic> json) {
    final device = _map(json['device']);
    return ClosedModeState(
      closed: json['mode'] == 'closed',
      since: DateTime.tryParse('${json['since']}'),
      available: json['available'] == true,
      paired: device['paired'] == true,
      android: device['platform'] == null || device['platform'] == 'android',
      canEnforce: device['can_enforce'] == true,
      fallback: ClosedModeFallback.fromJson(_map(json['fallback'])),
      essentials: _list(json['essentials']).whereType<String>().toList(),
      decisions: _list(json['decisions'])
          .whereType<Map>()
          .map((e) => ClosedModeDecision.fromJson(Map<String, dynamic>.from(e)))
          .whereType<ClosedModeDecision>()
          .toList(),
      requests: _list(json['requests'])
          .whereType<Map>()
          .map((e) => ClosedModeRequest.fromJson(Map<String, dynamic>.from(e)))
          .whereType<ClosedModeRequest>()
          .toList(),
    );
  }
}

/// One app on the child's phone with its last seven days, for the review.
class ClosedModeWeekApp {
  const ClosedModeWeekApp({
    required this.packageName,
    required this.appName,
    required this.weekMinutes,
    required this.category,
    required this.essential,
    required this.suggestedEssential,
    required this.decision,
    this.currentLimit,
    this.iconUrl,
  });

  final String packageName;
  final String appName;
  final int weekMinutes;
  final String? category;
  final bool essential;
  final bool suggestedEssential;
  final ClosedModeDecision? decision;

  /// The limit the parent set before the mode (Limits screen or Fini), or null.
  /// Saving a decision for the app replaces it on the server.
  final ClosedModeCurrentLimit? currentLimit;

  /// The icon the child's phone uploaded, or null.
  final String? iconUrl;

  static ClosedModeWeekApp? fromJson(Map<String, dynamic> json) {
    final package = json['package_name'];
    if (package is! String || package.isEmpty) return null;
    final name = json['app_name'];
    final kind = _decisionKind(json['decision']);
    return ClosedModeWeekApp(
      packageName: package,
      appName: name is String && name.trim().isNotEmpty ? name : package,
      weekMinutes: (json['week_minutes'] as num?)?.toInt() ?? 0,
      category: json['category'] as String?,
      essential: json['essential'] == true,
      suggestedEssential: json['suggested_essential'] == true,
      decision: kind == null
          ? null
          : ClosedModeDecision(
              packageName: package,
              kind: kind,
              dailyMinutes: (json['daily_minutes'] as num?)?.toInt(),
            ),
      currentLimit: ClosedModeCurrentLimit.fromJson(json['current_limit']),
      iconUrl: _iconUrl(json['icon_url']),
    );
  }
}

/// A limit set before closed mode: paused, or minutes a day.
class ClosedModeCurrentLimit {
  const ClosedModeCurrentLimit({
    required this.blocked,
    required this.dailyMinutes,
  });

  final bool blocked;
  final int dailyMinutes;

  static ClosedModeCurrentLimit? fromJson(Object? json) {
    if (json is! Map) return null;
    return ClosedModeCurrentLimit(
      blocked: json['blocked'] == true,
      dailyMinutes: (json['daily_minutes'] as num?)?.toInt() ?? 0,
    );
  }

  /// The review's starting choice: no minutes left means closed.
  (ClosedModeDecisionKind, int?) get asDecision => blocked || dailyMinutes <= 0
      ? (ClosedModeDecisionKind.block, null)
      : (ClosedModeDecisionKind.limit, dailyMinutes.clamp(1, 1440));
}

/// A parent's answer to an ask.
/// `no` turns one ask down for today; `block` (from the review) is lasting.
enum ClosedModeAnswer { minutes, today, allow, limit, block, no }

/// The parent's routes. Errors surface as [DioException]; callers read
/// `response.statusCode` (409: the flag is off, the child's phone needs an
/// update, or another parent answered first).
class ClosedModeApi {
  ClosedModeApi(this._dio);

  final Dio _dio;

  Future<ClosedModeState> state(String childId) async {
    final response = await _dio.get(ApiConst.childAppMode(childId));
    return ClosedModeState.fromJson(_map(response.data));
  }

  Future<void> setMode(String childId, {required bool closed}) => _dio.put(
    ApiConst.childAppMode(childId),
    data: {'mode': closed ? 'closed' : 'open'},
  );

  Future<void> setFallback(
    String childId, {
    required bool enabled,
    required int coinCost,
    required int minutes,
  }) => _dio.put(
    ApiConst.childAppModeFallback(childId),
    data: {'enabled': enabled, 'coin_cost': coinCost, 'minutes': minutes},
  );

  Future<void> setEssentials(String childId, List<String> packages) => _dio.put(
    ApiConst.childAppModeEssentials(childId),
    data: {'package_names': packages},
  );

  Future<List<ClosedModeWeekApp>> week(String childId) async {
    final response = await _dio.get(ApiConst.childAppModeWeek(childId));
    return _list(_map(response.data)['apps'])
        .whereType<Map>()
        .map((e) => ClosedModeWeekApp.fromJson(Map<String, dynamic>.from(e)))
        .whereType<ClosedModeWeekApp>()
        .toList();
  }

  Future<void> decide(
    String childId,
    String packageName,
    ClosedModeDecisionKind kind, {
    int? dailyMinutes,
  }) => _dio.put(
    ApiConst.childAppModeDecisions(childId),
    data: {
      'package_name': packageName,
      'decision': kind.name,
      if (kind == ClosedModeDecisionKind.limit) 'daily_minutes': dailyMinutes,
    },
  );

  Future<void> answer(
    String childId,
    String requestId,
    ClosedModeAnswer answer, {
    int? minutes,
  }) => _dio.post(
    ApiConst.childAppModeAnswer(childId, requestId),
    data: {'answer': answer.name, 'minutes': ?minutes},
  );
}

Map<String, dynamic> _map(Object? raw) =>
    raw is Map ? Map<String, dynamic>.from(raw) : const {};

List<Object?> _list(Object? raw) => raw is List ? raw : const [];
