import Foundation
import XCTest
@testable import SafiniScreenTimePolicy

final class ScreenTimePolicyTests: XCTestCase {
  func testOnlyACompleteInventoryCanExcludeUninstalledRulesFromSetup() {
    let p = policy()
    XCTAssertEqual(p.requiredAppSlugs(installedSlugs: nil), ["roblox"])
    XCTAssertEqual(p.requiredAppSlugs(installedSlugs: []), [])
    XCTAssertEqual(p.requiredAppSlugs(installedSlugs: ["roblox", "ios:com.example.game"]), ["roblox"])
  }
  func policy(base: Int = 30, bonus: Int = 15, limited: Bool = true) -> ScreenTimePolicy {
    ScreenTimePolicy(child_id: "child", family_timezone: "Asia/Bishkek", global_limit_minutes: 90,
      bonus_expires_at: "2026-09-14T18:00:00+00:00", apps: [
        .init(app_slug: "roblox", display_name: "Roblox", is_blocked: false,
              is_limited: limited, daily_limit_minutes: base, bonus_minutes: bonus)
      ])
  }
  func testBlockedAppWithBundleIdNeedsNoPickerToken() {
    let p = ScreenTimePolicy(child_id: "child", family_timezone: "Asia/Bishkek", global_limit_minutes: nil,
      bonus_expires_at: "2026-09-14T18:00:00+00:00", apps: [
        .init(app_slug: "safari", display_name: "Safari", is_blocked: true, is_limited: false,
              daily_limit_minutes: 60, bonus_minutes: 0, ios_bundle_id: "com.apple.mobilesafari"),
        .init(app_slug: "ios:unknown", display_name: "Unknown", is_blocked: true, is_limited: false,
              daily_limit_minutes: 60, bonus_minutes: 0),
      ])
    XCTAssertEqual(p.requiredAppSlugs, ["ios:unknown"])
    // Older policies without the field still decode.
    let old = #"{"app_slug":"x","display_name":"X","is_blocked":true,"is_limited":false,"daily_limit_minutes":1,"bonus_minutes":0}"#
    XCTAssertNil(try JSONDecoder().decode(ScreenTimePolicy.Rule.self, from: Data(old.utf8)).ios_bundle_id)
  }
  func testEarnedMinutesExpireAtFamilyMidnightWithoutNetwork() {
    let p = policy()
    let midnight = ISO8601DateFormatter().date(from: p.bonus_expires_at)!
    XCTAssertEqual(p.allowance(p.apps[0], at: midnight.addingTimeInterval(-1)), 45)
    XCTAssertEqual(p.allowance(p.apps[0], at: midnight), 30)
    XCTAssertEqual(p.allowance(p.apps[0], at: midnight.addingTimeInterval(86400)), 30)
  }
  func testZeroLimitRequiresEarnedTime() {
    let p = policy(base: 0)
    let midnight = ISO8601DateFormatter().date(from: p.bonus_expires_at)!
    XCTAssertEqual(p.allowance(p.apps[0], at: midnight.addingTimeInterval(-1)), 15)
    XCTAssertEqual(p.allowance(p.apps[0], at: midnight), 0)
  }
  func testUncappedAppDoesNotBecomeCappedByBonusExpiry() {
    let p = policy(limited: false)
    XCTAssertNil(p.allowance(p.apps[0], at: Date()))
  }
  func testMalformedExpiryDoesNotGrantExtraTime() {
    let p = ScreenTimePolicy(child_id: "child", family_timezone: "UTC", global_limit_minutes: nil,
      bonus_expires_at: "invalid", apps: policy().apps)
    XCTAssertEqual(p.allowance(p.apps[0], at: Date()), 30)
  }

  func testBaseAndBonusEventsRemainArmedForOfflineTomorrow() {
    let p = policy()
    let midnight = ISO8601DateFormatter().date(from: p.bonus_expires_at)!
    XCTAssertEqual(p.thresholds(p.apps[0], at: midnight.addingTimeInterval(-1)), [30, 45])
    XCTAssertEqual(p.thresholds(p.apps[0], at: midnight), [30])
    XCTAssertEqual(policy(base: 0).thresholds(policy(base: 0).apps[0], at: midnight), [])
  }

  func testManualAndGlobalBlocksOverrideEarnedTime() {
    let p = policy()
    let now = ISO8601DateFormatter().date(from: p.bonus_expires_at)!.addingTimeInterval(-1)
    XCTAssertEqual(p.blockedSlugs(at: now) { _, _ in false }, [])
    XCTAssertEqual(p.blockedSlugs(at: now) { scope, _ in scope == "@global" }, ["roblox"])
    let blocked = ScreenTimePolicy(child_id: p.child_id, family_timezone: p.family_timezone,
      global_limit_minutes: nil, bonus_expires_at: p.bonus_expires_at,
      apps: [.init(app_slug: "roblox", display_name: "Roblox", is_blocked: true,
        is_limited: false, daily_limit_minutes: 30, bonus_minutes: 15)])
    XCTAssertEqual(blocked.blockedSlugs(at: now) { _, _ in false }, ["roblox"])
  }

  func testRedemptionUnlocksOnlyUntilExtendedThreshold() {
    let p = policy()
    let now = ISO8601DateFormatter().date(from: p.bonus_expires_at)!.addingTimeInterval(-1)
    XCTAssertEqual(p.blockedSlugs(at: now) { scope, minutes in scope == "roblox" && minutes <= 30 }, [])
    XCTAssertEqual(p.blockedSlugs(at: now) { scope, minutes in scope == "roblox" && minutes <= 45 }, ["roblox"])
  }

