import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:safini/core/invites/invite_failure.dart';
import 'package:safini/core/config/supabase_config.dart';
import 'package:safini/core/network/authenticated_http_client.dart';
import 'package:safini/core/utils/constants/api_const.dart';
import 'package:safini/core/utils/constants/app_constants.dart';
import 'package:safini/core/utils/child_avatar_look.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/models/domain/models/child_invite_code_model.dart';
import 'package:safini/features/models/domain/models/child_model.dart';
import 'package:safini/features/models/domain/models/family_model.dart';
import 'package:safini/features/models/domain/models/parent_invite_code_model.dart';
import 'package:safini/features/models/domain/models/unlink_child_result.dart';
import 'package:safini/features/models/domain/repositories/i_family_repository.dart';
import 'package:safini/features/subscription/free_limit.dart';

@Injectable(as: IFamilyRepository)
class FamilyRepositoryImpl implements IFamilyRepository {
  FamilyRepositoryImpl(this._client);

  final AuthenticatedHttpClient _client;

  @override
  Future<Either<Failure, FamilyModel>> createFamily(
    String name,
    String timezone,
  ) {
    return _postFamily(
      '/v1/families',
      payload: {'name': name, 'timezone': timezone},
      fallbackName: name,
      fallbackTimezone: timezone,
    );
  }

  @override
  Future<Either<Failure, FamilyModel>> joinFamily(String inviteCode) {
    return _postFamily(
      '/v1/families/join',
      payload: {'invite_code': inviteCode},
      fallbackName: 'Family',
      fallbackTimezone: 'UTC',
      statusMessages: {
        401: 'Session expired. Please log in again.',
        409: 'This code is invalid or can no longer be used.',
        422: 'Invite code must be exactly 4 characters.',
        503: 'Service unavailable. Please try again later.',
      },
    );
  }

  @override
  Future<Either<Failure, FamilyModel>> getCurrentFamily() async {
    final result = await _fetchFamily('/v1/families/current');
    final family = result.fold<FamilyModel?>(
      (_) => null,
      (value) => value,
    );
    if (family == null) return result;
    return Right(await _attachChildAvatars(family));
  }

  @override
  Future<Either<Failure, ParentInviteCodeModel>>
  createParentInviteCode() async {
    final response = await _request(
      () => _client.post(
        _uri('/v1/families/current/parent-invite-code'),
        headers: _headers(),
      ),
      statusMessages: {
        401: 'Session expired. Please log in again.',
        409: 'A conflict occurred. Please create a new invite code.',
        503: 'Service unavailable. Please try again later.',
      },
    );

    return response.fold(
      (failure) => Left(failure),
      (body) => Right(ParentInviteCodeModel.fromJson(body)),
    );
  }

  @override
  Future<Either<Failure, ChildInviteCodeModel>> createChildInviteCode(
    String childId,
  ) async {
    final response = await _request(
      () => _client.post(
        _uri('/v1/children/$childId/invite-code'),
        headers: _headers(),
      ),
      statusMessages: {
        401: 'Session expired. Please log in again.',
        422: 'Invalid child profile or request.',
        503: 'Service unavailable. Please try again later.',
      },
    );

    return response.fold(
      (failure) => Left(failure),
      (body) => Right(ChildInviteCodeModel.fromJson(body)),
    );
  }

  @override
  Future<Either<Failure, ChildModel>> createChild({
    required String nickname,
    required int age,
    String? gender,
  }) async {
    final payload = <String, dynamic>{'nickname': nickname, 'age': age};
    payload['gender'] = (gender == null || gender.trim().isEmpty)
        ? null
        : gender.trim();

    final response = await _request(
      () => _client.post(
        _uri(ApiConst.children),
        headers: _headers(),
        body: jsonEncode(payload),
      ),
      statusMessages: {
        401: 'Missing, expired, or invalid token.',
        422: 'Please check the entered child data.',
        503: 'Auth verification or database configuration unavailable.',
      },
    );

    return response.fold(
      (failure) => Left(failure),
      (body) => Right(ChildModel.fromJson(body)),
    );
  }

