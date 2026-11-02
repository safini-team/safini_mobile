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
    let mapped = mappedTokens
    return requiredAppSlugs.reduce(into: []) {
      $0.formUnion(mapped[$1] ?? [])
    }
  }

  static let learnedPrefix = "learned."
  struct LearnedApp: Codable {
    let name: String
    let token: ApplicationToken
  }
  /// Apps the shield has met, by bundle id. Apple gives out an app's token only
  /// through its picker or a shield, so Safini learns each app the first time
  /// the kid opens it. One key per app: the extensions write concurrently.
  var learned: [String: LearnedApp] {
    defaults.dictionaryRepresentation().reduce(into: [:]) { result, entry in
      guard entry.key.hasPrefix(Self.learnedPrefix), let data = entry.value as? Data,
            let app = try? JSONDecoder().decode(LearnedApp.self, from: data) else { return }
      result[String(entry.key.dropFirst(Self.learnedPrefix.count))] = app
    }
  }
  /// Returns true when the app was new.
  @discardableResult
  func learn(bundle: String, name: String?, token: ApplicationToken) -> Bool {
    let key = Self.learnedPrefix + bundle
    let isNew = defaults.data(forKey: key) == nil
    let app = LearnedApp(name: String((name?.isEmpty == false ? name! : bundle).prefix(255)), token: token)
    defaults.set(try? JSONEncoder().encode(app), forKey: key)
    return isNew
  }
  /// Picker or EU-inventory tokens first, else the token learned for the
  /// rule's bundle id.
  var mappedTokens: [String: Set<ApplicationToken>] {
    guard let policy else { return [:] }
    let picked = selections
    let learnedApps = learned
    return policy.apps.reduce(into: [:]) { result, rule in
      if let tokens = picked[rule.app_slug]?.applicationTokens, !tokens.isEmpty {
        result[rule.app_slug] = tokens
      } else if let bundle = rule.ios_bundle_id, let app = learnedApps[bundle] {
        result[rule.app_slug] = [app.token]
      }
    }
  }
  /// Learning shields every app the kid has not opened since Safini was
  /// allowed. The first open shows Safini's shield once, which hands over the
  /// app's token, and the app is never shielded for that again. Not needed
  /// where Apple's full app list already gave every token (EU).
  var learningEnabled: Bool { policy != nil && !inventoryAvailable }
  private var thresholds: ScreenTimeThresholdState {
    ScreenTimeThresholdState(defaults: defaults, timeZone: policy?.timeZone ?? .gmt)
  }
  func reached(_ scope: String, minutes: Int, at date: Date = Date()) -> Bool {
    thresholds.reached(scope, minutes: minutes, at: date)
  }
  /// Threshold keys are per day; keep today's and yesterday's only.
  func pruneThresholds(at date: Date = Date()) {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = policy?.timeZone ?? .gmt
    let keep = [date, date.addingTimeInterval(-86_400)].map { day -> String in
      let parts = calendar.dateComponents([.year, .month, .day], from: day)
      return "threshold.\(parts.year!)-\(parts.month!)-\(parts.day!)."
    }
    for key in defaults.dictionaryRepresentation().keys
    where key.hasPrefix("threshold.") && !keep.contains(where: key.hasPrefix) {
      defaults.removeObject(forKey: key)
    }
  }
  /// Usage thresholds only feed the parent's list; they never change shields.
  func recordUsage(_ event: DeviceActivityEvent.Name) {
    guard let decoded = Self.decodeEvent(event) else { return }
    thresholds.record(decoded.0, minutes: decoded.1, at: Date())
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
    let mapped = mappedTokens
    let blockedSlugs = policy.blockedSlugs(at: now) { reached($0, minutes: $1, at: now) }
    var blocked = Set<ApplicationToken>()
    var byBundle = Set<Application>()
    for rule in policy.apps where blockedSlugs.contains(rule.app_slug) {
      if let tokens = mapped[rule.app_slug], !tokens.isEmpty {
        blocked.formUnion(tokens)
      } else if let bundle = rule.ios_bundle_id, !bundle.isEmpty {
        // No token yet: block by bundle id, like Android blocks a package.
        byBundle.insert(Application(bundleIdentifier: bundle))
      }
    }
    Self.managed.shield.applications = blocked.isEmpty ? nil : blocked
    // Known apps stay out of the learning shield; blocked ones are shielded above.
    Self.managed.shield.applicationCategories = learningEnabled
      ? .all(except: Set(learned.values.map(\.token))) : nil
    Self.managed.application.blockedApplications = byBundle.isEmpty ? nil : byBundle
    defaults.set(!blocked.isEmpty || !byBundle.isEmpty, forKey: "shieldActive")
  }
  func installMonitoring() throws {
    guard let policy else { return }
    guard !allApplications.isEmpty else {
      clearMonitoringForSavedSelections()
      refreshShields()
      return
    }
    let mapped = mappedTokens
    var events: [DeviceActivityEvent.Name: DeviceActivityEvent] = [:]
    func add(_ scope: String, _ minutes: Int, _ tokens: Set<ApplicationToken>) {
      guard minutes > 0, minutes < 1440, !tokens.isEmpty else { return }
      events[Self.event(scope, minutes: minutes)] = DeviceActivityEvent(
        applications: tokens, threshold: DateComponents(minute: minutes), includesPastActivity: true)
    }
    for rule in policy.apps where rule.is_limited {
      let tokens = mapped[rule.app_slug] ?? []
      for minutes in policy.thresholds(rule, at: Date()) { add(rule.app_slug, minutes, tokens) }
    }
    if let limit = policy.global_limit_minutes { add("@global", limit, allApplications) }
    var start = DateComponents(hour: 0, minute: 0, second: 0)
    var end = DateComponents(hour: 23, minute: 59, second: 59)
    start.timeZone = policy.timeZone
    end.timeZone = policy.timeZone
    try DeviceActivityCenter().startMonitoring(Self.activity,
      during: DeviceActivitySchedule(intervalStart: start, intervalEnd: end, repeats: true), events: events)
    defaults.set(true, forKey: "monitorInstalled")
    defaults.set(monitoredFingerprint, forKey: "monitoredFingerprint")
    refreshShields()
  }
  /// Validates and installs a policy from the API: shields, bundle blocks and
  /// the minute monitor. The app, the sync push and the monitor all use this.
  /// [isMonitoring] is nil when Screen Time did not answer in time.
  func configure(_ data: Data, authorized: Bool, isMonitoring: () -> Bool?) throws {
    let incoming = try JSONDecoder().decode(ScreenTimePolicy.self, from: data)
    guard incoming.apps.count <= 50,
          Set(incoming.apps.map(\.app_slug)).count == incoming.apps.count,
          incoming.apps.allSatisfy({ !$0.app_slug.isEmpty && $0.daily_limit_minutes >= 0 && $0.bonus_minutes >= 0 }),
          incoming.global_limit_minutes.map({ $0 >= 0 && $0 <= 1440 }) ?? true,
          TimeZone(identifier: incoming.family_timezone) != nil else {
      throw NSError(domain: "Safini", code: 1, userInfo: [NSLocalizedDescriptionKey: "Invalid Screen Time policy."])
    }
    if let previous = policy, previous.child_id != incoming.child_id {
      guard !authorized else {
        throw NSError(domain: "Safini", code: 2, userInfo: [NSLocalizedDescriptionKey: "Revoke Safini's Screen Time access in Settings before changing the Safini child account on this device."])
      }
      resetAfterRevocation()
    }
    let previous = policy
    let previousSelections = selections
    var mapped = previousSelections
    if authorized && inventoryAvailable && inventoryChildId == incoming.child_id {
      for rule in incoming.apps {
        if let selection = inventorySelections[rule.app_slug] { mapped[rule.app_slug] = selection }
      }
    }
    let mappingsChanged = mapped.contains { key, value in
      previousSelections[key]?.applicationTokens != value.applicationTokens
    }
    selections = mapped
    policy = incoming
    guard authorized else { return }
    pruneThresholds()
    installSyncSchedule()
    installUsageMonitoring()
    if allApplications.isEmpty {
      // Retained selections still need cleanup when their rules are disabled.
      clearMonitoringForSavedSelections()
      // Apps blocked by bundle id need no selection.
      refreshShields()
      return
    }
    // No answer means the agent is stuck; reinstalling would block on it too.
    if previous != incoming || mappingsChanged || !monitorIsCurrent || isMonitoring() == false {
      do { try installMonitoring() }
      catch { policy = previous; selections = previousSelections; throw error }
    } else { refreshShields() }
  }

  /// Hours of the day (family time) when the monitor wakes to fetch the
  /// policy, in case a silent push never arrived (iOS drops them for an app the
  /// kid swiped away). With the daily activity that stays under Apple's limit.
  static let syncHours = Array(stride(from: 1, to: 24, by: 2))
  static func syncActivity(_ hour: Int) -> DeviceActivityName { .init("safini.sync.\(hour)") }
  func installSyncSchedule() {
    guard let policy, defaults.string(forKey: "syncSchedule") != policy.family_timezone,
          PolicySync.token(self) != nil else { return }
    let center = DeviceActivityCenter()
    for hour in Self.syncHours {
      var start = DateComponents(hour: hour, minute: 0)
      var end = DateComponents(hour: hour, minute: 15)
      start.timeZone = policy.timeZone
      end.timeZone = policy.timeZone
      do {
        try center.startMonitoring(Self.syncActivity(hour),
          during: DeviceActivitySchedule(intervalStart: start, intervalEnd: end, repeats: true))
      } catch {
        NSLog("SafiniScreenTime sync schedule failed: %@", "\(error)")
        return
      }
    }
    defaults.set(policy.family_timezone, forKey: "syncSchedule")
  }

  /// Which rules had tokens at the last install; a newly learned app changes it.
  var monitoredFingerprint: String { mappedTokens.keys.sorted().joined(separator: ",") }
  var monitorIsCurrent: Bool {
    defaults.bool(forKey: "monitorInstalled")
      && defaults.string(forKey: "monitoredFingerprint") == monitoredFingerprint
  }
  static let usageActivity = DeviceActivityName("safini.usage")
  static let usagePrefix = "u:"
  /// Minutes the parent sees, as lower bounds: Apple reports usage only as
  /// thresholds crossed, so finer steps early and coarser ones later.
  static let usageSteps = Array(stride(from: 5, through: 60, by: 5))
    + Array(stride(from: 75, through: 180, by: 15)) + Array(stride(from: 210, through: 480, by: 30))
  static let alwaysAllowedBundles: Set<String> = [
    "com.apple.mobilephone", "com.apple.MobileSMS", "com.apple.Preferences", "com.safini.app",
  ]
  private var usageApps: [(String, LearnedApp)] {
    learned.filter { !Self.alwaysAllowedBundles.contains($0.key) }.sorted { $0.key < $1.key }
  }
  /// Counts minutes per learned app for the parent's usage list. Its own
  /// activity, so if Apple refuses this many events the limits still hold.
  func installUsageMonitoring() {
    guard let policy else { return }
    let apps = usageApps
    let fingerprint = apps.map(\.0).joined(separator: ",") + "|" + policy.family_timezone
    guard !apps.isEmpty, defaults.string(forKey: "usageFingerprint") != fingerprint else { return }
    var start = DateComponents(hour: 0, minute: 0, second: 0)
    var end = DateComponents(hour: 23, minute: 59, second: 59)
    start.timeZone = policy.timeZone
    end.timeZone = policy.timeZone
    var cap = 20
    while cap > 0 {
      var events: [DeviceActivityEvent.Name: DeviceActivityEvent] = [:]
      for (bundle, app) in apps.prefix(cap) {
        for minutes in Self.usageSteps {
          events[Self.event(Self.usagePrefix + bundle, minutes: minutes)] = DeviceActivityEvent(
            applications: [app.token], threshold: DateComponents(minute: minutes), includesPastActivity: true)
        }
      }
      do {
        try DeviceActivityCenter().startMonitoring(Self.usageActivity,
          during: DeviceActivitySchedule(intervalStart: start, intervalEnd: end, repeats: true), events: events)
        defaults.set(fingerprint, forKey: "usageFingerprint")
        return
      } catch {
        NSLog("SafiniScreenTime usage monitor refused %d apps: %@", cap, "\(error)")
        cap /= 2
      }
    }
  }
  /// Today's counted minutes per learned app, from the recorded thresholds.
  func usageToday(at date: Date = Date()) -> [[String: Any]] {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = policy?.timeZone ?? .gmt
    let day = calendar.dateComponents([.year, .month, .day], from: date)
    let prefix = "threshold.\(day.year!)-\(day.month!)-\(day.day!).\(Self.usagePrefix)"
    var minutes: [String: Int] = [:]
    for (key, value) in defaults.dictionaryRepresentation() where key.hasPrefix(prefix) && value as? Bool == true {
      let rest = key.dropFirst(prefix.count)
      guard let dot = rest.lastIndex(of: "."), let reached = Int(rest[rest.index(after: dot)...]) else { continue }
      let bundle = String(rest[..<dot])
      minutes[bundle] = max(minutes[bundle] ?? 0, reached)
    }
    let names = learned
    return minutes.sorted { $0.key < $1.key }.map { bundle, used in
      ["bundle_identifier": bundle, "app_name": names[bundle]?.name ?? bundle, "used_minutes": used]
    }
  }

  /// After the shield met a new app: drop its learning shield and, when a
  /// parent limit waits for this app, start counting its minutes.
  func applyLearned(bundle: String) {
    installUsageMonitoring()
    let waiting = policy?.apps.contains {
      $0.ios_bundle_id == bundle && requiredAppSlugs.contains($0.app_slug)
    } ?? false
    if waiting {
      do { try installMonitoring(); return } catch {
        NSLog("SafiniScreenTime learned app monitoring failed: %@", "\(error)")
      }
    }
    refreshShields()
  }
  /// Before the first selection, this policy has never installed a monitor.
  /// Even stopMonitoring uses synchronous XPC, so avoid contacting an unhealthy
  /// system agent during initial authorization or unmapped policy setup.
  func clearMonitoringForSavedSelections() {
    guard !selections.isEmpty || defaults.bool(forKey: "monitorInstalled") else { return }
    defaults.set(false, forKey: "monitorInstalled")
    DeviceActivityCenter().stopMonitoring([Self.activity])
    Self.managed.clearAllSettings()
  }
  func resetAfterRevocation() {
    clearMonitoringForSavedSelections()
    if defaults.string(forKey: "usageFingerprint") != nil {
      DeviceActivityCenter().stopMonitoring([Self.usageActivity])
    }
    if defaults.string(forKey: "syncSchedule") != nil {
      DeviceActivityCenter().stopMonitoring(Self.syncHours.map(Self.syncActivity))
    }
    defaults.removePersistentDomain(forName: Self.group)
  }
}

