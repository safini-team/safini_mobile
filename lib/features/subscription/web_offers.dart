import 'package:safini/features/subscription/pro_store.dart';

/// The languages safini.fun sells at the Central Asia price. Same set as
/// `REGIONAL` in the landing's `assets/checkout.js`; change both together.
const Set<String> webRegionalLanguages = {'ru', 'uz', 'ky', 'kk'};

/// The plans safini.fun sells on Android (SAF-305): Russian, Uzbek, Kyrgyz
/// and Kazakh at the Central Asia price, every other language at the global
/// price, which is what the account page charges for that language.
List<ProOffer> webOffers(String lang) {
  final code = lang.toLowerCase().split(RegExp('[-_]')).first;
  final regional = webRegionalLanguages.contains(code);
  final (month, year) = regional ? (4.99, 29.99) : (9.99, 59.99);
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
