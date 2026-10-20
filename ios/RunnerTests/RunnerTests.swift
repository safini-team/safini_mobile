import Flutter
import ManagedSettings
import Security
import UIKit
import XCTest
@testable import Runner

class RunnerTests: XCTestCase {

  func testAuthorizedUsageCannotReadAnUnboundChild() {
    let done = expectation(description: "Rejected before requesting activity")
    ScreenTimeManager.shared.authorizedUsage(childId: "unbound-\(UUID().uuidString)",
      familyTimeZone: "UTC") { result in
      if case .success(let value) = result {
        XCTAssertNotEqual(value["availability"] as? String, "available")
        XCTAssertNil(value["apps"])
        XCTAssertNil(value["apple_id"])
      }
      done.fulfill()
    }
    wait(for: [done], timeout: 5)
  }

  func testShieldPresentationIsPrivateAndNavigationIsSingleUse() throws {
    var now = Date(timeIntervalSince1970: 1_000)
    let store = ShieldPresentationStore(service: "com.safini.qa.shield.\(UUID().uuidString)", now: { now })
    defer { store.clear() }
    store.savePolicy(["child_id": "qa-a", "apps": [["app_slug": "qa-game", "is_blocked": true]],
      "token_slugs": ["native-only-key": "qa-game"]])
    XCTAssertTrue(store.saveContent(childId: "qa-a", balance: 35,
      tasks: [["id": "qa-task", "title": "QA task", "coins": 5]], offers: []))
    XCTAssertFalse(store.saveContent(childId: "qa-b", balance: 999, tasks: [], offers: []))
    let app = try XCTUnwrap(store.app(forTokenKey: "native-only-key"))
    XCTAssertEqual(app["balance"] as? Int, 35)
    XCTAssertNil(app["token_slugs"])
    store.queueOpen(app)
    XCTAssertNil(store.takeOpen(childId: "qa-b"))
    XCTAssertNil(store.takeOpen(childId: "qa-a"))
    store.queueOpen(app)
    let intent = try XCTUnwrap(store.takeOpen(childId: "qa-a"))
    XCTAssertEqual(intent["app_slug"] as? String, "qa-game")
    XCTAssertNil(intent["native-only-key"])
    XCTAssertNil(store.takeOpen(childId: "qa-a"))
    store.queueOpen(app)
    now = now.addingTimeInterval(301)
    XCTAssertNil(store.takeOpen(childId: "qa-a"))
  }

  func testShieldPresentationSignOutAndChildSwitchCannotLeakWallet() throws {
    let store = ShieldPresentationStore(service: "com.safini.qa.shield.\(UUID().uuidString)")
    defer { store.clear() }
    store.savePolicy(["child_id": "qa-a", "apps": [["app_slug": "qa-game"]],
      "token_slugs": ["native-only-key": "qa-game"]])
    XCTAssertTrue(store.saveContent(childId: "qa-a", balance: 35, tasks: [], offers: []))
    store.endSession()
    XCTAssertNil(store.content(childId: "qa-a"))
    XCTAssertEqual(store.read("policy")?["child_id"] as? String, "qa-a")
    XCTAssertTrue(store.saveContent(childId: "qa-a", balance: 35, tasks: [], offers: []))
    store.savePolicy(["child_id": "qa-b", "apps": [], "token_slugs": [:]])
    XCTAssertNil(store.content(childId: "qa-a"))
    XCTAssertNil(store.app(forTokenKey: "native-only-key"))
  }

  func testShieldPresentationExpiresOffersBeforeLastSyncedBalance() throws {
    var now = Date(timeIntervalSince1970: 1_000)
    let store = ShieldPresentationStore(service: "com.safini.qa.shield.\(UUID().uuidString)", now: { now })
    defer { store.clear() }
    store.savePolicy(["child_id": "qa-a", "apps": [["app_slug": "qa-game"]], "token_slugs": [:]])
    XCTAssertTrue(store.saveContent(childId: "qa-a", balance: 35,
      tasks: [["id": "qa-task", "title": "Read", "coins": 5]],
      offers: [["app_slug": "qa-game", "can_redeem": true, "redeem_coin_cost": 20, "redeem_reward_minutes": 15]]))
    XCTAssertEqual(store.app(childId: "qa-a", slug: "qa-game")?["redeem_coin_cost"] as? Int, 20)
    now = now.addingTimeInterval(301)
    let stale = try XCTUnwrap(store.app(childId: "qa-a", slug: "qa-game"))
    XCTAssertEqual(stale["balance"] as? Int, 35)
    XCTAssertNil(stale["tasks"])
    XCTAssertNil(stale["redeem_coin_cost"])
    now = now.addingTimeInterval(86_400)
    XCTAssertNil(store.app(childId: "qa-a", slug: "qa-game")?["balance"])
  }

  func testShieldButtonsNavigateWithoutGrantingAccess() {
    if #available(iOS 26.5, *) {
      XCTAssertEqual(ShieldActionExtension.response(to: .primaryButtonPressed), .openParentalControlsApp)
    } else {
      XCTAssertEqual(ShieldActionExtension.response(to: .primaryButtonPressed), .close)
    }
    XCTAssertEqual(ShieldActionExtension.response(to: .secondaryButtonPressed), .close)
  }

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
      if name == "ShieldConfiguration" {
        XCTAssertNotNil(UIImage(contentsOfFile: bundle.bundlePath + "/shield-mascot.png"))
        for language in ["en", "ru", "uz", "ky", "kk"] {
          let locale = try XCTUnwrap(Bundle(path: bundle.bundlePath + "/\(language).lproj"))
          for key in ["shield.title", "shield.body", "shield.close", "shield.open", "shield.app", "shield.website"] {
            XCTAssertNotEqual(locale.localizedString(forKey: key, value: nil, table: nil), key)
          }
        }
      }
    }
    let report = try XCTUnwrap(Bundle(url: app.bundleURL.appendingPathComponent("Extensions/ScreenTimeReport.appex")))
    XCTAssertEqual(report.bundleIdentifier, "com.safini.app.ScreenTimeReport")
  }

}
