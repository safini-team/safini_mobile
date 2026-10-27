import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safini/core/theme/app_theme.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/subscription/family_plan.dart';
import 'package:safini/features/subscription/paywall_config.dart';
import 'package:safini/features/intro/trial_flow_page.dart';
import 'package:safini/features/subscription/paywall_screen.dart';
import 'package:safini/features/subscription/paywall_v3.dart';
import 'package:safini/features/subscription/pro_cubit.dart';
import 'package:safini/features/subscription/pro_store.dart';
import 'package:safini/features/subscription/web_offers.dart';

const _parentId = '5e1b8c1a-2c49-4bb3-9f62-6c3b2f1c0d11';

const _monthly = ProOffer(
  productId: ProProducts.monthly,
  period: ProPeriod.month,
  price: r'$6.99',
  rawPrice: 6.99,
  currencyCode: 'USD',
);
const _yearly = ProOffer(
  productId: ProProducts.yearly,
  period: ProPeriod.year,
  price: r'$66.99',
  rawPrice: 66.99,
  currencyCode: 'USD',
);

/// 20% off the first year, from a promo offering.
const _yearlyPromo = ProOffer(
  productId: 'pro.yearly.promo20',
  period: ProPeriod.year,
  price: r'$66.99',
  rawPrice: 66.99,
  currencyCode: 'USD',
  intro: ProIntroPrice(
    price: r'$53.59',
    rawPrice: 53.59,
    length: ProTrial(1, ProTrialUnit.year),
    perPeriod: false,
  ),
);

const _pro = FamilyPlan(
  isPro: true,
  status: 'active',
  source: 'apple',
  productId: ProProducts.yearly,
  willRenew: true,
);

class _FakeApi extends PlanApi {
  _FakeApi() : super(Dio());

  FamilyPlan plan = FamilyPlan.free;
  int checks = 0;

  /// Plan reads left before Apple's notification reaches the server; null
  /// while nothing was bought.
  int? notifiedAfter;

  @override
  Future<FamilyPlan> current() async {
    checks++;
    final left = notifiedAfter;
    if (left != null) {
      if (left <= 0) plan = _pro;
      notifiedAfter = left - 1;
    }
    return plan;
  }

  final promos = <String>[];

  /// Thrown by the next redeem instead of answering.
  Object? promoFails;

  @override
  Future<FamilyPlan> redeemPromo(String code) async {
    promos.add(code);
    final error = promoFails;
    if (error != null) throw error;
    return plan = const FamilyPlan(
      isPro: true,
      status: 'active',
      source: 'promo',
      productId: 'pro.promo',
      isTrial: true,
    );
  }

  final gifts = <int>[];

  /// Thrown by the next gift instead of answering.
  Object? giftFails;

  @override
  Future<FamilyPlan> takeGift(int days) async {
    gifts.add(days);
    final error = giftFails;
    if (error != null) throw error;
    return plan = const FamilyPlan(
      isPro: true,
      status: 'active',
      source: 'promo',
      productId: 'pro.gift',
      isTrial: true,
    );
  }

  final links = <(bool, String)>[];

  @override
  Future<String> webLink({required bool manage, required String lang}) async {
    links.add((manage, lang));
    return 'https://safini.fun/account/?lang=$lang#t=token';
  }
}

class _FakeStore implements ProStore {
  _FakeStore(this.api);

  final _FakeApi api;
  final accounts = <String>[];
  final bought = <String>[];
  final placements = <ProPlacement>[];
  int anonymousStarts = 0;
  List<ProOffer> catalog = const [_monthly, _yearly];
  Map<String, Object?> metadata = const {};
  PurchaseOutcome outcome = PurchaseOutcome.purchased;
  Object? failWith;

  /// How many plan reads it takes the server to see a purchase.
  int notificationLag = 0;
  bool ownsPro = false;

  @override
  Future<void> start() async => anonymousStarts++;

  @override
  Future<void> useAccount(String userId) async => accounts.add(userId);

  @override
  Future<ProOffering> offering(ProPlacement placement) async {
    placements.add(placement);
    if (staleOfferings > 0) {
      staleOfferings--;
    } else if (discounts[_promoCode] case (final offers, final promo)) {
      return ProOffering(
        offers: offers,
        config: PaywallConfig.fromMetadata({...metadata, 'promo': promo}),
        handle: promo,
      );
    }
    return ProOffering(
      offers: catalog,
      config: PaywallConfig.fromMetadata(metadata),
      handle: catalog,
    );
  }

  @override
  Future<PurchaseOutcome> buy(ProOffer offer) async {
    final error = failWith;
    if (error != null) throw error;
    bought.add(offer.productId);
    if (outcome == PurchaseOutcome.purchased) {
      api.notifiedAfter = notificationLag;
    }
    return outcome;
  }

  @override
  Future<bool> restore() async {
    if (ownsPro) api.notifiedAfter = notificationLag;
    return ownsPro;
  }

  int manages = 0;

  @override
  Future<void> manage() async => manages++;

  /// Codes a targeting rule on `promo_code` knows, and the offering each
  /// gets.
  Map<String, (List<ProOffer>, String)> discounts = const {};
  final codes = <String>[];
  String _promoCode = '';

