import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/app_rating/app_rating_service.dart';
import 'package:safini/features/models/domain/controllers/family_controller.dart';
import 'package:safini/features/models/domain/controllers/task_controller.dart';
import 'package:safini/features/parent/domain/models/parent_tasks_response_model.dart';
import 'package:safini/features/parent/domain/repositories/i_parent_task_repository.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_tasks_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The rating ask hangs off a parent's approval: approving tells the rating
/// service, asking for a redo or a failed request does not.
void main() {
  late ParentFamilyCubit family;
  late _Repo repo;
  late _Rating rating;
  late ParentTasksCubit cubit;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'parent_family_cache': jsonEncode({
        'id': 'family',
        'children': [
          {'id': 'amir', 'nickname': 'Amir', 'coins_balance': 0},
        ],
      }),
    });
    final prefs = await SharedPreferences.getInstance();
    family = ParentFamilyCubit(_NoFamily(), prefs);
    repo = _Repo();
    rating = _Rating();
    cubit = ParentTasksCubit(repo, family, _NoTasks(), rating: rating);
    await cubit.loadTasks(childId: 'amir');
  });

  tearDown(() async {
    await cubit.close();
    await family.close();
  });

  test('an approval tells the rating service', () async {
    await cubit.reviewTask('bed', approve: true);
    expect(repo.decision, 'approved');
    expect(rating.approvals, 1);
  });

  test('asking for a redo does not', () async {
    await cubit.reviewTask('bed', approve: false, note: 'Again please');
    expect(repo.decision, 'rejected');
    expect(rating.approvals, 0);
  });

  test('a failed approval does not', () async {
    repo.fail = true;
    await cubit.reviewTask('bed', approve: true);
    expect(rating.approvals, 0);
  });

  test('the cubit works without a rating service', () async {
    final plain = ParentTasksCubit(repo, family, _NoTasks());
    addTearDown(plain.close);
    await plain.loadTasks(childId: 'amir');
    await plain.reviewTask('bed', approve: true);
    expect(repo.decision, 'approved');
  });
}

class _Rating extends AppRatingService {
  _Rating() : super(null);

  int approvals = 0;

  @override
  Future<void> taskApproved() async => approvals++;
}

class _Repo extends Fake implements IParentTaskRepository {
  String? decision;
  bool fail = false;

  @override
  Future<Either<Failure, ParentTasksResponseModel>> fetchTasks(
    String childId,
  ) async => const Right(
    ParentTasksResponseModel(
      tasks: [
        ParentTaskInstanceModel(
          id: 'bed',
          status: 'pending_approval',
          title: 'Make the bed',
          childId: 'amir',
          rewardCoins: 10,
          proofMode: 'text',
        ),
      ],
    ),
  );

  @override
  Future<Either<Failure, void>> reviewTask(
    String taskId, {
    required String decision,
    String? note,
  }) async {
    if (fail) return const Left(ServerFailure('offline'));
    this.decision = decision;
    return const Right(null);
  }
}

class _NoFamily extends Fake implements FamilyController {}

class _NoTasks extends Fake implements TaskController {}