  func testThresholdsSurviveRestartAndOutOfOrderCallbacksButResetAtFamilyMidnight() {
    let suite = "safini.native-test.\(UUID().uuidString)"
    let defaults = UserDefaults(suiteName: suite)!
    defer { defaults.removePersistentDomain(forName: suite) }
    let p = policy()
    let midnight = ISO8601DateFormatter().date(from: p.bonus_expires_at)!
    let now = midnight.addingTimeInterval(-1)
    let state = ScreenTimeThresholdState(defaults: defaults, timeZone: p.timeZone)
    state.record("roblox", minutes: 45, at: now)
    state.record("roblox", minutes: 30, at: now)
    state.record("@global", minutes: 90, at: now)
    let restarted = ScreenTimeThresholdState(defaults: UserDefaults(suiteName: suite)!, timeZone: p.timeZone)
    XCTAssertTrue(restarted.reached("roblox", minutes: 45, at: now))
    XCTAssertFalse(restarted.reached("roblox", minutes: 46, at: now))
    XCTAssertTrue(restarted.reached("@global", minutes: 90, at: now))
    XCTAssertFalse(restarted.reached("roblox", minutes: 30, at: midnight))
    XCTAssertFalse(restarted.reached("@global", minutes: 90, at: midnight))
    let zero = policy(base: 0)
    XCTAssertEqual(zero.blockedSlugs(at: midnight) { _, _ in false }, ["roblox"])
  }

  func testUpgradePreservesExistingReachedThresholds() {
    let suite = "safini.native-test.\(UUID().uuidString)"
    let defaults = UserDefaults(suiteName: suite)!
    defer { defaults.removePersistentDomain(forName: suite) }
    let now = ISO8601DateFormatter().date(from: "2026-09-14T17:59:00Z")!
    defaults.set(["45": true], forKey: "threshold.2026-9-14.roblox")
    let state = ScreenTimeThresholdState(defaults: defaults, timeZone: policy().timeZone)
    XCTAssertTrue(state.reached("roblox", minutes: 45, at: now))
    XCTAssertFalse(state.reached("other-app", minutes: 30, at: now))
  }

  func testRemovingAllRulesReleasesShieldsEvenWithGlobalCapReached() {
    let p = ScreenTimePolicy(child_id: "child", family_timezone: "UTC", global_limit_minutes: 0,
      bonus_expires_at: "invalid", apps: [])
    XCTAssertEqual(p.blockedSlugs(at: Date()) { _, _ in true }, [])
  }

  func testInactiveRulesNeedNoMappingButAggregateCapsStillCoverThem() {
    let rules: [ScreenTimePolicy.Rule] = [
      .init(app_slug: "inactive", display_name: "Inactive", is_blocked: false,
        is_limited: false, daily_limit_minutes: 60, bonus_minutes: 0),
      .init(app_slug: "blocked", display_name: "Blocked", is_blocked: true,
        is_limited: false, daily_limit_minutes: 60, bonus_minutes: 0),
      .init(app_slug: "zero", display_name: "Zero", is_blocked: false,
        is_limited: true, daily_limit_minutes: 0, bonus_minutes: 0),
    ]
    func p(_ cap: Int?) -> ScreenTimePolicy {
      .init(child_id: "child", family_timezone: "UTC", global_limit_minutes: cap,
        bonus_expires_at: "invalid", apps: rules)
    }
    XCTAssertEqual(p(nil).requiredAppSlugs, ["blocked", "zero"])
    for cap in [0, 90, 1440] {
      XCTAssertEqual(p(cap).requiredAppSlugs, ["inactive", "blocked", "zero"])
    }
  }

  func testLargeBonusCannotOverflowOrExceedOneDay() {
    let p = policy(base: Int.max, bonus: Int.max)
    let now = ISO8601DateFormatter().date(from: p.bonus_expires_at)!.addingTimeInterval(-1)
    XCTAssertEqual(p.allowance(p.apps[0], at: now), 1440)
  }

  func testStuckCheckNeverBlocksTheCallerPastItsTimeout() {
    let check = BoundedCheck(label: "test")
    XCTAssertEqual(check.value(timeout: 1) { true }, true)
    let release = DispatchSemaphore(value: 0)
    let started = Date()
    XCTAssertEqual(check.value(timeout: 0.2) { release.wait(); return false }, true)
    // Still stuck: answered at once from the last value, no second call.
    XCTAssertEqual(check.value(timeout: 5) { XCTFail("ran while stuck"); return false }, true)
    XCTAssertLessThan(Date().timeIntervalSince(started), 1)
    release.signal()
    let fresh = expectation(description: "fresh")
    DispatchQueue.global().asyncAfter(deadline: .now() + 0.2) {
      XCTAssertEqual(check.value(timeout: 1) { false }, false)
      fresh.fulfill()
    }
    wait(for: [fresh], timeout: 2)
  }

  func testCheckThatNeverAnsweredIsNil() {
    let release = DispatchSemaphore(value: 0)
    XCTAssertNil(BoundedCheck(label: "test").value(timeout: 0.1) { release.wait(); return true })
    release.signal()
  }
}