  @override
  Future<void> useCode(String code) async {
    codes.add(code);
    _promoCode = code;
  }

  /// Offerings that still answer without the code, like RevenueCat in
  /// the second after it is filed.
  int staleOfferings = 0;
  int refreshes = 0;

  @override
  Future<void> refreshOfferings() async => refreshes++;

  final attributed = <String>[];

  @override
  Future<void> attributeCode(String code) async => attributed.add(code);

  int offerCodeSheets = 0;

  @override
  Future<void> redeemOfferCode() async => offerCodeSheets++;

  final shown = <ProOffering>[];

  @override
  Future<void> paywallShown(ProOffering offering) async => shown.add(offering);
}

class _BrokenStore extends _FakeStore {
  _BrokenStore() : super(_FakeApi());

  @override
  Future<void> start() async => throw StateError('no network');

  @override
  Future<void> useAccount(String userId) async => throw StateError('no network');
}

class _DelayedApi extends _FakeApi {
  final response = Completer<FamilyPlan>();

  @override
  Future<FamilyPlan> current() => response.future;
}

class _DelayedStore extends _FakeStore {
  _DelayedStore(super.api);
  final responses = <ProPlacement, Completer<ProOffering>>{};

  @override
  Future<ProOffering> offering(ProPlacement placement) =>
      (responses[placement] = Completer<ProOffering>()).future;
}

DioException _status(int code, {String? detail}) => DioException(
  requestOptions: RequestOptions(path: '/v1/billing/promo-codes/redeem'),
  response: Response(
    requestOptions: RequestOptions(path: '/v1/billing/promo-codes/redeem'),
    statusCode: code,
    data: detail == null ? null : {'detail': detail},
  ),
);

Future<(ProCubit, _FakeApi, _FakeStore)> _started({
  List<ProOffer>? catalog,
  String? Function()? signedIn,
}) async {
  final api = _FakeApi();
  final store = _FakeStore(api);
  if (catalog != null) store.catalog = catalog;
  final cubit = ProCubit(
    api: api,
    currentUserId: signedIn ?? () => _parentId,
    store: store,
    confirmWaits: List.filled(4, Duration.zero),
    discountWaits: const [Duration.zero, Duration.zero],
  );
  await cubit.start();
  await cubit.loadOffers();
  return (cubit, api, store);
}

Widget _host(Widget child) => MaterialApp(
  theme: AppTheme.light,
  locale: const Locale('en'),
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: S.delegate.supportedLocales,
  home: child,
);