/// Fetches this child's policy with the phone's read-only sync token and
/// applies it, so a parent's change lands while Safini is closed: from a
/// silent push in the app, or from the monitor on its schedule.
enum PolicySync {
  static func token(_ store: ScreenTimeStore) -> String? { store.defaults.string(forKey: "sync.token") }

  static func configure(baseURL: String, token: String) {
    let defaults = ScreenTimeStore().defaults
    defaults.set(baseURL.hasSuffix("/") ? String(baseURL.dropLast()) : baseURL, forKey: "sync.baseURL")
    defaults.set(token, forKey: "sync.token")
    if authorized { ScreenTimeStore().installSyncSchedule() }
  }

  static var authorized: Bool {
    AuthorizationCenter.shared.authorizationStatus.rawValue >= AuthorizationStatus.approved.rawValue
  }

  /// Calls back with true when a policy was applied. Never throws.
  static func fetchAndApply(isMonitoring: @escaping () -> Bool?, completion: @escaping (Bool) -> Void) {
    let store = ScreenTimeStore()
    guard let token = token(store), let base = store.defaults.string(forKey: "sync.baseURL"),
          let url = URL(string: base + "/v1/screen-time-policy/sync") else { completion(false); return }
    var request = URLRequest(url: url, timeoutInterval: 20)
    request.setValue(token, forHTTPHeaderField: "X-Safini-Sync-Token")
    URLSession.shared.dataTask(with: request) { data, response, error in
      let status = (response as? HTTPURLResponse)?.statusCode ?? 0
      if status == 403 {
        // Replaced or unpaired: the app issues a new token on its next sync.
        store.defaults.removeObject(forKey: "sync.token")
      }
      guard status == 200, let data else {
        NSLog("SafiniScreenTime sync fetch failed status=%d %@", status, "\(String(describing: error))")
        completion(false); return
      }
      do {
        try store.configure(data, authorized: authorized, isMonitoring: isMonitoring)
        store.defaults.set(Date().timeIntervalSince1970, forKey: "sync.appliedAt")
        completion(true)
      } catch {
        NSLog("SafiniScreenTime sync apply failed: %@", "\(error)")
        completion(false)
      }
    }.resume()
  }

