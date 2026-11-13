import Foundation

struct ScreenTimePolicy: Codable, Equatable {
  struct Rule: Codable, Equatable {
    let app_slug: String
    let display_name: String
    let is_blocked: Bool
    let is_limited: Bool
    let daily_limit_minutes: Int
    let bonus_minutes: Int
  }
  let child_id: String
  let family_timezone: String
  let global_limit_minutes: Int?
  let bonus_expires_at: String
  let apps: [Rule]
  /// Bedtime, school hours, dinner (SAF-277). Absent from older API builds.
  var windows: [Window]? = nil

  struct Window: Codable, Equatable {
    let intent: String?
    let start: String
    let end: String
    /// Mon=1, Tue=2, Wed=4 ... Sun=64.
    var days: Int? = nil

    static func minutes(_ time: String) -> Int? {
      let parts = time.split(separator: ":").prefix(2).compactMap { Int($0) }
      guard parts.count == 2, (0..<24).contains(parts[0]), (0..<60).contains(parts[1]) else { return nil }
      return parts[0] * 60 + parts[1]
    }
  }

  /// One repeating daily wake-up per distinct start/end pair. The weekday is
  /// decided by `activeWindow`, so a five-day window costs one of the 20
  /// activities Apple allows, and Apple rejects intervals under 15 minutes.
  struct WindowSchedule: Equatable {
    let start: Int
    let end: Int
    var name: String { "safini.window.\(start)-\(end)" }
  }
  var windowSchedules: [WindowSchedule] {
    var seen = Set<String>()
    return (windows ?? []).compactMap { window -> WindowSchedule? in
      guard let start = Window.minutes(window.start), let end = Window.minutes(window.end) else { return nil }
      let schedule = WindowSchedule(start: start, end: end)
      guard (end - start + 1440) % 1440 >= 15, seen.insert(schedule.name).inserted else { return nil }
      return schedule
    }.sorted { ($0.start, $0.end) < ($1.start, $1.end) }.prefix(19).map { $0 }
  }

  /// Same rules as the API's `fini/windows.py` and Android's `TimeWindows`:
  /// the start minute is in, the end minute out; an overnight window belongs
  /// to the day it starts; when two overlap, the later end wins.
  func activeWindow(at now: Date) -> (window: Window, end: Date)? {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = timeZone
    let today = calendar.startOfDay(for: now)
    var found: (window: Window, end: Date)?
    for window in windows ?? [] {
      guard let start = Window.minutes(window.start), let end = Window.minutes(window.end) else { continue }
      for offset in [-1, 0] {
        guard let day = calendar.date(byAdding: .day, value: offset, to: today),
              (window.days ?? 127) & (1 << ((calendar.component(.weekday, from: day) + 5) % 7)) != 0,
              let endDay = calendar.date(byAdding: .day, value: end > start ? 0 : 1, to: day),
              let from = calendar.date(bySettingHour: start / 60, minute: start % 60, second: 0, of: day),
              let to = calendar.date(bySettingHour: end / 60, minute: end % 60, second: 0, of: endDay),
              now >= from, now < to, found.map({ to > $0.end }) ?? true else { continue }
        found = (window, to)
      }
    }
    return found
  }

  // Retained price/rule metadata can be inactive. Only apps whose access can
  // currently be restricted need a token; an aggregate cap covers every rule.
  var requiredAppSlugs: Set<String> {
    Set(apps.filter { global_limit_minutes != nil || $0.is_blocked || $0.is_limited }
      .map(\.app_slug))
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

  /// Usage sharing (SAF-363): a ladder of extra thresholds per app. The
  /// highest one reached today is the time used, rounded down to the step.
  /// The step widens with the number of apps to keep one activity's events
  /// within a budget; both numbers are first guesses to tune on a real iPhone.
  static let usageHorizon = 240
  static let usageEventBudget = 120
  func usageStep(tracked: Int) -> Int {
    [15, 30, 60].first { (tracked + 1) * (Self.usageHorizon / $0) <= Self.usageEventBudget } ?? 60
  }
  /// `rule` nil is the total across every linked app. Nothing past the
  /// allowance: a shielded app cannot be used further.
  func usageLadder(_ rule: Rule?, step: Int, at now: Date) -> [Int] {
    guard rule?.is_blocked != true, step > 0 else { return [] }
    let cap = rule.flatMap { allowance($0, at: now) } ?? global_limit_minutes ?? Self.usageHorizon
    let top = min(cap, Self.usageHorizon, 1439)
    return top < step ? [] : Array(stride(from: step, through: top, by: step))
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
    highest(scope, at: date) >= minutes
  }

  /// The highest threshold recorded today, 0 when none.
  func highest(_ scope: String, at date: Date) -> Int {
    let key = prefix(scope, at: date)
    // Retain today's thresholds when updating from the earlier dictionary format.
    let legacy = (defaults.dictionary(forKey: key) ?? [:]).keys.compactMap(Int.init)
    let eventPrefix = key + "."
    let recorded = defaults.dictionaryRepresentation().compactMap { name, value -> Int? in
      guard name.hasPrefix(eventPrefix), value as? Bool == true else { return nil }
      return Int(name.dropFirst(eventPrefix.count))
    }
    return (legacy + recorded).max() ?? 0
  }
}