void main() {
  group('the family plan', () {
    test('reads the server payload', () {
      final plan = FamilyPlan.fromJson({
        'plan': 'pro',
        'status': 'active',
        'source': 'apple',
        'product_id': 'pro.yearly',
        'is_trial': true,
        'expires_at': '2027-10-08T12:00:00Z',
        'will_renew': true,
        'manage_url': 'https://apps.apple.com/account/subscriptions',
      });

      expect(plan.isPro, isTrue);
      expect(plan.isTrial, isTrue);
      expect(plan.expiresAt, DateTime.utc(2027, 10, 8, 12));
      expect(plan.manageUrl, 'https://apps.apple.com/account/subscriptions');
    });

    test('a failed card is not Pro but says how to fix it', () {
      final plan = FamilyPlan.fromJson({
        'plan': 'free',
        'status': 'in_billing_retry',
      });

      expect(plan.isPro, isFalse);
      expect(plan.needsPaymentFix, isTrue);
    });

    test(r'the year at $66.99 saves 20% against $6.99 a month', () async {
      final (cubit, _, _) = await _started();

      expect(cubit.state.yearlySavingPercent, 20);
    });
  });

  group('onboarding paywall (SAF-309)', () {
    testWidgets('a failed first load exposes retry instead of a dead end', (
      tester,
    ) async {
      final cubit = ProCubit(
        api: _FakeApi(),
        currentUserId: () => _parentId,
        store: _BrokenStore(),
      );
      // Signed-in identity fails too, as it would offline.
      await tester.pumpWidget(_host(TrialFlowPage(cubit: cubit)));
      await tester.pumpAndSettle();
      expect(find.text(S.current.tryAgain), findsOneWidget);
      expect(find.text(S.current.proStoreUnavailable), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      await cubit.close();
    });

    test('an empty RevenueCat restore never lets an unpaid parent in', () async {
      final (cubit, api, _) = await _started();
      final before = api.checks;
      await cubit.restoredOnPaywall(hasPro: false);
      expect(cubit.state.notice, ProNotice.nothingToRestore);
      expect(paidFor(cubit.state), isFalse);
      expect(api.checks, before);
    });
    test('lets a parent in once paid, even before the server knows', () async {
      final (cubit, api, store) = await _started();
      store.notificationLag = 99;
      await cubit.buy(ProPeriod.year);

      expect(cubit.state.notice, ProNotice.activating);
      expect(paidFor(cubit.state), isTrue);
    });

    test('keeps a parent whose purchase failed on the paywall', () async {
      final (cubit, _, store) = await _started();
      store.failWith = Exception('declined');
      await cubit.buy(ProPeriod.year);

      expect(cubit.state.notice, ProNotice.failed);
      expect(paidFor(cubit.state), isFalse);
    });
  });

  group('prices', () {
    test('a computed price is written like the store wrote the plan', () {
      expect(priceLike(r'$59.99', 59.99 / 52), r'$1.15');
      expect(priceLike('39 990,00 ₸', 769.04), '769,04 ₸');
      expect(priceLike('5990 ₽', 115.2), '115 ₽');
    });
  });

  group('buying Pro', () {
    test('buys as the signed-in parent and waits for the server', () async {
      final (cubit, _, store) = await _started();

      await cubit.buy(ProPeriod.year);

      expect(store.accounts, everyElement(_parentId));
      expect(store.bought, [ProProducts.yearly]);
      expect(cubit.state.isPro, isTrue);
      expect(cubit.state.busy, isFalse);
      expect(cubit.state.notice, ProNotice.welcome);
    });

    test('keeps checking while Apple\'s notification is on its way', () async {
      final (cubit, api, store) = await _started();
      store.notificationLag = 2;
      final before = api.checks;

      await cubit.buy(ProPeriod.month);

      expect(api.checks - before, 4);
      expect(cubit.state.isPro, isTrue);
      expect(cubit.state.notice, ProNotice.welcome);
    });

    test(
      'says Pro is on its way when the server is slower than that',
      () async {
        final (cubit, _, store) = await _started();
        store.notificationLag = 100;

        await cubit.buy(ProPeriod.year);

        expect(cubit.state.isPro, isFalse);
        expect(cubit.state.busy, isFalse);
        expect(cubit.state.notice, ProNotice.activating);
      },
    );

    test('a cancelled sheet changes nothing', () async {
      final (cubit, api, store) = await _started();
      store.outcome = PurchaseOutcome.canceled;
      final before = api.checks;

      await cubit.buy(ProPeriod.year);

      expect(api.checks, before + 1);
      expect(cubit.state.busy, isFalse);
      expect(cubit.state.notice, ProNotice.none);
    });

    test('Ask to Buy waits for the approval', () async {
      final (cubit, _, store) = await _started();
      store.outcome = PurchaseOutcome.pending;

      await cubit.buy(ProPeriod.year);

      expect(cubit.state.isPro, isFalse);
      expect(cubit.state.notice, ProNotice.pending);
    });

    test('buys as whoever is signed in now, not who was before', () async {
      String? parent = _parentId;
      final (cubit, _, store) = await _started(signedIn: () => parent);

      parent = 'a2d4f1e0-7b1c-4d2a-9c3e-1f2a3b4c5d6e';
      // A new account must fetch its own prices and trial eligibility.
      await cubit.loadOffers();
      await cubit.buy(ProPeriod.year);

      expect(store.accounts.last, parent);
    });

    test(
      'before sign-in plans load anonymously but nothing is bought',
      () async {
        final (cubit, _, store) = await _started(signedIn: () => null);

        await cubit.buy(ProPeriod.year);

        expect(store.anonymousStarts, 1);
        expect(store.accounts, isEmpty);
        expect(cubit.state.offers, hasLength(2));
        expect(store.bought, isEmpty);
        expect(cubit.state.notice, ProNotice.failed);
      },
    );

    test('a store error is reported', () async {
      final (cubit, _, store) = await _started();
      store.failWith = StateError('StoreKit said no');

      await cubit.buy(ProPeriod.year);

      expect(cubit.state.busy, isFalse);
      expect(cubit.state.notice, ProNotice.failed);
    });
  });

  group('account and request isolation', () {
    test('sign-out clears Pro and ignores a late previous plan', () async {
      final api = _DelayedApi();
      String? parent = _parentId;
      final cubit = ProCubit(api: api, currentUserId: () => parent);
      final loading = cubit.refresh();
      parent = null;
      cubit.reset();
      api.response.complete(_pro);
      await loading;
      expect(cubit.state.plan, isNull);
      expect(cubit.state.isPro, isFalse);
      await cubit.close();
    });

    test('a slow placement cannot replace the paywall opened afterwards', () async {
      final api = _FakeApi();
      final store = _DelayedStore(api);
      final cubit = ProCubit(
        api: api, currentUserId: () => _parentId, store: store,
      );
      final first = cubit.loadOffers(placement: ProPlacement.onboarding);
      await Future<void>.delayed(Duration.zero);
      final second = cubit.loadOffers(placement: ProPlacement.settings);
      await Future<void>.delayed(Duration.zero);
      store.responses[ProPlacement.settings]!.complete(
        const ProOffering(offers: [_monthly]),
      );
      await second;
      store.responses[ProPlacement.onboarding]!.complete(
        const ProOffering(offers: [_yearly]),
      );
      await first;
      expect(cubit.state.placement, ProPlacement.settings);
      expect(cubit.state.offers.single, _monthly);
      await cubit.close();
    });

    test('a stalled catalog releases retry and its late result is ignored', () async {
      final api = _FakeApi();
      final store = _DelayedStore(api);
      final cubit = ProCubit(
        api: api, currentUserId: () => _parentId, store: store,
        preparationTimeout: const Duration(milliseconds: 20),
      );
      final first = cubit.loadOffers();
      await Future<void>.delayed(Duration.zero);
      final late = store.responses[ProPlacement.settings]!;
      await first;
      expect(cubit.state.loadingOffers, isFalse);
      expect(cubit.state.offersFailed, isTrue);
      final retry = cubit.loadOffers();
      await Future<void>.delayed(Duration.zero);
      store.responses[ProPlacement.settings]!.complete(
        const ProOffering(offers: [_monthly]),
      );
      await retry;
      late.complete(const ProOffering(offers: [_yearly]));
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.offersFailed, isFalse);
      expect(cubit.state.offers.single, _monthly);
      await cubit.close();
    });

    test('a paid parent cannot buy again while the webhook is delayed', () async {
      final (cubit, api, store) = await _started();
      store.notificationLag = 99;
      await cubit.buy(ProPeriod.year);
      await cubit.buy(ProPeriod.year);
      expect(store.bought, hasLength(1));
      expect(cubit.state.awaitingConfirmation, isTrue);
      api.notifiedAfter = 0;
      await cubit.refresh();
      expect(cubit.state.isPro, isTrue);
      expect(cubit.state.awaitingConfirmation, isFalse);
    });

    testWidgets('a late webhook updates Pro without reopening the paywall', (
      tester,
    ) async {
      final (cubit, api, store) = await _started();
      store.notificationLag = 99;
      final purchase = cubit.buy(ProPeriod.year);
      for (var i = 0; i < 8; i++) {
        await tester.pump(Duration.zero);
      }
      await purchase;
      expect(cubit.state.awaitingConfirmation, isTrue);
      api.notifiedAfter = 0;
      await tester.pump(const Duration(seconds: 5));
      expect(cubit.state.isPro, isTrue);
      expect(cubit.state.awaitingConfirmation, isFalse);
      await cubit.close();
    });

    test('another parent already pays: no additional purchase', () async {
      final (cubit, api, store) = await _started();
      api.plan = const FamilyPlan(isPro: true, payer: 'other_parent');
      await cubit.refresh();
      await cubit.buy(ProPeriod.year);
      expect(store.bought, isEmpty);
    });

    test('a family upgraded elsewhere is checked again before charging', () async {
      final (cubit, api, store) = await _started();
      api.plan = const FamilyPlan(isPro: true, payer: 'other_parent');
      await cubit.buy(ProPeriod.year);
      expect(store.bought, isEmpty);
      expect(cubit.state.isPro, isTrue);
      expect(cubit.state.busy, isFalse);
    });
  });

  group('placements (SAF-297)', () {
    test('each paywall asks RevenueCat for its own placement', () async {
      final (cubit, _, store) = await _started();

      await cubit.loadOffers(placement: ProPlacement.freeLimit);

      expect(store.placements, [ProPlacement.settings, ProPlacement.freeLimit]);
      expect(cubit.state.placement, ProPlacement.freeLimit);
    });

    test('the offering metadata configures the paywall', () async {
      final api = _FakeApi();
      final store = _FakeStore(api)
        ..metadata = const {
          'layout': 'short',
          'paywall': 'rc',
          'close_delay_s': 5,
          'default_period': 'month',
        };
      final cubit = ProCubit(
        api: api,
        currentUserId: () => _parentId,
        store: store,
      );

      await cubit.loadOffers(placement: ProPlacement.onboarding);

      final config = cubit.state.config;
      expect(config.layout, PaywallLayout.short);
      expect(config.renderer, PaywallRenderer.revenueCat);
      expect(config.closeDelay, const Duration(seconds: 5));
      expect(config.defaultPeriod, ProPeriod.month);
    });

    test('missing, unknown or wrong values keep the defaults', () {
      final config = PaywallConfig.fromMetadata(const {
        'layout': 'giant',
        'paywall': 42,
        'close_delay_s': -1,
        'default_period': 'week',
      });

      expect(config.layout, PaywallLayout.long);
      expect(config.renderer, PaywallRenderer.native);
      expect(config.closeDelay, const Duration(seconds: 5));
      expect(config.defaultPeriod, ProPeriod.year);
      expect(config.hard, isFalse);
      expect(
        PaywallConfig.fromMetadata(const {'close_delay_s': 600}).closeDelay,
        PaywallConfig.maxCloseDelay,
      );
    });

    test('the paywall gift is off unless RevenueCat gives days', () {
      int days(Object? value) =>
          PaywallConfig.fromMetadata({'exit_gift_days': value}).exitGiftDays;
      expect(PaywallConfig.defaults.exitGiftDays, 0);
      expect(days(14), 14);
      expect(days(7.4), 7);
      expect(days(90), PaywallConfig.maxExitGiftDays);
      for (final off in [null, 0, -3, '14', true]) {
        expect(days(off), 0, reason: '$off');
      }
    });

    test('only a real true makes the paywall hard', () {
      expect(PaywallConfig.fromMetadata(const {'hard': true}).hard, isTrue);
      expect(PaywallConfig.fromMetadata(const {'hard': 'yes'}).hard, isFalse);
      expect(PaywallConfig.defaults.hard, isFalse);
    });

    test('a store that is down at launch does not crash the app', () async {
      final cubit = ProCubit(
        api: _FakeApi(),
        currentUserId: () => null,
        store: _BrokenStore(),
      );

      await cubit.boot();
    });
  });

  group('restoring', () {
    test('a subscription on the Apple ID brings Pro back', () async {
      final (cubit, _, store) = await _started();
      store.ownsPro = true;

      await cubit.restore();

      expect(cubit.state.isPro, isTrue);
      expect(cubit.state.notice, ProNotice.restored);
    });

    test('says so when there is nothing to restore', () async {
      final (cubit, _, _) = await _started();

      await cubit.restore();

      expect(cubit.state.notice, ProNotice.nothingToRestore);
      expect(cubit.state.busy, isFalse);
    });
  });

  group('the paywall', () {
    testWidgets('shows everything App Review asks for', (tester) async {
      // A tall phone, so the whole list is built at once.
      tester.view.physicalSize = const Size(1170, 3600);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (cubit, _, _) = await _started();

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();

      // The v3 paywall (SAF-299): both plans, the yearly saving, and the
      // 3.1.2 terms, restore and links further down.
      expect(find.text(r'$66.99'), findsOneWidget);
      expect(find.text(r'$6.99'), findsOneWidget);
      expect(find.text('Save 20%'), findsOneWidget);
      expect(find.text('Continue'), findsWidgets);
      await tester.scrollUntilVisible(
        find.text('Privacy Policy'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('renews automatically'), findsOneWidget);
      expect(find.text('Restore purchases'), findsOneWidget);
      expect(find.text('Terms of Use'), findsOneWidget);
    });

    testWidgets('offers the free trial while the Apple ID can have it', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1170, 3600);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (cubit, _, _) = await _started(
        catalog: const [
          ProOffer(
            productId: ProProducts.monthly,
            period: ProPeriod.month,
            price: r'$6.99',
            rawPrice: 6.99,
            currencyCode: 'USD',
            trial: ProTrial(1, ProTrialUnit.week),
          ),
          ProOffer(
            productId: ProProducts.yearly,
            period: ProPeriod.year,
            price: r'$66.99',
            rawPrice: 66.99,
            currencyCode: 'USD',
            trial: ProTrial(1, ProTrialUnit.month),
          ),
        ],
      );

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();

      // The trial's own length and dates, from the App Store offer.
      expect(find.text('Try Safini Pro free for 1 month'), findsOneWidget);
      expect(find.text('1 MONTH FREE'), findsOneWidget);
      expect(find.textContaining('Today, '), findsOneWidget);
      expect(find.text('We remind you before the trial ends.'), findsOneWidget);
      expect(
        find.text(
          r'$66.99 for the year. Cancel before then and you pay nothing.',
        ),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(
        find.textContaining('Nothing is charged during'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('Nothing is charged during'), findsOneWidget);
    });

    testWidgets('loads its placement and closes with the X', (tester) async {
      final (cubit, _, _) = await _started();

      await tester.pumpWidget(
        _host(PaywallScreen(cubit: cubit, placement: ProPlacement.freeLimit)),
      );
      await tester.pumpAndSettle();

      expect(cubit.state.placement, ProPlacement.freeLimit);
      expect(find.bySemanticsLabel('Close'), findsOneWidget);
    });

    testWidgets('RevenueCat can serve the short paywall', (tester) async {
      tester.view.physicalSize = const Size(1170, 3600);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (cubit, _, store) = await _started();
      store.metadata = const {'layout': 'short'};
      await cubit.loadOffers(placement: ProPlacement.onboarding);

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();

      // 14B: the comparison and both plans as cards, no FAQ.
      expect(find.text('Free vs Safini Pro'), findsNothing);
      expect(find.text('Questions parents ask'), findsNothing);
      expect(find.text(r'$5.58 a month'), findsOneWidget);
    });

    testWidgets('a hard paywall never shows a close button', (tester) async {
      tester.view.physicalSize = const Size(1170, 3600);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (cubit, _, _) = await _started();
      await cubit.loadOffers(placement: ProPlacement.onboarding);

      Widget paywall({VoidCallback? onClose}) => _host(
        BlocProvider.value(
          value: cubit,
          child: ProPaywallV3(
            layout: PaywallLayout.long,
            closeDelay: const Duration(seconds: 5),
            onClose: onClose,
          ),
        ),
      );

      final close = find.byWidgetPredicate(
        (w) => w is Semantics && w.properties.identifier == 'paywall.close',
      );

      await tester.pumpWidget(paywall(onClose: () {}));
      await tester.pump(const Duration(seconds: 6));
      expect(close, findsOneWidget);

      await tester.pumpWidget(paywall());
      await tester.pump(const Duration(seconds: 6));
      expect(close, findsNothing);
    });

    testWidgets('RevenueCat picks the plan selected first', (tester) async {
      tester.view.physicalSize = const Size(1170, 3600);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (cubit, _, store) = await _started(
        catalog: const [
          _monthly,
          ProOffer(
            productId: ProProducts.yearly,
            period: ProPeriod.year,
            price: r'$66.99',
            rawPrice: 66.99,
            currencyCode: 'USD',
            trial: ProTrial(1, ProTrialUnit.week),
          ),
        ],
      );
      store.metadata = const {'default_period': 'month'};
      await cubit.loadOffers(placement: ProPlacement.freeLimit);

      await tester.pumpWidget(
        _host(PaywallScreen(cubit: cubit, placement: ProPlacement.freeLimit)),
      );
      await tester.pumpAndSettle();

      // The monthly plan is selected, so Continue buys it.
      expect(find.text('No free trial, billed monthly'), findsOneWidget);
      await tester.tap(find.text('Continue').first);
      await tester.pumpAndSettle();
      expect(store.bought, [ProProducts.monthly]);
      // Let the welcome toast go away.
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('a family on its trial sees when it ends', (tester) async {
      final (cubit, api, _) = await _started();
      api.plan = FamilyPlan(
        isPro: true,
        status: 'active',
        source: 'apple',
        productId: ProProducts.yearly,
        isTrial: true,
        willRenew: true,
        expiresAt: DateTime.utc(2026, 11, 9, 12),
      );
      await cubit.refresh();

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();

      expect(find.text('Free trial until Nov 9, 2026'), findsOneWidget);
    });

    testWidgets('a Pro family sees its plan and Manage subscription', (
      tester,
    ) async {
      final (cubit, api, _) = await _started();
      api.plan = _pro;
      await cubit.refresh();

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();

      expect(find.text('Your family has Safini Pro'), findsOneWidget);
      expect(find.text('Manage subscription'), findsOneWidget);
      expect(find.text('Subscribe'), findsNothing);
    });

    testWidgets('Manage opens Apple\'s sheet in the app (SAF-309)', (
      tester,
    ) async {
      final (cubit, api, store) = await _started();
      api.plan = _pro;
      await cubit.refresh();

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Manage subscription'));
      // Back from the sheet the plan is read again, for a cancel.
      await tester.pump(const Duration(seconds: 9));

      expect(store.manages, 1);
    });

    testWidgets('another parent\'s subscription shows who pays, not Manage', (
      tester,
    ) async {
      final (cubit, api, _) = await _started();
      api.plan = FamilyPlan.fromJson({
        'plan': 'pro',
        'status': 'active',
        'source': 'apple',
        'product_id': 'pro.yearly',
        'will_renew': true,
        'manage_url': null,
        'payer': 'other_parent',
      });
      await cubit.refresh();

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();

      expect(find.text('Your family has Safini Pro'), findsOneWidget);
      expect(
        find.text(
          'Another parent in your family pays for Safini Pro. '
          'Only they can change or cancel it.',
        ),
        findsOneWidget,
      );
      expect(find.text('Manage subscription'), findsNothing);
    });
  });

  group('Android plans on the web', () {
    test('priced like safini.fun: Central Asia languages, global else', () {
      String prices(String lang) =>
          webOffers(lang).map((offer) => offer.price).join(' ');
      for (final lang in ['ru', 'uz', 'ky', 'kk', 'ru-KG', 'uz_UZ']) {
        expect(prices(lang), r'$29.99 $4.99', reason: lang);
      }
      // The account page charges the global price in every other language,
      // so the app must not show a Central Asia price there.
      for (final lang in ['en', 'de', 'es', 'fr', 'pt', 'tr', 'id', 'ar']) {
        expect(prices(lang), r'$59.99 $9.99', reason: lang);
      }
    });

    test('a plan link opens its checkout, keeping the token', () async {
      final cubit = ProCubit(api: _FakeApi(), currentUserId: () => _parentId);
      expect(
        await cubit.webLink(manage: false, lang: 'ru', period: ProPeriod.year),
        'https://safini.fun/account/?lang=ru&plan=yearly#t=token',
      );
      expect(
        await cubit.webLink(manage: false, lang: 'en'),
        'https://safini.fun/account/?lang=en#t=token',
      );
    });

    test('an iPhone keeps the App Store plans', () async {
      final (cubit, _, _) = await _started();
      cubit.showWebOffers('en');
      expect(cubit.state.offer(ProPeriod.year)?.price, r'$66.99');
    });

    testWidgets('onboarding shows the website plans, no trial, no restore', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1170, 3600);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final cubit = ProCubit(api: _FakeApi(), currentUserId: () => _parentId);

      await tester.pumpWidget(_host(TrialFlowPage(cubit: cubit)));
      await tester.pumpAndSettle();

      expect(find.textContaining('free for'), findsNothing);
      expect(find.text(r'$59.99'), findsOneWidget);
      expect(find.text(r'$9.99'), findsOneWidget);
      expect(find.text('Save 50%'), findsOneWidget);
      expect(find.text('Secure checkout by Paddle'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Privacy Policy'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.textContaining('through Paddle, our reseller'),
        findsOneWidget,
      );
      expect(find.text('Restore purchases'), findsNothing);
      expect(find.textContaining('Apple'), findsNothing);
    });

    testWidgets('Continue sends the picked plan to the website', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1170, 3600);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final cubit = ProCubit(api: _FakeApi(), currentUserId: () => _parentId)
        ..showWebOffers('ru');
      final picked = <ProPeriod>[];

      await tester.pumpWidget(
        _host(
          BlocProvider.value(
            value: cubit,
            child: Scaffold(
              body: ProPaywallV3(
                layout: PaywallLayout.long,
                onClose: () {},
                buyOnWeb: picked.add,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('paywall.plan.month')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('paywall.continue')).first);
      await tester.pumpAndSettle();

      expect(picked, [ProPeriod.month]);
    });
  });

  group('promo codes', () {
    test('a code makes the family Pro', () async {
      final (cubit, api, _) = await _started();

      final error = await cubit.redeemPromo('  friends30 ');

      expect(error, isNull);
      expect(api.promos, ['friends30']);
      expect(cubit.state.isPro, isTrue);
      expect(cubit.state.notice, ProNotice.promoApplied);
      expect(cubit.state.busy, isFalse);
    });

    test('says why a code did not work', () async {
      final (cubit, api, _) = await _started();
      final cases = {
        _status(404): PromoError.invalid,
        _status(409, detail: 'This promo code has been used up.'):
            PromoError.usedUp,
        _status(409, detail: 'Your family already used this promo code.'):
            PromoError.alreadyUsed,
        _status(409, detail: 'Your family already has Safini Pro.'):
            PromoError.alreadyPro,
        _status(429): PromoError.tooMany,
        _status(503): PromoError.failed,
      };
      for (final MapEntry(key: failure, value: expected) in cases.entries) {
        api.promoFails = failure;
        expect(await cubit.redeemPromo('NOPE'), expected);
        expect(cubit.state.busy, isFalse);
      }
      expect(await cubit.redeemPromo('   '), PromoError.invalid);
      expect(cubit.state.isPro, isFalse);
    });

    testWidgets('Android has no plans to buy but takes a code', (tester) async {
      tester.view.physicalSize = const Size(1170, 4800);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final api = _FakeApi();
      final cubit = ProCubit(api: api, currentUserId: () => _parentId);
      await cubit.start();

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();

      expect(find.text('Subscribe'), findsNothing);
      expect(find.text('Restore purchases'), findsNothing);
      // Neutral wording for Google Play (SAF-304): no buying, no price.
      expect(find.text('Manage account'), findsOneWidget);
      expect(find.text('Plan and account'), findsOneWidget);
      expect(find.textContaining('bought'), findsNothing);
      await tester.enterText(find.byType(TextField), 'friends30');
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(api.promos, ['friends30']);
      expect(find.text('Your family has Safini Pro'), findsOneWidget);
      // Let the success snack bar run out.
      await tester.pump(const Duration(seconds: 5));
    });

    test('Android asks the server for a signed-in website link', () async {
      final api = _FakeApi();
      final cubit = ProCubit(api: api, currentUserId: () => _parentId);

      final url = await cubit.webLink(manage: false, lang: 'ky');

      expect(url, 'https://safini.fun/account/?lang=ky#t=token');
      expect(api.links, [(false, 'ky')]);
      expect(cubit.state.busy, isFalse);
    });

    testWidgets('a bad code says so under the box', (tester) async {
      tester.view.physicalSize = const Size(1170, 4800);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (cubit, api, _) = await _started();
      api.promoFails = _status(404);

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byType(TextField),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.enterText(find.byType(TextField), 'nope');
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(find.text("This promo code isn't valid."), findsOneWidget);
      expect(cubit.state.isPro, isFalse);
    });

    test('a code the API does not know can be a RevenueCat discount', () async {
      final (cubit, api, store) = await _started();
      api.promoFails = _status(404);
      store.discounts = {
        'BLOGGER20': (const [_yearlyPromo, _monthly], 'BLOGGER20'),
      };

      final error = await cubit.redeemPromo(' blogger20 ');

      expect(error, isNull);
      expect(api.promos, ['blogger20']);
      expect(store.codes, ['BLOGGER20']);
      expect(cubit.state.config.promo, 'BLOGGER20');
      expect(cubit.state.offer(ProPeriod.year)?.intro?.price, r'$53.59');
      expect(cubit.state.notice, ProNotice.discountApplied);
      expect(cubit.state.busy, isFalse);
      expect(cubit.state.isPro, isFalse);
    });

    test('waits for RevenueCat to see the code', () async {
      final (cubit, api, store) = await _started();
      api.promoFails = _status(404);
      store.discounts = {
        'BLOGGER20': (const [_yearlyPromo, _monthly], 'BLOGGER20'),
      };
      store.staleOfferings = 1;

      expect(await cubit.redeemPromo('BLOGGER20'), isNull);

      expect(store.refreshes, 1);
      expect(cubit.state.config.promo, 'BLOGGER20');
      expect(store.codes, ['BLOGGER20']);
    });

    test('a typo drops its code and keeps the earlier discount', () async {
      final (cubit, api, store) = await _started();
      api.promoFails = _status(404);

      expect(await cubit.redeemPromo('TYPO'), PromoError.invalid);
      expect(store.codes, ['TYPO', '']);

      store.discounts = {
        'BLOGGER20': (const [_yearlyPromo, _monthly], 'BLOGGER20'),
      };
      expect(await cubit.redeemPromo('BLOGGER20'), isNull);
      expect(await cubit.redeemPromo('BLOGER20'), PromoError.invalid);

      expect(store.codes, ['TYPO', '', 'BLOGGER20', 'BLOGER20', 'BLOGGER20']);
      expect(store.attributed, ['BLOGGER20']);
      expect(cubit.state.config.promo, 'BLOGGER20');
      expect(cubit.state.busy, isFalse);
    });

    test('a typo after a relaunch keeps the discount already shown', () async {
      final api = _FakeApi()..promoFails = _status(404);
      final store = _FakeStore(api)
        ..discounts = {
          'BLOGGER20': (const [_yearlyPromo, _monthly], 'BLOGGER20'),
        };
      await store.useCode('BLOGGER20');
      store.codes.clear();
      final cubit = ProCubit(
        api: api,
        currentUserId: () => _parentId,
        store: store,
        discountWaits: const [Duration.zero, Duration.zero],
      );
      await cubit.loadOffers();
      expect(cubit.state.config.promo, 'BLOGGER20');

      expect(await cubit.redeemPromo('TYPO'), PromoError.invalid);

      expect(store.codes, ['TYPO', 'BLOGGER20']);
      expect(store.attributed, isEmpty);
    });

    test('only an unknown code goes on to RevenueCat', () async {
      final (cubit, api, store) = await _started();
      api.promoFails = _status(409, detail: 'This promo code has been used up.');

      expect(await cubit.redeemPromo('FRIENDS30'), PromoError.usedUp);
      expect(store.codes, isEmpty);
    });

    test('Android has no discount codes', () async {
      final api = _FakeApi()..promoFails = _status(404);
      final cubit = ProCubit(api: api, currentUserId: () => _parentId);

      expect(await cubit.redeemPromo('BLOGGER20'), PromoError.invalid);
      expect(cubit.state.busy, isFalse);
    });

    testWidgets('the paywall shows a discount code and its price', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1170, 4800);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (cubit, api, store) = await _started();
      api.promoFails = _status(404);
      store.discounts = {
        'BLOGGER20': (const [_yearlyPromo, _monthly], 'BLOGGER20'),
      };

      await tester.pumpWidget(_host(PaywallScreen(cubit: cubit)));
      await tester.pumpAndSettle();
      expect(store.shown, hasLength(1));
      await tester.scrollUntilVisible(
        find.byType(TextField),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.enterText(find.byType(TextField), 'blogger20');
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(find.text('Code BLOGGER20 applied'), findsOneWidget);
      expect(find.text(r'$53.59'), findsOneWidget);
      expect(find.text('1 year at a discount'), findsOneWidget);
      expect(
        find.text(r'$53.59 for 1 year, then $66.99 a year. Cancel any time.'),
        findsOneWidget,
      );
      expect(store.shown, hasLength(2));
      expect(store.shown.last.config.promo, 'BLOGGER20');

      await tester.ensureVisible(find.text('Redeem an App Store code'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Redeem an App Store code'));
      await tester.pump();
      expect(store.offerCodeSheets, 1);
      // Let the snack bar and the plan checks after the sheet run out.
      await tester.pump(const Duration(seconds: 10));
    });
  });

  group('paywall gift', () {
    test('a new family gets Pro, one that had Pro gets a 409', () async {
      final (cubit, api, _) = await _started();

      expect(await cubit.takeGift(14), GiftResult.taken);
      expect(api.gifts, [14]);
      expect(cubit.state.isPro, isTrue);
      expect(cubit.state.notice, ProNotice.giftApplied);
      expect(cubit.state.busy, isFalse);

      api.giftFails = _status(
        409,
        detail: 'Your family already tried Safini Pro.',
      );
      expect(await cubit.takeGift(14), GiftResult.alreadyTried);
      api.giftFails = _status(500);
      expect(await cubit.takeGift(14), GiftResult.failed);
      api.giftFails = StateError('offline');
      expect(await cubit.takeGift(14), GiftResult.failed);
      expect(cubit.state.busy, isFalse);
    });

    testWidgets('closing the soft paywall offers the gift once', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1206, 2622);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (cubit, api, store) = await _started();
      store.metadata = const {'close_delay_s': 0, 'exit_gift_days': 14};
      api.giftFails = _status(500);

      await tester.pumpWidget(_host(TrialFlowPage(cubit: cubit)));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.close_rounded));
      // Fini bobs forever, so frames are pumped, not settled.
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('Wait, a gift before you go'), findsOneWidget);
      expect(find.text('Take 14 days free'), findsOneWidget);
      expect(find.text('No thanks'), findsOneWidget);

      await tester.tap(find.text('Take 14 days free'));
      await tester.pump(const Duration(seconds: 1));
      expect(api.gifts, [14]);
      // A failed call keeps the offer up, with the error said.
      expect(find.text('Take 14 days free'), findsOneWidget);
      expect(find.text(S.current.proFailed), findsOneWidget);

      // Back goes to the paywall, whose close now leads straight home.
      await tester.tap(find.byType(Pressable).first);
      await tester.pump(const Duration(seconds: 1));
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      // Lets the error toast's timer run out.
      await tester.pump(const Duration(seconds: 10));
      await cubit.close();
    });

    testWidgets('a hard paywall has no close, so no gift', (tester) async {
      tester.view.physicalSize = const Size(1206, 2622);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final (cubit, _, store) = await _started();
      store.metadata = const {'hard': true, 'exit_gift_days': 14};

      await tester.pumpWidget(_host(TrialFlowPage(cubit: cubit)));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.close_rounded), findsNothing);
      expect(find.text('Wait, a gift before you go'), findsNothing);

      await tester.pumpWidget(const SizedBox());
      await cubit.close();
    });
  });
}
