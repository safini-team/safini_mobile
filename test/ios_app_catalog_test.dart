import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/di/injection.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/features/models/domain/models/family_model.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';
import 'package:safini/features/parent/data/services/parent_app_blocking_service.dart';
import 'package:safini/features/parent/domain/models/catalog_app_model.dart';
import 'package:safini/features/parent/domain/models/child_app_usage_model.dart';
import 'package:safini/features/parent/domain/models/screen_time_model.dart';
import 'package:safini/features/parent/domain/repositories/i_parent_app_usage_repository.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_cubit.dart';
import 'package:safini/features/parent/presentation/cubit/parent_family_state.dart';
import 'package:safini/features/parent/presentation/cubit/parent_installed_apps_cubit.dart';
import 'package:safini/features/parent/presentation/screens/apps/ios_app_catalog_view.dart';
import 'package:safini/features/parent/presentation/screens/apps/parent_installed_apps_screen.dart';

class _Family extends Fake implements ParentFamilyCubit {
  @override
  ParentFamilyState get state => ParentFamilyState.initial(
    family: FamilyModel.fromJson({
      'id': 'qa-family',
      'children': [
        {'id': 'a', 'nickname': 'QA'},
        {'id': 'b', 'nickname': 'Other'},
      ],
    }),
  );
}

class _Repository extends Fake implements IParentAppUsageRepository {
  int catalogReads = 0;
  bool failCatalog = false;
  final rules = <String, List<ChildAppUsageModel>>{};
  final writes = <(String, ChildAppUsageModel)>[];

  @override
  Future<Either<Failure, List<CatalogAppModel>>> fetchCatalog() async {
    catalogReads++;
    if (failCatalog) return const Left(NetworkFailure('offline'));
    return const Right([
      CatalogAppModel(appSlug: 'roblox', displayName: 'Roblox'),
      CatalogAppModel(
        appSlug: 'youtube',
        displayName: 'YouTube',
        defaultDailyLimitMinutes: 45,
        defaultRedeemCoinCost: 70,
        defaultRedeemRewardMinutes: 15,
      ),
    ]);
  }

  @override
  Future<Either<Failure, ChildAppUsageSnapshot>> fetchAppUsage(
    String id,
  ) async => Right(
    ChildAppUsageSnapshot(
      apps: rules[id] ?? [],
      screenTime: ScreenTimeModel.none,
    ),
  );

  @override
  Future<Either<Failure, Unit>> updateAppRule(
    String id,
    ChildAppUsageModel rule,
  ) async {
    writes.add((id, rule));
    rules[id] = [...?rules[id]?.where((r) => r.appSlug != rule.appSlug), rule];
    return const Right(unit);
  }
}

class _Inventory extends Fake implements ParentAppBlockingService {
  _Inventory(this.ios, [this.report]);
  final bool ios;
  final IosAppInventory? report;
  @override
  Future<Either<Failure, IosAppInventory>> fetchIosInstalledApps(String id) async => Right(report ?? const IosAppInventory());
  @override
  Future<Either<Failure, InstalledAppsSnapshot>> fetchInstalledApps(
    String id,
  ) async => Right(
    InstalledAppsSnapshot(
      apps: ios
          ? []
          : const [
              InstalledApp(
                packageName: 'com.android.chrome',
                appName: 'Chrome',
              ),
            ],
    ),
  );
  @override
  Future<bool> isIosDevice(
    String id, {
    DateTime? installedAppsUpdatedAt,
  }) async => ios;
}