  @override
  Future<Either<Failure, ChildModel>> updateChild(
    String childId, {
    String? nickname,
    int? age,
    String? gender,
    int? dailyScreenTimeMinutes,
    bool clearDailyScreenTime = false,
  }) async {
    final payload = <String, dynamic>{};
    if (nickname != null) {
      payload['nickname'] = nickname;
    }
    if (age != null) {
      payload['age'] = age;
    }
    if (gender != null) {
      payload['gender'] = gender.trim().isEmpty ? null : gender.trim();
    }
    if (clearDailyScreenTime) {
      payload['daily_screen_time_minutes'] = null;
    } else if (dailyScreenTimeMinutes != null) {
      payload['daily_screen_time_minutes'] = dailyScreenTimeMinutes;
    }

    final response = await _request(
      () => _client.patch(
        _uri('/v1/children/$childId'),
        headers: _headers(),
        body: jsonEncode(payload),
      ),
      statusMessages: {
        401: 'Invalid or expired token.',
        422: 'Please check the entered child data.',
        503: 'Auth verification or database configuration unavailable.',
      },
    );

    return response.fold(
      (failure) => Left(failure),
      (body) => Right(ChildModel.fromJson(body)),
    );
  }

  @override
  Future<Either<Failure, UnlinkChildResult>> removeChild(String childId) async {
    final response = await _request(
      () => _client.delete(
        _uri('/v1/families/current/children/$childId'),
        headers: _headers(),
      ),
      statusMessages: {
        401: 'Invalid or expired token.',
        403: 'You do not have permission to remove this child.',
        404: 'Child not found.',
        503: 'Service unavailable.',
      },
    );

    return response.fold(
      (failure) => Left(failure),
      (body) => Right(UnlinkChildResult.fromJson(body)),
    );
  }

  @override
  Future<Either<Failure, void>> removeParent(String parentUserId) async {
    final response = await _request(
      () => _client.delete(
        _uri('/v1/families/parents/$parentUserId'),
        headers: _headers(),
      ),
      statusMessages: {
        401: 'Invalid or expired token.',
        403: 'You do not have permission to remove this parent.',
        503: 'Service unavailable.',
      },
    );

    return response.fold((failure) => Left(failure), (_) => const Right(null));
  }

  Future<Either<Failure, FamilyModel>> _postFamily(
    String path, {
    required Map<String, dynamic> payload,
    required String fallbackName,
    required String fallbackTimezone,
    Map<int, String>? statusMessages,
  }) async {
    final response = await _request(
      () => _client.post(
        _uri(path),
        headers: _headers(),
        body: jsonEncode(payload),
      ),
      statusMessages: statusMessages,
    );

    return response.fold(
      (failure) => Left(failure),
      (body) => Right(
        _parseFamilyResponse(
          body,
          fallbackName: fallbackName,
          fallbackTimezone: fallbackTimezone,
        ),
      ),
    );
  }

  Future<Either<Failure, FamilyModel>> _fetchFamily(String path) async {
    final response = await _request(
      () => _client.get(_uri(path), headers: _headers()),
      treat404AsEmpty: true,
    );

    return response.fold(
      (failure) => Left(failure),
      (body) => Right(
        _parseFamilyResponse(
          body,
          fallbackName: 'Family',
          fallbackTimezone: 'UTC',
        ),
      ),
    );
  }

  Future<Either<Failure, Map<String, dynamic>>> _request(
    Future<http.Response> Function() request, {
    bool treat404AsEmpty = false,
    Map<int, String>? statusMessages,
  }) async {
    late final http.Response response;
    try {
      response = await request().timeout(AppConstants.apiTimeout);
    } on AuthSessionUnavailableException {
      return const Left(
        UnauthorizedFailure('Session is unavailable. Please try again.'),
      );
    } on SocketException catch (e) {
      return Left(NetworkFailure(e.message));
    } on HttpException catch (e) {
      return Left(NetworkFailure(e.message));
    } on http.ClientException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }

    if (response.statusCode == 401) {
      return const Left(
        UnauthorizedFailure('Session expired. Please log in again.'),
      );
    }

    if (treat404AsEmpty && response.statusCode == 404) {
      return const Left(NotFoundFailure('No family has been created yet.'));
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final defaultMessage = _extractErrorMessage(
        response.body,
        defaultMessage: 'Something went wrong. Please try again.',
      );
      final message = statusMessages?[response.statusCode] ?? defaultMessage;
      final limit = FreeLimit.fromResponse(
        response.statusCode,
        response.headers[FreeLimit.header],
      );
      if (limit != null) return Left(FreeLimitFailure(limit, message));
      final invite = InviteError.fromHeader(
        response.headers[InviteError.header],
      );
      if (invite != null) return Left(InviteFailure(invite, message));
      if (response.statusCode == 400 ||
          response.statusCode == 404 ||
          response.statusCode == 409 ||
          response.statusCode == 422) {
        return Left(ValidationFailure(message));
      }
      return Left(ServerFailure(message));
    }

