import Foundation

struct ScreenTimePolicy: Codable, Equatable {
  struct Rule: Codable, Equatable {
    let app_slug: String
    let display_name: String
    let is_blocked: Bool
    let is_limited: Bool
    let daily_limit_minutes: Int
    let bonus_minutes: Int
    /// App Store bundle id when the server knows it. Lets the phone block
    /// the app itself, with no token from Apple's app picker.
    var ios_bundle_id: String? = nil
  }
  let child_id: String
  let family_timezone: String
  let global_limit_minutes: Int?
  let bonus_expires_at: String
  let apps: [Rule]

  // Retained price/rule metadata can be inactive. Only apps whose access can
  // currently be restricted need a token; an aggregate cap covers every rule.
  var requiredAppSlugs: Set<String> {
    // A blocked app with a bundle id is blocked by bundle id and needs no token.
    Set(apps.filter {
      global_limit_minutes != nil || $0.is_limited
        || ($0.is_blocked && ($0.ios_bundle_id ?? "").isEmpty)
    }.map(\.app_slug))
  }

  func requiredAppSlugs(installedSlugs: Set<String>?) -> Set<String> {
    installedSlugs.map { requiredAppSlugs.intersection($0) } ?? requiredAppSlugs
  }

  var timeZone: TimeZone { TimeZone(identifier: family_timezone) ?? .gmt }
  func bonusIsCurrent(at now: Date) -> Bool {
    let formatter = ISO8601DateFormatter()
    if let date = formatter.date(from: bonus_expires_at) { return date > now }
    formatter.formatOptions.insert(.withFractionalSeconds)
    return (formatter.date(from: bonus_expires_at) ?? .distantPast) > now
  }
  func allowance(_ rule: Rule, at now: Date) -> Int? {
    guard rule.is_limited else { return nil }
    return min(1440, min(1440, max(0, rule.daily_limit_minutes)) +
      (bonusIsCurrent(at: now) ? min(1440, max(0, rule.bonus_minutes)) : 0))
  }

  func thresholds(_ rule: Rule, at now: Date) -> Set<Int> {
    guard rule.is_limited else { return [] }
    // A repeating base event remains armed after today's bonus expires.
    return Set([rule.daily_limit_minutes, allowance(rule, at: now) ?? 0])
      .filter { $0 > 0 && $0 < 1440 }
  }

  func globalBlocked(reached: (String, Int) -> Bool) -> Bool {
    global_limit_minutes.map { $0 == 0 || reached("@global", $0) } ?? false
  }

  func blockedSlugs(at now: Date, reached: (String, Int) -> Bool) -> Set<String> {
    let global = globalBlocked(reached: reached)
    return Set(apps.filter { rule in
      global || rule.is_blocked ||
        (allowance(rule, at: now).map { $0 == 0 || reached(rule.app_slug, $0) } ?? false)
    }.map(\.app_slug))
  }
}

/// Each callback writes its own key. The app and extension must never replace
/// a shared dictionary: a delayed base callback could erase a bonus callback.
/// Date-scoped keys also preserve enforcement across process death and reboot.
struct ScreenTimeThresholdState {
  let defaults: UserDefaults
  let timeZone: TimeZone

  private func prefix(_ scope: String, at date: Date) -> String {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = timeZone
    let day = calendar.dateComponents([.year, .month, .day], from: date)
    return "threshold.\(day.year!)-\(day.month!)-\(day.day!).\(scope)"
  }

  func record(_ scope: String, minutes: Int, at date: Date) {
    defaults.set(true, forKey: "\(prefix(scope, at: date)).\(minutes)")
  }

  func reached(_ scope: String, minutes: Int, at date: Date) -> Bool {
    let key = prefix(scope, at: date)
    // Retain today's thresholds when updating from the earlier dictionary format.
    let legacy = defaults.dictionary(forKey: key) ?? [:]
    if legacy.keys.compactMap(Int.init).contains(where: { $0 >= minutes }) { return true }
    let eventPrefix = key + "."
    return defaults.dictionaryRepresentation().contains { name, value in
      guard name.hasPrefix(eventPrefix), value as? Bool == true,
            let recorded = Int(name.dropFirst(eventPrefix.count)) else { return false }
      return recorded >= minutes
    }
  }
}

/// Runs a blocking system call on its own queue and waits at most [timeout].
/// DeviceActivityCenter answers through a synchronous call into Screen Time's
/// UsageTrackingAgent; when that agent hung, Safini froze on its splash. A call
/// still stuck from before is not started again, the last answer stands.
final class BoundedCheck {
  private let queue: DispatchQueue
  private let lock = NSLock()
  private var running = false
  private var last: Bool?

  init(label: String) { queue = DispatchQueue(label: label) }

  /// The fresh answer, else the last one, else nil when there never was one.
  func value(timeout: TimeInterval, _ check: @escaping () -> Bool) -> Bool? {
    lock.lock()
    if running { defer { lock.unlock() }; return last }
    running = true
    lock.unlock()
    let done = DispatchSemaphore(value: 0)
    queue.async {
      let answer = check()
      self.lock.lock()
      self.last = answer
      self.running = false
      self.lock.unlock()
      done.signal()
    }
    _ = done.wait(timeout: .now() + timeout)
    lock.lock()
    defer { lock.unlock() }
    return last
  }
}
