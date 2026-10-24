import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:safini/core/analytics/meta_app_events.dart';
import 'package:safini/features/subscription/paywall_config.dart';

/// The two Safini Pro products in App Store Connect (SAF-212). A price test
/// can point an offering at other products; the paywall only cares about the
/// period each package sells.
class ProProducts {
  static const String monthly = 'pro.monthly';
  static const String yearly = 'pro.yearly';

  const ProProducts._();
}

enum ProPeriod { month, year }

enum ProTrialUnit { day, week, month, year }

/// A free trial Apple will give this Apple ID on a plan: one per
/// subscription group, so after any trial or subscription there is none.
class ProTrial {
  const ProTrial(this.count, this.unit);

  final int count;
  final ProTrialUnit unit;
}

/// A first-period discount Apple will give this Apple ID on a plan, like a
/// promo offering's 20% off the first year. Like a trial, one per
/// subscription group, so a plan has a trial or a discount, never both.
class ProIntroPrice {
  const ProIntroPrice({
    required this.price,
    required this.rawPrice,
    required this.length,
    required this.perPeriod,
  });

  /// Localized by the App Store: `$47.99`.
  final String price;
  final double rawPrice;

  /// How long the discount lasts in all.
  final ProTrial length;

  /// [price] is charged every period of [length] (pay as you go), rather
  /// than once for all of it (pay up front).
  final bool perPeriod;
}

/// One plan as the App Store prices it for this Apple ID's storefront.
class ProOffer {
  const ProOffer({
    required this.productId,
    required this.period,
    required this.price,
    required this.rawPrice,
    required this.currencyCode,
    this.trial,
    this.intro,
    this.handle,
  });

  final String productId;
  final ProPeriod period;

  /// Localized by the App Store, currency included: `$59.99`, `39 990,00 ₸`.
  final String price;
  final double rawPrice;
  final String currencyCode;

  /// Null when the plan has no free trial or this Apple ID already used one.
  final ProTrial? trial;

  /// Null when the plan has no discounted first period, or this Apple ID
  /// already had one.
  final ProIntroPrice? intro;

  /// The store's own object for this plan, needed to buy it.
  final Object? handle;
}

enum PurchaseOutcome { purchased, pending, canceled }

/// What RevenueCat serves one placement: the plans, and how to show them.
class ProOffering {
  const ProOffering({
    this.offers = const [],
    this.config = PaywallConfig.defaults,
    this.handle,
    this.placement,
  });

  final List<ProOffer> offers;
  final PaywallConfig config;

  /// The store's own offering, needed to show a RevenueCat-built paywall.
  final Object? handle;
  final String? placement;
}

/// What the paywall needs from the App Store. iOS only: the Android parent
/// app sells nothing (Google Play has no Kyrgyz merchants, SAF-216).
abstract class ProStore {
  /// Starts the store before anyone signs in, so an experiment can pick
  /// this phone's onboarding and paywall from the first screen (SAF-297).
  Future<void> start();

  /// Every purchase from here on is paid by [userId], the signed-in parent.
  Future<void> useAccount(String userId);

  /// The plans and paywall config RevenueCat serves [placement] on this
  /// phone.
  Future<ProOffering> offering(ProPlacement placement);

  /// Opens Apple's purchase sheet. Throws when the purchase failed.
  Future<PurchaseOutcome> buy(ProOffer offer);

  /// True when this Apple ID holds an active Safini Pro subscription.
  Future<bool> restore();

  /// Opens Apple's own sheet for this Apple ID's subscriptions, inside the
  /// app. Unlike the App Store link, it shows sandbox subscriptions too
  /// (SAF-309).
  Future<void> manage();

  /// Files [code] as this customer's `promo_code` attribute, so a
  /// RevenueCat targeting rule on it can serve that code's offering from the
  /// next [offering] on. An empty code removes it.
  Future<void> useCode(String code);

  /// Fetches offerings again, past the cache. RevenueCat's targeting takes
  /// a second or two to see a new code, so the first offerings after
  /// [useCode] can still be the old ones.
  Future<void> refreshOfferings();

  /// [code] gave a discount: it becomes the customer's campaign, so
  /// RevenueCat's charts and events credit it with what the parent buys.
  Future<void> attributeCode(String code);

  /// Opens Apple's sheet for offer codes made in App Store Connect.
  Future<void> redeemOfferCode();

  /// Our own paywall is on screen with [offering], so RevenueCat's
  /// experiments count the view.
  Future<void> paywallShown(ProOffering offering);
}