void main() {
  late _Repository repo;
  late ParentAppsCubit cubit;
  setUp(() async {
    await getIt.reset();
    repo = _Repository();
    cubit = ParentAppsCubit(_Family(), repo);
    await cubit.loadAppLimits(childId: 'a');
  });
  tearDown(() async {
    await cubit.close();
    await getIt.reset();
  });

  Future<void> pump(
    WidgetTester tester, {
    String locale = 'en',
    bool? iosInventory,
    bool largeText = false,
    IosAppInventory? report,
  }) async {
    tester.view.physicalSize = largeText
        ? const Size(320, 568)
        : const Size(430, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    if (iosInventory != null) {
      getIt.registerSingleton<IParentAppUsageRepository>(repo);
      getIt.registerFactory<ParentInstalledAppsCubit>(
        () => ParentInstalledAppsCubit(_Inventory(iosInventory, report)),
      );
    }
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
          ).copyWith(textScaler: TextScaler.linear(largeText ? 1.5 : 1)),
          child: child!,
        ),
        home: BlocProvider.value(
          value: cubit,
          child: Scaffold(
            body: iosInventory == null
                ? IosAppCatalogView(
                    childId: 'a',
                    childName: 'QA',
                    repository: repo,
                  )
                : const ParentInstalledAppsScreen(
                    childId: 'a',
                    childName: 'QA',
                  ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openYouTube(WidgetTester tester) async {
    await tester.tap(find.byKey(const ValueKey('ios-app-catalog-youtube')));
    await tester.pumpAndSettle();
  }

  Future<void> save(WidgetTester tester, {bool keepMessage = false}) async {
    final button = find.text(S.current.saveForName('QA'));
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    if (!keepMessage) {
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    }
  }

  testWidgets('apps learned on the kid iPhone come first, then the catalog', (tester) async {
    final inventory = IosAppInventory.fromJson({
      'availability': 'learned',
      'apps': [
        {'bundle_identifier': 'com.axlebolt.standoff2', 'app_name': 'Standoff 2', 'app_slug': 'ios:com.axlebolt.standoff2'},
        {'bundle_identifier': 'com.apple.MobileSMS', 'app_name': 'Messages', 'app_slug': 'ios:com.apple.MobileSMS', 'always_allowed': true},
      ],
    });
    expect(inventory.learned, isTrue);
    expect(inventory.available, isFalse);
    expect(inventory.toRequest()['apps'], hasLength(2));
    await pump(tester, iosInventory: true, report: inventory);
    expect(find.byType(IosAppCatalogView), findsOneWidget);
    expect(find.byKey(const ValueKey('ios-learned-apps-title')), findsOneWidget);
    expect(find.text('Standoff 2'), findsOneWidget);
    expect(find.text('Messages'), findsNothing);
    expect(find.text(S.current.iosMoreAppsTitle), findsOneWidget);
    final learnedRow = tester.getTopLeft(find.byKey(const ValueKey('ios-app-catalog-ios:com.axlebolt.standoff2')));
    final catalogRow = tester.getTopLeft(find.byKey(const ValueKey('ios-app-catalog-roblox')));
    expect(learnedRow.dy, lessThan(catalogRow.dy));
  });

  testWidgets('the full iPhone list is searchable and saves a rule beyond the catalog', (tester) async {
    final inventory = IosAppInventory.fromJson({
      'availability': 'available', 'updated_at': '2026-10-20T12:00:00Z',
      'apps': List.generate(25, (index) => {'bundle_identifier': 'com.example.game$index', 'app_name': 'Game$index', 'app_slug': 'ios:com.example.game$index'}),
    });
    await pump(tester, iosInventory: true, report: inventory);
    expect(find.byType(IosAppCatalogView), findsNothing);
    expect(repo.catalogReads, 0);
    await tester.enterText(find.byKey(const ValueKey('installed-app-search')), 'Game24');
    await tester.pumpAndSettle();
    await tester.tap(find.byWidgetPredicate((widget) => widget is Text && widget.data == 'Game24'));
    await tester.pumpAndSettle();
    expect(find.textContaining(S.current.iosScreenTimeLocalUsageShort), findsOneWidget);
    await save(tester);
    expect(repo.writes.single.$1, 'a');
    expect(repo.writes.single.$2.appSlug, 'ios:com.example.game24');
  });

  testWidgets('an unavailable cached iPhone list is labeled and cannot add a new rule', (tester) async {
    final inventory = IosAppInventory.fromJson({
      'availability': 'permission_required', 'updated_at': '2026-10-20T12:00:00Z',
      'apps': [{'bundle_identifier': 'com.example.game', 'app_name': 'Game', 'app_slug': 'ios:com.example.game'}],
    });
    await pump(tester, iosInventory: true, report: inventory);
    expect(find.byKey(const ValueKey('ios-inventory-cached')), findsOneWidget);
    await tester.tap(find.text('Game'));
    await tester.pumpAndSettle();
    expect(repo.writes, isEmpty);
    expect(find.text(S.current.saveForName('QA')), findsNothing);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('an iPhone with no inventory can reach catalog rules', (
    tester,
  ) async {
    await pump(tester, iosInventory: true);
    expect(find.byType(IosAppCatalogView), findsOneWidget);
    expect(find.text('YouTube'), findsOneWidget);
    // Plain next step for the parent, no EU / iOS-version caveats.
    expect(find.byKey(const ValueKey('ios-app-catalog-intro')), findsOneWidget);
    expect(find.textContaining('EU'), findsNothing);
    expect(repo.writes, isEmpty);
  });

  testWidgets('Android keeps its installed-app picker', (tester) async {
    await pump(tester, iosInventory: false);
    expect(find.text('Chrome'), findsOneWidget);
    expect(find.byType(IosAppCatalogView), findsNothing);
    expect(repo.catalogReads, 0);
  });

  testWidgets('search and save create one rule with server catalog defaults', (
    tester,
  ) async {
    await pump(tester);
    await tester.enterText(
      find.byKey(const ValueKey('ios-app-catalog-search')),
      'yOuTuBe',
    );
    await tester.pumpAndSettle();
    expect(find.text('Roblox'), findsNothing);
    await openYouTube(tester);
    expect(repo.writes, isEmpty);
    expect(
      find.textContaining(S.current.iosScreenTimeLocalUsageShort),
      findsOneWidget,
    );
    await save(tester);
    expect(repo.writes, hasLength(1));
    final (child, rule) = repo.writes.single;
    expect(child, 'a');
    expect(rule.appSlug, 'youtube');
    expect(rule.dailyLimitMinutes, 45);
    expect(rule.redeemCoinCost, 70);
    expect(rule.redeemRewardMinutes, 15);
  });

  testWidgets('opening an existing rule preserves its settings', (
    tester,
  ) async {
    repo.rules['a'] = [
      const ChildAppUsageModel(
        appSlug: 'youtube',
        displayName: 'YouTube',
        isBlocked: true,
        isLimited: true,
        canRedeem: false,
        dailyLimitMinutes: 20,
        usedMinutes: 0,
        remainingMinutesToday: 0,
        redeemCoinCost: 999,
        redeemRewardMinutes: 5,
      ),
    ];
    await cubit.loadAppLimits(childId: 'a');
    await pump(tester);
    await openYouTube(tester);
    await save(tester);
    expect(repo.writes, isEmpty);
  });

  testWidgets('a child switch while editing cannot write another child rule', (
    tester,
  ) async {
    await pump(tester);
    await openYouTube(tester);
    await cubit.selectChild('b');
    await save(tester, keepMessage: true);
    expect(repo.writes, isEmpty);
    expect(find.text(S.current.appRuleChildChanged), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('a failed catalog fetch can be retried', (tester) async {
    repo.failCatalog = true;
    await pump(tester);
    expect(find.text(S.current.genericErrorRetry), findsOneWidget);
    repo.failCatalog = false;
    await tester.tap(find.text(S.current.tryAgain));
    await tester.pumpAndSettle();
    expect(find.text('YouTube'), findsOneWidget);
    expect(repo.catalogReads, 2);
  });

  for (final locale in ['en', 'ru', 'uz', 'ky', 'kk']) {
    testWidgets('catalog fits small screens with large text in $locale', (
      tester,
    ) async {
      await pump(tester, locale: locale, largeText: true);
      expect(find.byType(IosAppCatalogView), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
