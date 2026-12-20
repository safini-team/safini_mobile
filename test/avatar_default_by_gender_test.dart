import 'dart:convert';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/profile_cubit.dart';
import 'package:safini/features/child/presentation/cubit/profile_state.dart';
import 'package:safini/features/child/presentation/widgets/utils/avatar_character_catalog.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';
import 'package:safini/features/common/profile/domain/models/profile_model.dart';

/// Until a saved character loads, the avatar screen shows the penguin the
/// server would have given: Bow for a girl, Blue Cap for anyone else. It used
/// to show Bow for everyone while the rest of the app drew Blue Cap.
class _Adapter implements HttpClientAdapter {
  _Adapter(this.child);

  final Map<String, dynamic> child;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path.endsWith('/home')) return _json({'child': child});
    return _json({
      'balance': 0,
      'app_time_offers': const [],
      'avatar_items': const [],
    });
  }

  ResponseBody _json(Map<String, dynamic> body) => ResponseBody.fromString(
    jsonEncode(body),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

class _FakeProfiles implements ProfileController {
  @override
  Future<Either<Failure, ProfileModel>> fetchMe() async => Right(
    ProfileModel(
      userId: 'user-1',
      email: 'kid@example.test',
      displayName: 'Kid',
      childId: 'child-1',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<AvatarState> _load(Map<String, dynamic> child) async {
  final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
    ..httpClientAdapter = _Adapter(child);
  final coins = CoinsCubit();
  final cubit = AvatarCubit(coins, dio, _FakeProfiles());
  for (var i = 0; i < 200 && cubit.state.level == 0; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
  final state = cubit.state;
  await cubit.close();
  await coins.close();
  return state;
}

/// What the avatar screen shows (see `_Stage` and `_CharacterGrid`).
String _shown(AvatarState s) => s.characterId ?? defaultCharacterFor(s.gender);

void main() {
  test('a girl with no saved character starts as Bow', () async {
    final s = await _load({'level': 1, 'gender': 'girl', 'avatar_state': {}});
    expect(s.gender, 'girl');
    expect(s.characterId, isNull);
    expect(_shown(s), 'char_01');
  });

  test('a boy with no saved character starts as Blue Cap', () async {
    final s = await _load({'level': 1, 'gender': 'boy', 'avatar_state': {}});
    expect(_shown(s), 'char_02');
  });

  test('no gender starts as Blue Cap', () async {
    final s = await _load({'level': 1, 'avatar_state': {}});
    expect(_shown(s), 'char_02');
  });

  test("a saved character always wins over the gender's default", () async {
    final s = await _load({
      'level': 1,
      'gender': 'girl',
      'avatar_state': {'character_id': 'char_07'},
    });
    expect(_shown(s), 'char_07');
  });
}
