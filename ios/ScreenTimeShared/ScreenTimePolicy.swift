import Foundation
import FamilyControls
import ManagedSettings
import DeviceActivity

/// Configuration and threshold state only. DeviceActivityReport data never
/// enters this App Group or the Flutter/backend bridge.

final class ScreenTimeStore {
  static let group = "group.com.safini.app"
  static let activity = DeviceActivityName("safini.daily")
  static let managed = ManagedSettingsStore(named: .init("safini.rules"))
  let defaults: UserDefaults
  init() { defaults = UserDefaults(suiteName: Self.group)! }

  var policy: ScreenTimePolicy? {
    get { defaults.data(forKey: "policy").flatMap { try? JSONDecoder().decode(ScreenTimePolicy.self, from: $0) } }
    set { defaults.set(try? JSONEncoder().encode(newValue), forKey: "policy") }
  }
  var selections: [String: FamilyActivitySelection] {
    get { defaults.data(forKey: "selections").flatMap { try? JSONDecoder().decode([String: FamilyActivitySelection].self, from: $0) } ?? [:] }
    set { defaults.set(try? JSONEncoder().encode(newValue), forKey: "selections") }
  }
  var inventorySelections: [String: FamilyActivitySelection] {
    get { defaults.data(forKey: "inventorySelections").flatMap { try? JSONDecoder().decode([String: FamilyActivitySelection].self, from: $0) } ?? [:] }
    set { defaults.set(try? JSONEncoder().encode(newValue), forKey: "inventorySelections") }
  }
  var inventoryChildId: String? {
    get { defaults.string(forKey: "inventoryChildId") }
    set { defaults.set(newValue, forKey: "inventoryChildId") }
  }
  var inventoryAvailable: Bool {
    get { defaults.bool(forKey: "inventoryAvailable") && inventoryChildId == policy?.child_id }
    set { defaults.set(newValue, forKey: "inventoryAvailable") }
  }
  var requiredAppSlugs: Set<String> {
    policy?.requiredAppSlugs(installedSlugs: inventoryAvailable ? Set(inventorySelections.keys) : nil) ?? []
  }
  var allApplications: Set<ApplicationToken> {
    guard policy != nil else { return [] }
    let mapped = selections
    return requiredAppSlugs.reduce(into: []) {
      $0.formUnion(mapped[$1]?.applicationTokens ?? [])
    }
  }
  private var thresholds: ScreenTimeThresholdState {
    ScreenTimeThresholdState(defaults: defaults, timeZone: policy?.timeZone ?? .gmt)
  }
  func reached(_ scope: String, minutes: Int, at date: Date = Date()) -> Bool {
    thresholds.reached(scope, minutes: minutes, at: date)
  }
  func record(_ event: DeviceActivityEvent.Name) {
    guard let decoded = Self.decodeEvent(event) else { return }
    thresholds.record(decoded.0, minutes: decoded.1, at: Date())
    refreshShields()
  }
  static func event(_ scope: String, minutes: Int) -> DeviceActivityEvent.Name {
    .init("\(Data(scope.utf8).base64EncodedString())|\(minutes)")
  }
  static func decodeEvent(_ event: DeviceActivityEvent.Name) -> (String, Int)? {
    let parts = event.rawValue.split(separator: "|")
    guard parts.count == 2, let data = Data(base64Encoded: String(parts[0])),
          let scope = String(data: data, encoding: .utf8), let minutes = Int(parts[1]) else { return nil }
    return (scope, minutes)
  }
  func refreshShields(at now: Date = Date()) {
    guard let policy else { return }
    let mapped = selections
    let blockedSlugs = policy.blockedSlugs(at: now) { reached($0, minutes: $1, at: now) }
    var blocked = Set<ApplicationToken>()
    for rule in policy.apps {
      if blockedSlugs.contains(rule.app_slug) {
        blocked.formUnion(mapped[rule.app_slug]?.applicationTokens ?? [])
      }
    }
    // Publish before activating Apple's shield: its extension may be invoked
    // immediately by the setter and must already have the app context.
    publishShieldPresentation(policy: policy, mapped: mapped, at: now)
    Self.managed.shield.applications = blocked.isEmpty ? nil : blocked
    Self.managed.shield.applicationCategories = nil
    defaults.set(!blocked.isEmpty, forKey: "shieldActive")
  }