  /// Sends today's counted minutes; at most every five minutes unless [force].
  static func uploadUsage(force: Bool = false, completion: @escaping (Bool) -> Void) {
    let store = ScreenTimeStore()
    let last = store.defaults.double(forKey: "sync.usageAt")
    guard let token = token(store), let base = store.defaults.string(forKey: "sync.baseURL"),
          let policy = store.policy, force || Date().timeIntervalSince1970 - last > 300,
          let url = URL(string: base + "/v1/screen-time-policy/sync/usage") else { completion(false); return }
    let formatter = DateFormatter()
    formatter.calendar = Calendar(identifier: .gregorian)
    formatter.locale = Locale(identifier: "en_US_POSIX")
    formatter.timeZone = policy.timeZone
    formatter.dateFormat = "yyyy-MM-dd"
    let body: [String: Any] = ["usage_date": formatter.string(from: Date()), "apps": store.usageToday()]
    var request = URLRequest(url: url, timeoutInterval: 20)
    request.httpMethod = "PUT"
    request.setValue(token, forHTTPHeaderField: "X-Safini-Sync-Token")
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")
    request.httpBody = try? JSONSerialization.data(withJSONObject: body)
    store.defaults.set(Date().timeIntervalSince1970, forKey: "sync.usageAt")
    URLSession.shared.dataTask(with: request) { _, response, _ in
      completion((response as? HTTPURLResponse)?.statusCode == 200)
    }.resume()
  }

  static func uploadUsageWaiting(force: Bool = false, timeout: TimeInterval = 20) {
    let done = DispatchSemaphore(value: 0)
    uploadUsage(force: force) { _ in done.signal() }
    _ = done.wait(timeout: .now() + timeout)
  }

  /// For extensions, which end when their callback returns.
  static func fetchAndApplyWaiting(timeout: TimeInterval = 25) {
    let done = DispatchSemaphore(value: 0)
    fetchAndApply(isMonitoring: {
      DeviceActivityCenter().activities.contains(ScreenTimeStore.activity)
    }) { _ in done.signal() }
    _ = done.wait(timeout: .now() + timeout)
  }
}
