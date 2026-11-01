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

class _SelectionNative extends ScreenTimeService {
  @override
  bool get isSupported => true;
  int selections = 0;
  final status = <String, dynamic>{
    'child_id': 'child',
    'authorization': 'approved',
    'policy_loaded': true,
    'all_mapped': false,
    'mapped_slugs': <String>[],
    'monitoring_active': false,
  };
  @override
  Future<Map<String, dynamic>> releaseStatus() async => status;
  @override
  Future<Map<String, dynamic>> configurePolicy(Map<String, dynamic> _) async =>
      status;
  @override
  Future<Map<String, dynamic>> selectRule(String _) async {
    selections++;
    throw const ScreenTimeException(
      'invalid_selection',
      'Native developer copy',
    );
  }
}

/// Synced once up front; the gate's own start must not refresh again inside
/// the fake test clock.
class _SyncedCubit extends IosScreenTimeCubit {
  _SyncedCubit(super.native, super.dio);
  bool _synced = false;
  @override
  Future<void> start(String childId) async {
    if (_synced) return;
    _synced = true;
    await super.start(childId);
  }
}

class _UnlinkedNative extends _SelectionNative {
  _UnlinkedNative() {
    status['required_slugs'] = <String>['youtube'];
    status['rules'] = [
      {'app_slug': 'youtube', 'display_name': 'YouTube'},
    ];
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
  testWidgets('an unlinked limit is a banner, not a wall in front of the kid', (
    tester,
  ) async {
    final session = _Session();
    final native = _UnlinkedNative();
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (r, h) => h.resolve(
            Response(
              requestOptions: r,
              data: r.method == 'GET'
                  ? {
                      'child_id': 'child',
                      'apps': [
                        {'app_slug': 'youtube', 'display_name': 'YouTube'},
                      ],
                    }
                  : {},
            ),
          ),
        ),
      );
    final cubit = _SyncedCubit(native, dio);
    await tester.runAsync(() => cubit.start('child'));
    getIt.registerSingleton<IosScreenTimeCubit>(cubit);
    getIt.registerSingleton<ProfileController>(_Profiles());
    addTearDown(() async {
      await getIt.reset();
      await cubit.close();
      await session.close();
      dio.close();
    });
    await tester.pumpWidget(
      BlocProvider<AuthSessionCubit>.value(
        value: session,
        child: MaterialApp(
          localizationsDelegates: const [S.delegate],
          supportedLocales: S.delegate.supportedLocales,
          home: const Scaffold(
            body: IosScreenTimeGate(child: Text('kid shell')),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(cubit.state.ready, isFalse);
    expect(cubit.state.pending, {'youtube'});
    expect(find.text('kid shell'), findsOneWidget);
    expect(find.byKey(const ValueKey('ios-pending-links')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ios-pending-links')));
    await tester.pumpAndSettle();
    expect(find.byType(IosScreenTimeScreen), findsOneWidget);
    expect(find.text('YouTube'), findsOneWidget);
  });
  for (final locale in ['en', 'ru', 'uz', 'ky', 'kk']) {
    testWidgets(
      'invalid app selection preserves authorization and explains retry in $locale',
      (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final native = _SelectionNative();
        final dio = Dio();
        dio.interceptors.add(
          InterceptorsWrapper(
            onRequest: (r, h) {
              h.resolve(
                Response(
                  requestOptions: r,
                  data: r.method == 'GET'
                      ? {
                          'child_id': 'child',
                          'apps': [
                            {'app_slug': 'youtube', 'display_name': 'YouTube'},
                          ],
                        }
                      : {},
                ),
              );
            },
          ),
        );
        final cubit = IosScreenTimeCubit(native, dio);
        await tester.runAsync(() => cubit.start('child'));
        getIt.registerSingleton<IosScreenTimeCubit>(cubit);
        addTearDown(() async {
          await getIt.reset();
          await cubit.close();
          dio.close();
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
        await tester.scrollUntilVisible(find.text('YouTube'), 180);
        await tester.ensureVisible(find.text('YouTube'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('YouTube'));
        await tester.pumpAndSettle();
        final context = tester.element(find.byType(IosScreenTimeScreen));
        final s = S.of(context);
        await tester.scrollUntilVisible(
          find.text(s.iosScreenTimeErrorSelection),
          180,
        );
        expect(native.selections, 1);
        expect(cubit.state.authorized, isTrue);
        expect(cubit.state.ready, isFalse);
        expect(find.text(s.iosScreenTimeErrorSelection), findsOneWidget);
        expect(find.text(s.iosScreenTimeErrorGeneric), findsNothing);
        expect(find.text(s.iosScreenTimeAllow), findsNothing);
        expect(find.text('Native developer copy'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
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
