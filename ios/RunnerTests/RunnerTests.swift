import Flutter
import UIKit
import XCTest
@testable import Runner

class RunnerTests: XCTestCase {

  func testThresholdEventRoundTripAndMalformedEventRejection() {
    let event = ScreenTimeStore.event("roblox", minutes: 45)
    let decoded = ScreenTimeStore.decodeEvent(event)
    XCTAssertEqual(decoded?.0, "roblox")
    XCTAssertEqual(decoded?.1, 45)
    XCTAssertNil(ScreenTimeStore.decodeEvent(.init("invalid")))
    XCTAssertNil(ScreenTimeStore.decodeEvent(.init("not-base64|30")))
  }

  func testInvalidPolicyDoesNotReplaceInstalledPolicy() throws {
    let before = ScreenTimeStore().policy
    let invalid: [String: Any] = [
      "child_id": "native-qa", "family_timezone": "not-a-timezone",
      "global_limit_minutes": 30, "bonus_expires_at": "2026-10-20T00:00:00Z", "apps": []
    ]
    XCTAssertThrowsError(try ScreenTimeManager.shared.configurePolicy(
      JSONSerialization.data(withJSONObject: invalid)))
    XCTAssertEqual(ScreenTimeStore().policy, before)
  }

  func testAllScreenTimeExtensionsAreEmbeddedWithMatchingVersions() throws {
    let app = Bundle.main
    let plugins = try XCTUnwrap(app.builtInPlugInsURL)
    for name in ["ScreenTimeMonitor", "ShieldConfiguration", "ShieldAction"] {
      let bundle = try XCTUnwrap(Bundle(url: plugins.appendingPathComponent("\(name).appex")))
      XCTAssertEqual(bundle.bundleIdentifier, "com.safini.app.\(name)")
      XCTAssertEqual(bundle.object(forInfoDictionaryKey: "CFBundleVersion") as? String,
        app.object(forInfoDictionaryKey: "CFBundleVersion") as? String)
    }
    let report = try XCTUnwrap(Bundle(url: app.bundleURL.appendingPathComponent("Extensions/ScreenTimeReport.appex")))
    XCTAssertEqual(report.bundleIdentifier, "com.safini.app.ScreenTimeReport")
  }

}