    final decoded = _decodeBody(response.body);
    if (decoded is Map<String, dynamic>) {
      return Right(decoded);
    }

    return Right(<String, dynamic>{});
  }

  Uri _uri(String path) {
    return Uri.parse('${SupabaseConfig.apiBaseUrl}$path');
  }

  Map<String, String> _headers() {
    return {'Accept': 'application/json', 'Content-Type': 'application/json'};
  }

  dynamic _decodeBody(String body) {
    if (body.trim().isEmpty) {
      return null;
    }
    try {
      return jsonDecode(body);
    } catch (e) {
      debugPrint('Family API JSON parse error: $e');
      return null;
    }
  }

  String _extractErrorMessage(String body, {required String defaultMessage}) {
    final decoded = _decodeBody(body);
    if (decoded is Map<String, dynamic>) {
      final candidates = [
        decoded['message'],
        decoded['error'],
        decoded['detail'],
      ];
      for (final candidate in candidates) {
        if (candidate is String &&
            candidate.trim().isNotEmpty &&
            candidate.trim() != 'Not Found') {
          return candidate.trim();
        }
      }
    }
    return defaultMessage;
  }

  FamilyModel _parseFamilyResponse(
    Map<String, dynamic> json, {
    required String fallbackName,
    required String fallbackTimezone,
  }) {
    final familyJson = _extractFamilyJson(json);
    if (familyJson == null) {
      return FamilyModel(
        id: json['id']?.toString() ?? '',
        ownerUserId: json['ownerUserId']?.toString() ?? '',
        name: json['name']?.toString() ?? fallbackName,
        timezone: json['timezone']?.toString() ?? fallbackTimezone,
        parents: const [],
        children: const [],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    }

    try {
      return FamilyModel.fromJson(familyJson);
    } catch (e) {
      debugPrint('Family parse fallback used: $e');
      return FamilyModel(
        id: familyJson['id']?.toString() ?? '',
        ownerUserId: familyJson['ownerUserId']?.toString() ?? '',
        name: familyJson['name']?.toString() ?? fallbackName,
        timezone: familyJson['timezone']?.toString() ?? fallbackTimezone,
        parents: const [],
        children: const [],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    }
  }

  Map<String, dynamic>? _extractFamilyJson(Map<String, dynamic> json) {
    final candidates = [json['family'], json['data'], json['result'], json];
    for (final candidate in candidates) {
      if (candidate is Map<String, dynamic>) {
        return candidate;
      }
      if (candidate is Map) {
        return candidate.map((key, value) => MapEntry(key.toString(), value));
      }
    }
    return null;
  }

  /// `GET /families/current` may omit `avatar_state`. Dashboard already
  /// returns it, so fill faces in without a new contract.
  Future<FamilyModel> _attachChildAvatars(FamilyModel family) async {
    if (family.children.isEmpty) return family;
    final missing = [
      for (final child in family.children)
        if (child.id.isNotEmpty &&
            !ChildAvatarLook.hasPersistedFace(child.avatarState))
          child,
    ];
    if (missing.isEmpty) return family;

    final fetched = await Future.wait(
      missing.map((child) async {
        final state = await _fetchAvatarState(child.id);
        return MapEntry(child.id, state);
      }),
    );
    final byId = <String, Map<String, dynamic>>{
      for (final entry in fetched)
        if (entry.value != null) entry.key: entry.value!,
    };
    if (byId.isEmpty) return family;

    return family.copyWith(
      children: [
        for (final child in family.children)
          byId.containsKey(child.id)
              ? child.copyWith(avatarState: byId[child.id])
              : child,
      ],
    );
  }

  Future<Map<String, dynamic>?> _fetchAvatarState(String childId) async {
    try {
      final response = await _client
          .get(_uri('/v1/children/$childId/dashboard'), headers: _headers())
          .timeout(AppConstants.apiTimeout);
      if (response.statusCode < 200 || response.statusCode >= 300) return null;
      final decoded = _decodeBody(response.body);
      if (decoded is! Map) return null;
      final child = decoded['child'];
      if (child is! Map) return null;
      final raw = child['avatar_state'] ?? child['avatarState'];
      if (raw is Map<String, dynamic>) return Map<String, dynamic>.from(raw);
      if (raw is Map) {
        return raw.map((key, value) => MapEntry(key.toString(), value));
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}
