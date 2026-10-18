import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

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

/// One plan as the App Store prices it for this Apple ID's storefront.
class ProOffer {
  const ProOffer({
    required this.productId,
    required this.period,
    required this.price,
    required this.rawPrice,
    required this.currencyCode,
    this.trial,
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

  /// The store's own object for this plan, needed to buy it.
  final Object? handle;
}

enum PurchaseOutcome { purchased, pending, canceled }

/// What the paywall needs from the App Store. iOS only: the Android parent
/// app sells nothing (Google Play has no Kyrgyz merchants, SAF-216).
abstract class ProStore {
  /// Every purchase from here on is paid by [userId], the signed-in parent.
  Future<void> useAccount(String userId);

  /// The plans to show, from the offering this Apple ID is in.
  Future<List<ProOffer>> offers();

  /// Opens Apple's purchase sheet. Throws when the purchase failed.
  Future<PurchaseOutcome> buy(ProOffer offer);

  /// True when this Apple ID holds an active Safini Pro subscription.
  Future<bool> restore();
}

/// Buys through RevenueCat (SAF-295), so plans, prices and trials change from
/// RevenueCat's dashboard and its experiments, without an app release.
///
/// The RevenueCat app user id is the paying parent's user id. RevenueCat
/// passes a UUID app user id to StoreKit 2 as the appAccountToken, so Apple's
/// server notifications (forwarded by RevenueCat to the API) name the payer.
/// The API makes their family Pro and stays the only judge of it.
class RevenueCatProStore implements ProStore {
  RevenueCatProStore(this._apiKey);

  final String _apiKey;
  String? _userId;

  @override
  Future<void> useAccount(String userId) async {
    if (userId == _userId) return;
    if (_apiKey.isEmpty) throw StateError('REVENUECAT_IOS_KEY is not set');
    if (await Purchases.isConfigured) {
      await Purchases.logIn(userId);
    } else {
      await Purchases.configure(
        PurchasesConfiguration(_apiKey)
          ..appUserID = userId
          ..storeKitVersion = StoreKitVersion.storeKit2,
      );
    }
    _userId = userId;
  }

  @override
  Future<List<ProOffer>> offers() async {
    final offering = (await Purchases.getOfferings()).current;
    if (offering == null) return const [];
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
  Future<PurchaseOutcome> buy(ProOffer offer) async {
    final package = offer.handle;
    if (package is! Package) {
      throw StateError('Unknown plan ${offer.productId}');
    }
    try {
      await Purchases.purchase(PurchaseParams.package(package));
      return PurchaseOutcome.purchased;
    } on PlatformException catch (error) {
      switch (PurchasesErrorHelper.getErrorCode(error)) {
        case PurchasesErrorCode.purchaseCancelledError:
          return PurchaseOutcome.canceled;
        case PurchasesErrorCode.paymentPendingError:
          return PurchaseOutcome.pending;
        default:
          rethrow;
      }
    }
  }

  @override
  Future<bool> restore() async {
    final customer = await Purchases.restorePurchases();
    return customer.activeSubscriptions.isNotEmpty;
  }
}