/// Buys through RevenueCat (SAF-295), so plans, prices and trials change from
/// RevenueCat's dashboard and its experiments, without an app release.
///
/// The RevenueCat app user id is the paying parent's user id. RevenueCat
/// passes a UUID app user id to StoreKit 2 as the appAccountToken, so Apple's
/// server notifications (forwarded by RevenueCat to the API) name the payer.
/// The API makes their family Pro and stays the only judge of it.
///
/// Before sign-in RevenueCat runs on an anonymous id, so onboarding can be in
/// an experiment; signing in links that id to the parent (`logIn`), and the
/// experiment follows them. Nothing is ever bought anonymously.
class RevenueCatProStore implements ProStore {
  /// RevenueCat's Test Store key (`test_...`) lets a debug build buy on a
  /// simulator with no Apple ID (SAF-309). A release build configured with it
  /// crashes, so there it counts as no key at all.
  RevenueCatProStore(String apiKey)
    : _apiKey = kReleaseMode && apiKey.startsWith('test_') ? '' : apiKey;

  final String _apiKey;
  String? _userId;
  Future<void> _identityWork = Future.value();

  Future<T> _identify<T>(Future<T> Function() action) {
    final result = _identityWork.then((_) => action());
    _identityWork = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  @override
  Future<void> start() => _identify(() async {
    if (await Purchases.isConfigured) {
      if (!await Purchases.isAnonymous) await Purchases.logOut();
      _userId = null;
      return;
    }
    if (_apiKey.isEmpty) throw StateError('REVENUECAT_IOS_KEY is not set');
    await _configure(PurchasesConfiguration(_apiKey));
  });

  /// Also sends Apple's AdServices token, so the Apple Search Ads
  /// integration can name the campaign behind an install. It needs no
  /// tracking permission.
  static Future<void> _configure(PurchasesConfiguration configuration) async {
    await Purchases.configure(
      configuration..storeKitVersion = StoreKitVersion.storeKit2,
    );
    await Purchases.enableAdServicesAttributionTokenCollection();
  }

  @override
  Future<void> useAccount(String userId) => _identify(() async {
    if (userId == _userId) return;
    if (_apiKey.isEmpty) throw StateError('REVENUECAT_IOS_KEY is not set');
    if (await Purchases.isConfigured) {
      await Purchases.logIn(userId);
    } else {
      await _configure(PurchasesConfiguration(_apiKey)..appUserID = userId);
    }
    _userId = userId;
  });

  @override
  Future<ProOffering> offering(ProPlacement placement) async {
    final offering =
        await Purchases.getCurrentOfferingForPlacement(placement.id) ??
        (await Purchases.getOfferings()).current;
    if (offering == null) return const ProOffering();
    return ProOffering(
      offers: await _offers(offering),
      config: PaywallConfig.fromMetadata(offering.metadata),
      handle: offering,
    );
  }

  Future<List<ProOffer>> _offers(Offering offering) async {
    final packages = [
      if (offering.annual case final annual?) (ProPeriod.year, annual),
      if (offering.monthly case final monthly?) (ProPeriod.month, monthly),
    ];
    final eligibility =
        await Purchases.checkTrialOrIntroductoryPriceEligibility([
          for (final (_, package) in packages) package.storeProduct.identifier,
        ]);
    return [
      for (final (period, package) in packages)
        ProOffer(
          productId: package.storeProduct.identifier,
          period: period,
          price: package.storeProduct.priceString,
          rawPrice: package.storeProduct.price,
          currencyCode: package.storeProduct.currencyCode,
          trial: _trial(
            package.storeProduct,
            eligibility[package.storeProduct.identifier]?.status,
          ),
          intro: _intro(
            package.storeProduct,
            eligibility[package.storeProduct.identifier]?.status,
          ),
          handle: package,
        ),
    ];
  }

  /// Unknown eligibility promises nothing rather than a trial Apple then
  /// refuses.
  static ProTrial? _trial(
    StoreProduct product,
    IntroEligibilityStatus? status,
  ) {
    final intro = product.introductoryPrice;
    if (intro == null ||
        intro.price > 0 ||
        status != IntroEligibilityStatus.introEligibilityStatusEligible) {
      return null;
    }
    return _length(intro);
  }

  /// A paid first period, under the same eligibility rule as a trial.
  static ProIntroPrice? _intro(
    StoreProduct product,
    IntroEligibilityStatus? status,
  ) {
    final intro = product.introductoryPrice;
    if (intro == null ||
        intro.price <= 0 ||
        status != IntroEligibilityStatus.introEligibilityStatusEligible) {
      return null;
    }
    final length = _length(intro);
    if (length == null) return null;
    return ProIntroPrice(
      price: intro.priceString,
      rawPrice: intro.price,
      length: length,
      perPeriod: intro.cycles > 1,
    );
  }

  static ProTrial? _length(IntroductoryPrice intro) {
    final unit = switch (intro.periodUnit) {
      PeriodUnit.day => ProTrialUnit.day,
      PeriodUnit.week => ProTrialUnit.week,
      PeriodUnit.month => ProTrialUnit.month,
      PeriodUnit.year => ProTrialUnit.year,
      PeriodUnit.unknown => null,
    };
    if (unit == null) return null;
    return ProTrial(intro.periodNumberOfUnits * intro.cycles, unit);
  }

  @override
  Future<PurchaseOutcome> buy(ProOffer offer) => _identify(() async {
    final package = offer.handle;
    if (package is! Package) {
      throw StateError('Unknown plan ${offer.productId}');
    }
    final measurementSession = MetaAppEvents.shared?.sessionGeneration;
    try {
      trackMetaEvent(
        MetaEvent.checkoutStarted,
        productId: package.storeProduct.identifier,
      );
      final result = await Purchases.purchase(PurchaseParams.package(package));
      trackMetaTransaction(
        productId: result.storeTransaction.productIdentifier,
        transactionId: result.storeTransaction.transactionIdentifier,
        expectedSession: measurementSession,
      );
      return PurchaseOutcome.purchased;
    } on PlatformException catch (error) {
      switch (PurchasesErrorHelper.getErrorCode(error)) {
        case PurchasesErrorCode.purchaseCancelledError:
          trackMetaEvent(
            MetaEvent.checkoutCancelled,
            expectedSession: measurementSession,
          );
          return PurchaseOutcome.canceled;
        case PurchasesErrorCode.paymentPendingError:
          trackMetaEvent(
            MetaEvent.checkoutPending,
            expectedSession: measurementSession,
          );
          return PurchaseOutcome.pending;
        default:
          trackMetaEvent(
            MetaEvent.checkoutFailed,
            expectedSession: measurementSession,
          );
          rethrow;
      }
    }
  });

  @override
  Future<bool> restore() => _identify(() async {
    final customer = await Purchases.restorePurchases();
    return hasProEntitlement(customer);
  });

  static bool hasProEntitlement(CustomerInfo customer) =>
      customer.entitlements.active.containsKey('safini_pro');

  @override
  Future<void> manage() =>
      _storeChannel.invokeMethod<void>('showManageSubscriptions');

  /// A custom attribute, not `$campaign`: RevenueCat keeps the first
  /// campaign a customer gets for good, so a typo filed there could never
  /// be taken back and a second code never applied. The attribute only
  /// reaches RevenueCat on the next sync, so it syncs now; [offering] then
  /// reads offerings picked with the code. RevenueCat allows five of these
  /// syncs a minute and serves the cache after that.
  @override
  Future<void> useCode(String code) => _identify(() async {
    await Purchases.setAttributes({'promo_code': code});
    await Purchases.syncAttributesAndOfferingsIfNeeded();
  });

  /// RevenueCat keeps only the first campaign, so the code that brought
  /// the parent in stays theirs.
  @override
  Future<void> attributeCode(String code) => Purchases.setCampaign(code);

  @override
  Future<void> refreshOfferings() => _identify(() async {
    await Purchases.syncAttributesAndOfferingsIfNeeded();
  });

  @override
  Future<void> redeemOfferCode() => Purchases.presentCodeRedemptionSheet();

  @override
  Future<void> paywallShown(ProOffering offering) async {
    final handle = offering.handle;
    if (handle is! Offering) return;
    MetaAppEvents.shared?.paywallExposure(
      offering: handle.identifier,
      placement: offering.placement ?? '',
      layout: offering.config.layout.name,
      renderer: offering.config.renderer.name,
    );
    // RevenueCat-built paywalls record their own impressions.
    if (offering.config.renderer == PaywallRenderer.revenueCat) return;
    await Purchases.trackCustomPaywallImpression(
      params: CustomPaywallImpressionParams(
        paywallId: 'safini_${offering.config.layout.name}',
        offering: handle,
      ),
    );
  }

  /// AppDelegate.swift: StoreKit's `showManageSubscriptions(in:)`. RevenueCat's
  /// Flutter SDK has no call for it.
  static const _storeChannel = MethodChannel('com.safini.app/store');
}
