import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/child/domain/controllers/child_controller.dart';
import 'package:safini/features/child/friends/friend.dart';
import 'package:safini/features/child/friends/friends_cubit.dart';
import 'package:safini/features/child/presentation/cubit/coins_cubit.dart';
import 'package:safini/features/child/presentation/cubit/profile_cubit.dart';
import 'package:safini/features/common/profile/data/repositories/profile_repository.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';
import 'package:safini/features/common/profile/domain/models/profile_model.dart';

ProfileModel _profile() => ProfileModel(
  userId: 'user',
  email: 'qa@example.test',
  displayName: 'QA',
  childId: 'child',
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

class _Profiles extends Fake implements ProfileController {
  @override
  Future<Either<Failure, ProfileModel>> fetchMe() async => Right(_profile());
}

class _Repository extends Fake implements ProfileRepository {
  final result = Completer<Either<Failure, ProfileModel>>();
  @override
  Future<Either<Failure, ProfileModel>> fetchMe() => result.future;
}

class _Children extends Fake implements ChildController {}

class _Friends extends FriendsApi {
  _Friends() : super(Dio());
  final started = Completer<void>();
  final result = Completer<FriendsPage>();
  @override
  Future<FriendsPage> list(String childId) {
    started.complete();
    return result.future;
  }
}

void main() {
  test(
    'closing the child shell discards a delayed profile before changing shared coins',
    () async {
      final repository = _Repository();
      final coins = CoinsCubit()..set(100);
      final dio = Dio();
      final cubit = ProfileCubit(_Children(), repository, coins, dio);
      final load = cubit.loadProfile();
      await cubit.close();
      repository.result.complete(Right(_profile()));
      await expectLater(load, completes);
      expect(coins.state, 100);
      await coins.close();
      dio.close();
    },
  );
  for (final fails in [false, true]) {
    test(
      'closing the child shell discards a delayed friends ${fails ? 'failure' : 'response'}',
      () async {
        final api = _Friends();
        final cubit = FriendsCubit(api, _Profiles());
        final load = cubit.load();
        await api.started.future;
        await cubit.close();
        if (fails) {
          api.result.completeError(Exception('offline'));
        } else {
          api.result.complete(
            const FriendsPage(publicId: '123456', friends: []),
          );
        }
        await expectLater(load, completes);
      },
    );
  }
}
