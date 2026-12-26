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
  /// Time windows rest every app from their own store, so a window that ends
  /// never lifts a parent's per-app shield and the reverse.
  static let windowStore = ManagedSettingsStore(named: .init("safini.windows"))
  static func isWindow(_ activity: DeviceActivityName) -> Bool {
    activity.rawValue.hasPrefix("safini.window.")
  }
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
  /// Phone, Messages and Settings, known only after an app inventory.
  var alwaysAllowed: Set<ApplicationToken> {
    get { defaults.data(forKey: "alwaysAllowed").flatMap { try? JSONDecoder().decode(FamilyActivitySelection.self, from: $0) }?.applicationTokens ?? [] }
    set {
      var selection = FamilyActivitySelection()
      selection.applicationTokens = newValue
      defaults.set(try? JSONEncoder().encode(selection), forKey: "alwaysAllowed")
    }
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
  /// Off until the child agrees to share app time with a parent (SAF-363).
  var usageTracking: Bool {
    get { defaults.bool(forKey: "usageTracking") }
    set { defaults.set(newValue, forKey: "usageTracking") }
  }
  /// Minutes used today per linked app and in total, from the thresholds the
  /// monitor recorded. Slugs only: no Apple tokens or report data.
  func usageEstimate(at now: Date = Date()) -> [String: Any]? {
    guard usageTracking, let policy else { return nil }
    let mapped = selections
    let linked = policy.apps.filter { mapped[$0.app_slug]?.applicationTokens.isEmpty == false }
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = policy.timeZone
    let day = calendar.dateComponents([.year, .month, .day], from: now)
    return [
      "child_id": policy.child_id,
      "usage_date": String(format: "%04d-%02d-%02d", day.year!, day.month!, day.day!),
      "family_timezone": policy.family_timezone,
      "step_minutes": policy.usageStep(tracked: linked.count),
      "total_minutes": thresholds.highest("@global", at: now),
      "apps": linked.map { ["app_slug": $0.app_slug, "used_minutes": thresholds.highest($0.app_slug, at: now)] },
    ]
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
    Self.managed.shield.applications = blocked.isEmpty ? nil : blocked
    Self.managed.shield.applicationCategories = nil
    let resting = policy.activeWindow(at: now) != nil
    Self.windowStore.shield.applicationCategories = resting ? .all(except: alwaysAllowed) : nil
    defaults.set(!blocked.isEmpty || resting, forKey: "shieldActive")
  }
  /// The schedules only wake the monitor; `refreshShields` decides from the
  /// policy whether a window is on, so overlaps and weekdays need no state.
  /// Nothing is sent to the system agent while no window was ever registered.
  func installWindowMonitoring() {
    let schedules = policy?.windowSchedules ?? []
    let zone = policy?.timeZone ?? .gmt
    let wanted = schedules.isEmpty ? [] : schedules.map(\.name) + [zone.identifier]
    let registered = defaults.stringArray(forKey: "windowActivities") ?? []
    guard wanted != registered else { return }
    let center = DeviceActivityCenter()
    center.stopMonitoring(registered.dropLast().map { DeviceActivityName($0) })
    for schedule in schedules {
      var start = DateComponents(hour: schedule.start / 60, minute: schedule.start % 60, second: 0)
      var end = DateComponents(hour: schedule.end / 60, minute: schedule.end % 60, second: 0)
      start.timeZone = zone
      end.timeZone = zone
      // A window Apple refuses to schedule still rests apps whenever Safini refreshes.
      try? center.startMonitoring(DeviceActivityName(schedule.name),
        during: DeviceActivitySchedule(intervalStart: start, intervalEnd: end, repeats: true))
    }
    defaults.set(wanted, forKey: "windowActivities")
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
    if usageTracking {
      let linked = policy.apps.filter { mapped[$0.app_slug]?.applicationTokens.isEmpty == false }
      let step = policy.usageStep(tracked: linked.count)
      for rule in linked {
        for minutes in policy.usageLadder(rule, step: step, at: Date()) {
          add(rule.app_slug, minutes, mapped[rule.app_slug]?.applicationTokens ?? [])
        }
      }
      for minutes in policy.usageLadder(nil, step: step, at: Date()) { add("@global", minutes, allApplications) }
    }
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
    if let registered = defaults.stringArray(forKey: "windowActivities"), !registered.isEmpty {
      DeviceActivityCenter().stopMonitoring(registered.dropLast().map { DeviceActivityName($0) })
      Self.windowStore.clearAllSettings()
    }
    defaults.removePersistentDomain(forName: Self.group)
  }
}
