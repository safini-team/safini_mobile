import XCTest
@testable import SafiniMetaMeasurement

final class MetaPurchaseMeasurementTests: XCTestCase {
  private func classify(
    price: Decimal? = Decimal(string: "4.99"), currency: String? = "USD",
    freeTrial: Bool = false, subscription: Bool = true, production: Bool = true,
    revoked: Bool = false, purchased: Bool = true
  ) -> MetaPurchaseMeasurement? {
    MetaPurchaseMeasurement.classify(
      price: price, currency: currency, freeTrial: freeTrial,
      subscription: subscription, production: production, revoked: revoked, purchased: purchased)
  }

  func testPaidSubscriptionUsesActualDiscountedChargeAndCurrency() {
    guard case .paid(let amount, let currency, let subscription) =
      classify(price: Decimal(string: "1.99"), currency: "EUR") else {
      XCTFail("Expected a paid transaction")
      return
    }
    XCTAssertEqual(amount, 1.99, accuracy: 0.000001)
    XCTAssertEqual(currency, "EUR")
    XCTAssertTrue(subscription)
  }

  func testFreeTrialDoesNotCountAsRevenue() {
    XCTAssertEqual(classify(price: 0, freeTrial: true), .trial)
    XCTAssertNil(classify(price: 0))
    XCTAssertNil(classify(price: 4.99, freeTrial: true))
  }

  func testSandboxRevocationAndFamilySharingAreNotConversions() {
    XCTAssertNil(classify(production: false))
    XCTAssertNil(classify(revoked: true))
    XCTAssertNil(classify(purchased: false))
  }

  func testMissingOrInvalidPriceAndCurrencyDoNotInventRevenue() {
    XCTAssertNil(classify(price: nil))
    XCTAssertNil(classify(price: -1))
    XCTAssertNil(classify(currency: nil))
    XCTAssertNil(classify(currency: "usd"))
    XCTAssertNil(classify(currency: "USD\n"))
  }
}
