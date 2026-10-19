import Flutter
import Security
import UIKit
import XCTest
@testable import Runner

class RunnerTests: XCTestCase {

  func testTestHostCanUseAppGroupAndPrivateKeychain() throws {
    let group = try XCTUnwrap(
      FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.com.safini.app"),
      "Build the simulator with Xcode signing enabled; unsigned builds omit simulated grants.")
    let file = group.appendingPathComponent("qa-storage-\(UUID().uuidString).txt")
    defer { try? FileManager.default.removeItem(at: file) }
    let sample = Data("screen-time-qa-storage".utf8)
    try sample.write(to: file, options: .atomic)
    XCTAssertEqual(try Data(contentsOf: file), sample)

    // A fresh test-owned item only. Never inspect a user's PIN, session, or token.
    let item: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: "com.safini.qa.native-storage",
      kSecAttrAccount as String: UUID().uuidString,
    ]
    defer { SecItemDelete(item as CFDictionary) }
    var insertion = item
    insertion[kSecValueData as String] = sample
    insertion[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
    XCTAssertEqual(SecItemAdd(insertion as CFDictionary, nil), errSecSuccess)
    var query = item
    query[kSecReturnData as String] = true
    var value: CFTypeRef?
    XCTAssertEqual(SecItemCopyMatching(query as CFDictionary, &value), errSecSuccess)
    XCTAssertEqual(value as? Data, sample)
  }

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
