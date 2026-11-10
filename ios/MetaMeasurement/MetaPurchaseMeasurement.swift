import Foundation

/// Uses verified transaction facts, never a paywall's advertised price.
enum MetaPurchaseMeasurement: Equatable {
  case trial
  case paid(amount: Double, currency: String, subscription: Bool)

  static func classify(
    price: Decimal?, currency: String?, freeTrial: Bool, subscription: Bool,
    production: Bool, revoked: Bool, purchased: Bool
  ) -> MetaPurchaseMeasurement? {
    guard production, !revoked, purchased, let price, price >= 0 else { return nil }
    if freeTrial {
      return price == 0 && subscription ? .trial : nil
    }
    guard price > 0, let currency, currency.count == 3,
      currency.range(of: "^[A-Z]{3}$", options: .regularExpression) != nil
    else { return nil }
    let amount = NSDecimalNumber(decimal: price).doubleValue
    guard amount.isFinite else { return nil }
    return .paid(amount: amount, currency: currency, subscription: subscription)
  }
}
