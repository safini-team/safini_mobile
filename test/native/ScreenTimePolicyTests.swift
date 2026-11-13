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

  /// The window math against the fixture the API and Android tests use.
  func testEveryWindowFixtureCaseMatchesTheApi() throws {
    let url = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
      .deletingLastPathComponent().appendingPathComponent("fixtures/fini_windows.json")
    let fixture = try JSONSerialization.jsonObject(with: Data(contentsOf: url)) as! [String: Any]
    let named = (fixture["windows"] as! [String: [String: Any]]).mapValues {
      ScreenTimePolicy.Window(intent: nil, start: $0["start"] as! String, end: $0["end"] as! String,
        days: $0["days"] as? Int)
    }
    let zone = TimeZone(identifier: "Asia/Tashkent")!
    let parse = DateFormatter()
    parse.locale = Locale(identifier: "en_US_POSIX")
    parse.timeZone = zone
    parse.dateFormat = "yyyy-MM-dd'T'HH:mm"
    let clock = DateFormatter()
    clock.locale = parse.locale
    clock.timeZone = zone
    clock.dateFormat = "HH:mm"
    let cases = fixture["cases"] as! [[String: Any]]
    XCTAssertEqual(cases.count, 13)
    for item in cases {
      var p = ScreenTimePolicy(child_id: "child", family_timezone: zone.identifier,
        global_limit_minutes: nil, bonus_expires_at: "invalid", apps: [])
      p.windows = (item["on"] as! [String]).map { named[$0]! }
      let found = p.activeWindow(at: parse.date(from: item["at"] as! String)!).map { clock.string(from: $0.end) }
      XCTAssertEqual(found, item["until"] as? String, item["name"] as! String)
    }
  }

  func testWindowsAreOptionalAndScheduledOncePerDistinctInterval() throws {
    let old = try JSONDecoder().decode(ScreenTimePolicy.self, from: Data("""
      {"child_id":"c","family_timezone":"UTC","global_limit_minutes":null,"bonus_expires_at":"x","apps":[]}
      """.utf8))
    XCTAssertNil(old.windows)
    XCTAssertEqual(old.windowSchedules, [])
    XCTAssertNil(old.activeWindow(at: Date()))
    let p = try JSONDecoder().decode(ScreenTimePolicy.self, from: Data("""
      {"child_id":"c","family_timezone":"UTC","global_limit_minutes":null,"bonus_expires_at":"x","apps":[],
       "windows":[{"goal_id":"1","intent":"bedtime","start":"22:00","end":"07:00","days":127},
                  {"goal_id":"2","intent":"bedtime","start":"22:00","end":"07:00","days":16},
                  {"goal_id":"3","intent":"school","start":"08:00","end":"14:00","days":31},
                  {"goal_id":"4","intent":null,"start":"12:00","end":"12:10","days":127},
                  {"goal_id":"5","intent":null,"start":"25:00","end":"07:00","days":127}]}
      """.utf8))
    XCTAssertEqual(p.windowSchedules.map(\.name), ["safini.window.480-840", "safini.window.1320-420"])
  }

  func testUsageLadderStopsAtTheAllowanceAndWidensWithMoreApps() {
    let p = policy(base: 40, bonus: 0)
    let now = Date(timeIntervalSince1970: 0)
    XCTAssertEqual(p.usageStep(tracked: 6), 15)
    XCTAssertEqual(p.usageStep(tracked: 7), 30)
    XCTAssertEqual(p.usageStep(tracked: 40), 60)
    XCTAssertEqual(p.usageLadder(p.apps[0], step: 15, at: now), [15, 30])
    XCTAssertEqual(p.usageLadder(nil, step: 30, at: now), [30, 60, 90])
    XCTAssertEqual(policy(base: 10, bonus: 0).usageLadder(policy(base: 10, bonus: 0).apps[0], step: 15, at: now), [])
    let open = ScreenTimePolicy(child_id: "c", family_timezone: "UTC", global_limit_minutes: nil,
      bonus_expires_at: "invalid", apps: [
        .init(app_slug: "blocked", display_name: "B", is_blocked: true, is_limited: false,
              daily_limit_minutes: 0, bonus_minutes: 0)])
    XCTAssertEqual(open.usageLadder(open.apps[0], step: 60, at: now), [])
    XCTAssertEqual(open.usageLadder(nil, step: 60, at: now), [60, 120, 180, 240])
  }

  func testHighestRecordedThresholdIsTodaysUsage() {
    let suite = "safini.native-test.\(UUID().uuidString)"
    let defaults = UserDefaults(suiteName: suite)!
    defer { defaults.removePersistentDomain(forName: suite) }
    let now = ISO8601DateFormatter().date(from: "2026-09-14T10:00:00Z")!
    let state = ScreenTimeThresholdState(defaults: defaults, timeZone: .gmt)
    XCTAssertEqual(state.highest("roblox", at: now), 0)
    state.record("roblox", minutes: 30, at: now)
    state.record("roblox", minutes: 15, at: now)
    XCTAssertEqual(state.highest("roblox", at: now), 30)
    XCTAssertEqual(state.highest("roblox", at: now.addingTimeInterval(86400)), 0)
  }
}
