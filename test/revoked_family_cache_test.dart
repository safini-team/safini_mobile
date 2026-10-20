import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/models/domain/controllers/family_controller.dart';
import 'package:safini/features/models/domain/models/family_model.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FamilyApi extends Fake implements FamilyController {
  _FamilyApi(this.failure);
  final Failure failure;

  @override
  Future<Either<Failure, FamilyModel>> getCurrentFamily() async =>
      Left(failure);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<SharedPreferences> cachedFamily() async {
    SharedPreferences.setMockInitialValues({
      'parent_family_cache': jsonEncode({
        'id': 'old-family',
        'owner_user_id': 'owner',
        'children': [
          {'id': 'child', 'nickname': 'Alex'},
        ],
      }),
      'parent_family_stage': 'dashboard',
    });
    return SharedPreferences.getInstance();
  }

  test(
    'revocation clears the cached family and stays cleared on reopen',
    () async {
      final prefs = await cachedFamily();
      final api = _FamilyApi(
        const NotFoundFailure('No family has been created yet.'),
      );
      final cubit = ParentFamilyCubit(api, prefs);
      addTearDown(cubit.close);
      expect(cubit.state.family?.id, 'old-family');

      await cubit.loadCurrentFamily(refresh: true);

      expect(cubit.state.family, isNull);
      expect(cubit.state.stage, ParentFamilyStage.decision);
      expect(cubit.state.canRetry, isFalse);
      expect(prefs.getString('parent_family_cache'), isNull);
      final reopened = ParentFamilyCubit(api, prefs);
      addTearDown(reopened.close);
      expect(reopened.state.family, isNull);
      expect(reopened.state.stage, ParentFamilyStage.decision);
    },
  );

  for (final failure in [
    const NetworkFailure('Offline'),
    const ServerFailure('Please try again'),
  ]) {
    test(
      'transient ${failure.runtimeType} keeps the cached family for retry',
      () async {
        final prefs = await cachedFamily();
        final cubit = ParentFamilyCubit(_FamilyApi(failure), prefs);
        addTearDown(cubit.close);

        await cubit.loadCurrentFamily(refresh: true);

        expect(cubit.state.family?.id, 'old-family');
        expect(cubit.state.canRetry, isTrue);
        expect(prefs.getString('parent_family_cache'), isNotNull);
      },
    );
  }
}