  private func publishShieldPresentation(policy: ScreenTimePolicy,
      mapped: [String: FamilyActivitySelection], at now: Date) {
    var tokenSlugs: [String: String] = [:]
    for rule in policy.apps {
      for token in mapped[rule.app_slug]?.applicationTokens ?? [] {
        if let data = try? JSONEncoder().encode(token) { tokenSlugs[data.base64EncodedString()] = rule.app_slug }
      }
    }
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = policy.timeZone
    guard let reset = calendar.date(byAdding: .day, value: 1, to: calendar.startOfDay(for: now)) else { return }
    let global = policy.globalBlocked { reached($0, minutes: $1, at: now) }
    let apps = policy.apps.map { rule -> [String: Any] in
      let allowance = policy.allowance(rule, at: now)
      return ["app_slug": rule.app_slug, "display_name": rule.display_name,
        "is_blocked": rule.is_blocked, "is_limited": rule.is_limited,
        "daily_limit_minutes": rule.daily_limit_minutes,
        "allowance_minutes": allowance as Any? ?? NSNull(),
        "limit_reached": allowance.map { $0 == 0 || reached(rule.app_slug, minutes: $0, at: now) } ?? false,
        "global_blocked": global]
    }
    ShieldPresentationStore.shared.savePolicy(["child_id": policy.child_id,
      "next_reset_at": ISO8601DateFormatter().string(from: reset),
      "apps": apps, "token_slugs": tokenSlugs])
    // Local health only; no tokens, wallet, or task content in diagnostics.
    defaults.set(ShieldPresentationStore.shared.read("policy")?["child_id"] as? String == policy.child_id,
      forKey: "shieldPresentationPolicyReady")
  }
  func installMonitoring() throws {
    guard let policy else { return }
    guard !allApplications.isEmpty else {
      clearMonitoringForSavedSelections()
      refreshShields()
      return
    }
    let mapped = selections
    var events: [DeviceActivityEvent.Name: DeviceActivityEvent] = [:]
    func add(_ scope: String, _ minutes: Int, _ tokens: Set<ApplicationToken>) {
      guard minutes > 0, minutes < 1440, !tokens.isEmpty else { return }
      events[Self.event(scope, minutes: minutes)] = DeviceActivityEvent(
        applications: tokens, threshold: DateComponents(minute: minutes), includesPastActivity: true)
    }
    for rule in policy.apps where rule.is_limited {
      let tokens = mapped[rule.app_slug]?.applicationTokens ?? []
      for minutes in policy.thresholds(rule, at: Date()) { add(rule.app_slug, minutes, tokens) }
    }
    if let limit = policy.global_limit_minutes { add("@global", limit, allApplications) }
    var start = DateComponents(hour: 0, minute: 0, second: 0)
    var end = DateComponents(hour: 23, minute: 59, second: 59)
    start.timeZone = policy.timeZone
    end.timeZone = policy.timeZone
    try DeviceActivityCenter().startMonitoring(Self.activity,
      during: DeviceActivitySchedule(intervalStart: start, intervalEnd: end, repeats: true), events: events)
    refreshShields()
  }
  /// Before the first selection, this policy has never installed a monitor.
  /// Even stopMonitoring uses synchronous XPC, so avoid contacting an unhealthy
  /// system agent during initial authorization or unmapped policy setup.
  func clearMonitoringForSavedSelections() {
    guard !selections.isEmpty else { return }
    DeviceActivityCenter().stopMonitoring([Self.activity])
    Self.managed.clearAllSettings()
  }
  func resetAfterRevocation() {
    clearMonitoringForSavedSelections()
    defaults.removePersistentDomain(forName: Self.group)
    ShieldPresentationStore.shared.clear()
  }
}
