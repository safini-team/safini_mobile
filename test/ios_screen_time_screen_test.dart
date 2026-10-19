import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/features/child/data/services/screen_time_service.dart';
import 'package:safini/features/child/presentation/cubit/ios_screen_time_cubit.dart';
import 'package:safini/features/child/presentation/screens/screen_time/ios_screen_time_screen.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:safini/features/common/auth/presentation/cubit/auth_session_state.dart';
import 'package:safini/features/common/profile/domain/controllers/profile_controller.dart';
import 'package:safini/features/common/profile/domain/models/profile_model.dart';
import 'package:safini/core/utils/error/failures.dart';

class _Session extends Cubit<AuthSessionState> implements AuthSessionCubit {
  _Session()
    : super(
        const AuthSessionState(
          status: AuthSessionStatus.authenticated,
          userId: 'current-user',
        ),
      );
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Profiles extends Fake implements ProfileController {
  String userId = 'current-user';
  bool offline = false;
  @override
  Future<Either<Failure, ProfileModel>> fetchMe() async {
    if (offline) throw Exception('offline');
    return Right(
      ProfileModel(
        userId: userId,
        email: 'qa@example.test',
        displayName: 'QA',
        childId: 'child',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
    );
  }
}

class _TrackingCubit extends IosScreenTimeCubit {
  _TrackingCubit() : super(const ScreenTimeService(), Dio());
  String? startedChild;
  @override
  Future<void> start(String childId) async {
    startedChild = childId;
  }
}

void main() {
  for (final wrongUser in [false, true]) {
    testWidgets(
      wrongUser
          ? 'offline cached profile cannot bind a different user'
          : 'profile failure offers retry and recovers',
      (tester) async {
        final session = _Session();
        final profiles = _Profiles()..offline = !wrongUser;
        if (wrongUser) profiles.userId = 'previous-user';
        final cubit = _TrackingCubit();
        getIt.registerSingleton<IosScreenTimeCubit>(cubit);
        getIt.registerSingleton<ProfileController>(profiles);
        await tester.pumpWidget(
          BlocProvider<AuthSessionCubit>.value(
            value: session,
            child: MaterialApp(
              localizationsDelegates: const [S.delegate],
              supportedLocales: S.delegate.supportedLocales,
              home: const IosScreenTimeGate(child: SizedBox()),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(cubit.startedChild, isNull);
        expect(find.byType(FilledButton), findsOneWidget);
        if (!wrongUser) {
          profiles.offline = false;
          await tester.tap(find.byType(FilledButton));
          await tester.pumpAndSettle();
          expect(cubit.startedChild, 'child');
        }
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        await getIt.reset();
        await cubit.close();
        await session.close();
      },
    );
  }
  for (final locale in ['en', 'ru', 'uz', 'ky', 'kk']) {
    testWidgets(
      'Screen Time setup fits a small screen with large $locale text',
      (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final cubit = IosScreenTimeCubit(const ScreenTimeService(), Dio());
        getIt.registerSingleton<IosScreenTimeCubit>(cubit);
        addTearDown(() async {
          await getIt.reset();
          await cubit.close();
        });
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(locale),
            supportedLocales: S.delegate.supportedLocales,
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(1.5)),
              child: child!,
            ),
            home: const IosScreenTimeScreen(),
          ),
        );
        await tester.pumpAndSettle();
        final context = tester.element(find.byType(IosScreenTimeScreen));
        expect(find.text(S.of(context).iosScreenTimeFamily), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text(S.of(context).iosScreenTimePrivacy),
          180,
        );
        expect(find.text(S.of(context).iosScreenTimePrivacy), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
