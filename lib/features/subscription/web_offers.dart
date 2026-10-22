import 'package:safini/features/subscription/pro_store.dart';

/// The plans safini.fun sells on Android (SAF-305): English pages at the
/// global price, every other language at the Central Asia price. Mirrors
/// `pricesFor` in the landing's `assets/checkout.js`; change both together.
List<ProOffer> webOffers(String lang) {
  final global = lang.toLowerCase().split(RegExp('[-_]')).first == 'en';
  final (month, year) = global ? (9.99, 59.99) : (4.99, 29.99);
  return [
    ProOffer(
      productId: 'web.yearly',
      period: ProPeriod.year,
      price: '\$$year',
      rawPrice: year,
      currencyCode: 'USD',
    ),
    ProOffer(
      productId: 'web.monthly',
      period: ProPeriod.month,
      price: '\$$month',
      rawPrice: month,
      currencyCode: 'USD',
    ),
  ];
}

/// The account page's `plan` value, which opens checkout for [period].
String webPlan(ProPeriod period) =>
    period == ProPeriod.year ? 'yearly' : 'monthly';
