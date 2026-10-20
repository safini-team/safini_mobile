import DeviceActivity
import FamilyControls
import ManagedSettings
import SwiftUI
import UIKit

/// Native authorization, rule linking, and private report presentation.
/// Release policy is stored in the App Group and enforced by ScreenTimeMonitor.
/// Apple tokens and DeviceActivityReport extension data stay native. A separate
/// opt-in public export can return authorized app durations.
final class ScreenTimeManager {
  static let shared = ScreenTimeManager()

  private let store = ManagedSettingsStore()
  private let selectionKey = "safini.screenTime.selection"
  private var selection = FamilyActivitySelection()
  private var usageTask: Task<Void, Never>?
  private var inventoryChildId: String?
  private var inventoryTokens: [String: ApplicationToken] = [:]

  private init() {
    restoreSelection()
  }

  // MARK: - Authorization

  /// Current authorization state as a stable string for the Dart bridge.
  func authorizationStatus() -> String {
    let status = AuthorizationCenter.shared.authorizationStatus
    switch status {
    case .notDetermined: return "notDetermined"
    case .denied: return "denied"
    case .approved: return "approved"
    default:
      // iOS 26.4 added `.approvedWithDataAccess`, a strictly wider grant than
      // `.approved`. Reporting it as "unavailable" left `authorized` false in
      // Dart, so the setup gate could never become ready on a 26.4 device.
      // Compare raw values rather than naming the case, which needs iOS 26.4.
      return status.rawValue >= AuthorizationStatus.approved.rawValue
        ? "approved" : "unavailable"
    }
  }

  /// Requests Screen Time authorization.
  ///
  /// - `member`: `"individual"` (self-control, no Family Sharing needed — best for
  ///   standalone Safini setup) or `"child"` (an Apple Family Sharing child).
  ///
  /// Must run on the main actor: the Screen Time helper rejects off-main calls
  /// with "Couldn't communicate with a helper application".
  func requestAuthorization(
    member: String,
    completion: @escaping (Result<String, Error>) -> Void
  ) {
    if authorizationStatus() != "approved" {
      let shared = ScreenTimeStore()
      let policy = shared.policy
      shared.resetAfterRevocation()
      shared.policy = policy
    }
    let target: FamilyControlsMember = (member == "child") ? .child : .individual
    Task { @MainActor in
      do {
        try await AuthorizationCenter.shared.requestAuthorization(for: target)
        completion(.success(self.authorizationStatus()))
      } catch {
        completion(.failure(error))
      }
    }
  }

  // MARK: - Explicitly authorized usage export (not DeviceActivityReport)

  /// This public API was added in iOS 26.4. Its entitlement and customer EU
  /// restrictions are checked by Apple. The Flutter caller must first verify
  /// a current explicit backend usage-sharing grant, separate from app-list access.
  func cancelAuthorizedUsage() { usageTask?.cancel(); usageTask = nil }

  func authorizedUsage(childId: String, familyTimeZone: String,
      completion: @escaping (Result<[String: Any], Error>) -> Void) {
    cancelAuthorizedUsage()
    usageTask = Task { @MainActor in
      guard #available(iOS 26.4, *) else {
        completion(.success(["availability": "unsupported"])); return
      }
      guard AuthorizationCenter.shared.authorizationStatus == .approvedWithDataAccess else {
        completion(.success(["availability": "permission_required"])); return
      }
      let shared = ScreenTimeStore()
      guard let policy = shared.policy, policy.child_id == childId,
          policy.family_timezone == familyTimeZone,
          let zone = TimeZone(identifier: familyTimeZone) else {
        completion(.failure(ScreenTimeError.invalidSelection)); return
      }
      var calendar = Calendar(identifier: .gregorian)
      calendar.timeZone = zone
      let now = Date(), start = calendar.startOfDay(for: Date())
      guard let end = calendar.date(byAdding: .day, value: 1, to: start) else {
        completion(.success(["availability": "unavailable"])); return
      }
      // Leaving users/devices unspecified requests the current user/device.
      // Never use .all here: the Safini child must not inherit another device's use.
      let filter = DeviceActivityFilter(segment: .daily(during: DateInterval(start: start, end: end)))
      var seconds: [String: Double] = [:], names: [String: String] = [:]
      var updated: Date?, reports = 0
      do {
        for try await report in DeviceActivityData.activityData(filteredBy: filter, using: .live) {
          try Task.checkCancellation()
          reports += 1
          guard reports == 1 else { throw ScreenTimeError.invalidSelection }
          updated = report.lastUpdatedDate
          for await segment in report.activitySegments {
            guard segment.dateInterval.start >= start,
                segment.dateInterval.end <= end else { throw ScreenTimeError.invalidSelection }
            for await category in segment.categories {
              for await app in category.applications {
                try Task.checkCancellation()
                guard let bundle = app.application.bundleIdentifier,
                    !bundle.isEmpty, bundle.count <= 255,
                    app.totalActivityDuration.isFinite, app.totalActivityDuration >= 0 else {
                  throw ScreenTimeError.invalidSelection
                }
                guard seconds.count < 1000 || seconds[bundle] != nil else {
                  throw ScreenTimeError.invalidSelection
                }
                seconds[bundle, default: 0] += app.totalActivityDuration
                names[bundle] = String((app.application.localizedDisplayName ?? bundle).prefix(255))
              }
            }
          }
        }
        guard reports > 0 else {
          completion(.success(["availability": "missing_data"])); return
        }
        guard reports == 1, let updated, seconds.count <= 1000,
            seconds.values.allSatisfy({ $0 <= end.timeIntervalSince(start) }),
            shared.policy?.child_id == childId,
            shared.policy?.family_timezone == familyTimeZone,
            calendar.isDate(now, inSameDayAs: Date()),
            AuthorizationCenter.shared.authorizationStatus == .approvedWithDataAccess else {
          completion(.success(["availability": "unavailable"])); return
        }
        let day = DateFormatter()
        day.calendar = calendar; day.locale = Locale(identifier: "en_US_POSIX")
        day.timeZone = zone; day.dateFormat = "yyyy-MM-dd"
        completion(.success(["availability": "available", "child_id": childId,
          "usage_date": day.string(from: start), "family_timezone": familyTimeZone,
          "source_updated_at": ISO8601DateFormatter().string(from: updated),
          "apps": seconds.keys.sorted().map { ["bundle_identifier": $0,
            "app_name": names[$0] ?? $0, "used_seconds": Int(seconds[$0]!.rounded(.down))] as [String: Any] }]))
      } catch {
        // No empty-success fallback, tokens, Apple account/device IDs, domains,
        // websites, pickups or notifications cross this channel.
        let availability: String
        if let failure = error as? DeviceActivityData.Error {
          switch failure {
          case .unauthorized: availability = "permission_required"
          case .missingData: availability = "missing_data"
          case .unavailable: availability = "unavailable"
          @unknown default: availability = "unavailable"
          }
        } else { availability = "unavailable" }
        completion(.success(["availability": availability]))
      }
    }
  }

  // MARK: - App selection

  /// Apple's additional data-access grant is required. Never serialize tokens
  /// into the bridge response or turn a failed enumeration into an empty list.
  func installedAppInventory(childId: String, completion: @escaping (Result<[String: Any], Error>) -> Void) {
    Task { @MainActor in
      let shared = ScreenTimeStore()
      guard shared.policy?.child_id == childId else {
        completion(.failure(ScreenTimeError.invalidSelection)); return
      }
      shared.inventoryAvailable = false
      inventoryTokens = [:]
      inventoryChildId = nil
      guard #available(iOS 26.4, *) else {
        completion(.success(["availability": "unsupported"])); return
      }
      guard AuthorizationCenter.shared.authorizationStatus == .approvedWithDataAccess else {
        completion(.success(["availability": "permission_required"])); return
      }
      do {
        let applications = try await FamilyActivityData.shared.installedApplications
        guard shared.policy?.child_id == childId,
              AuthorizationCenter.shared.authorizationStatus == .approvedWithDataAccess,
              applications.count <= 1000 else {
          completion(.success(["availability": "unavailable"])); return
        }
        var tokens: [String: ApplicationToken] = [:]
        var metadata: [[String: String]] = []
        for application in applications {
          guard let identifier = application.bundleIdentifier, !identifier.isEmpty,
                let token = application.token, tokens[identifier] == nil else {
            completion(.success(["availability": "unavailable"])); return
          }
          tokens[identifier] = token
          metadata.append(["bundle_identifier": identifier,
            "app_name": String((application.localizedDisplayName ?? identifier).prefix(255))])
        }
        inventoryTokens = tokens
        inventoryChildId = childId
        completion(.success(["availability": "available", "apps": metadata]))
      } catch {
        completion(.success(["availability": "unavailable"]))
      }
    }
  }

  /// The API returns only metadata and rule slugs. Match those to the tokens
  /// from this actual enumeration, and persist the private mapping locally.
  func bindAppInventory(childId: String, apps: [[String: String]]) throws {
    let shared = ScreenTimeStore()
    guard #available(iOS 26.4, *),
          AuthorizationCenter.shared.authorizationStatus == .approvedWithDataAccess,
          shared.policy?.child_id == childId, inventoryChildId == childId,
          apps.count <= 1000 else { throw ScreenTimeError.invalidSelection }
    var mappings: [String: FamilyActivitySelection] = [:]
    let alwaysAllowed = Set(["com.apple.mobilephone", "com.apple.MobileSMS", "com.apple.Preferences", "com.safini.app"])
    guard Set(apps.compactMap { $0["bundle_identifier"] }) == Set(inventoryTokens.keys).subtracting(alwaysAllowed) else {
      throw ScreenTimeError.invalidSelection
    }
    for app in apps {
      guard let identifier = app["bundle_identifier"], let slug = app["app_slug"],
            !slug.isEmpty, slug.count <= 60, mappings[slug] == nil,
            let token = inventoryTokens[identifier] else { throw ScreenTimeError.invalidSelection }
      var selection = FamilyActivitySelection()
      selection.applicationTokens = [token]
      mappings[slug] = selection
    }
    shared.inventorySelections = mappings
    shared.inventoryChildId = childId
    shared.inventoryAvailable = true
    inventoryTokens = [:]
    inventoryChildId = nil
  }

  /// Presents Apple's `FamilyActivityPicker` on top of the current view
  /// controller. Completion returns the resulting token counts. The selection is
  /// persisted so a later `applyShield()` (or a re-open of the picker) reuses it.
  func presentPicker(completion: @escaping (Result<[String: Int], Error>) -> Void) {
    guard let presenter = Self.topViewController() else {
      completion(.failure(ScreenTimeError.noPresenter))
      return
    }

    var hostingRef: UIViewController?
    let container = FamilyPickerContainer(selection: selection) { [weak self] newSelection in
      guard let self else { return }
      self.selection = newSelection
      self.persistSelection()
      hostingRef?.dismiss(animated: true)
      completion(.success(self.selectionCounts()))
    }

    let hosting = UIHostingController(rootView: container)
    hosting.modalPresentationStyle = .overFullScreen
    hosting.view.backgroundColor = .clear
    hostingRef = hosting
    presenter.present(hosting, animated: false)
  }

  /// Token counts of the current selection (`applications`, `categories`).
  func selectionCounts() -> [String: Int] {
    [
      "applications": selection.applicationTokens.count,
      "categories": selection.categoryTokens.count,
    ]
  }

  // MARK: - Shield

  /// Applies the shield to the current selection. Returns `false` if nothing is
  /// selected (nothing to block).
  @discardableResult
  func applyShield() -> Bool {
    let apps = selection.applicationTokens
    let categories = selection.categoryTokens
    if apps.isEmpty && categories.isEmpty { return false }
    store.shield.applications = apps.isEmpty ? nil : apps
    store.shield.applicationCategories =
      categories.isEmpty ? nil : ShieldSettings.ActivityCategoryPolicy.specific(categories)
    return true
  }

  /// Lifts the shield from every previously blocked app/category.
  func clearShield() {
    store.shield.applications = nil
    store.shield.applicationCategories = nil
  }

  // MARK: - Persistence

  private func persistSelection() {
    if let data = try? JSONEncoder().encode(selection) {
      UserDefaults.standard.set(data, forKey: selectionKey)
    }
  }

  private func restoreSelection() {
    guard
      let data = UserDefaults.standard.data(forKey: selectionKey),
      let restored = try? JSONDecoder().decode(FamilyActivitySelection.self, from: data)
    else { return }
    selection = restored
  }

  // MARK: - Helpers

  private static func topViewController() -> UIViewController? {
    let scene = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .first { $0.activationState == .foregroundActive }
    let root = scene?.windows.first(where: { $0.isKeyWindow })?.rootViewController
    var top = root
    while let presented = top?.presentedViewController {
      top = presented
    }
    return top
  }
}

enum ScreenTimeError: Error, LocalizedError {
  case noPresenter
  case invalidSelection

  var bridgeCode: String {
    switch self {
    case .noPresenter: return "selection_failed"
    case .invalidSelection: return "invalid_selection"
    }
  }

  var errorDescription: String? {
    switch self {
    case .noPresenter: return "No view controller available to present the picker."
    case .invalidSelection:
      return "Choose exactly one app that has not already been linked. Do not select a whole category or website."
    }
  }
}

/// Invisible SwiftUI host whose only job is to drive `familyActivityPicker`.
private struct FamilyPickerContainer: View {
  @State private var isPresented = true
  @State var selection: FamilyActivitySelection
  let onDismiss: (FamilyActivitySelection) -> Void

  var body: some View {
    Color.clear
      .familyActivityPicker(isPresented: $isPresented, selection: $selection)
      .onChange(of: isPresented) { _, presented in
        if !presented { onDismiss(selection) }
      }
  }
}


extension ScreenTimeManager {
  func configurePolicy(_ data: Data) throws {
    let incoming = try JSONDecoder().decode(ScreenTimePolicy.self, from: data)
    guard incoming.apps.count <= 50,
          Set(incoming.apps.map(\.app_slug)).count == incoming.apps.count,
          incoming.apps.allSatisfy({ !$0.app_slug.isEmpty && $0.daily_limit_minutes >= 0 && $0.bonus_minutes >= 0 }),
          incoming.global_limit_minutes.map({ $0 >= 0 && $0 <= 1440 }) ?? true,
          TimeZone(identifier: incoming.family_timezone) != nil else {
      throw NSError(domain: "Safini", code: 1, userInfo: [NSLocalizedDescriptionKey: "Invalid Screen Time policy."])
    }
    let shared = ScreenTimeStore()
    let authorized = authorizationStatus() == "approved"
    if let previous = shared.policy, previous.child_id != incoming.child_id {
      guard !authorized else {
        throw NSError(domain: "Safini", code: 2, userInfo: [NSLocalizedDescriptionKey: "Revoke Safini's Screen Time access in Settings before changing the Safini child account on this device."])
      }
      shared.resetAfterRevocation()
    }
    let previous = shared.policy
    let previousSelections = shared.selections
    var mapped = previousSelections
    if authorized && shared.inventoryAvailable && shared.inventoryChildId == incoming.child_id {
      for rule in incoming.apps {
        if let selection = shared.inventorySelections[rule.app_slug] { mapped[rule.app_slug] = selection }
      }
    }
    let mappingsChanged = mapped.contains { key, value in
      previousSelections[key]?.applicationTokens != value.applicationTokens
    }
    shared.selections = mapped
    shared.policy = incoming
    guard authorized else { return }
    if shared.allApplications.isEmpty {
      // Retained selections still need cleanup when their rules are disabled.
      shared.clearMonitoringForSavedSelections()
      shared.defaults.set(false, forKey: "shieldActive")
      return
    }
    if previous != incoming || mappingsChanged || !DeviceActivityCenter().activities.contains(ScreenTimeStore.activity) {
      do { try shared.installMonitoring() }
      catch { shared.policy = previous; shared.selections = previousSelections; throw error }
    } else { shared.refreshShields() }
  }

  func publishShieldContent(_ arguments: [String: Any]) -> Bool {
    guard let child = arguments["child_id"] as? String,
          let policy = ScreenTimeStore().policy, policy.child_id == child,
          let balance = arguments["balance"] as? Int else { return false }
    func text(_ value: Any?, maximum: Int = 255) -> String? {
      guard let value = value as? String, !value.isEmpty, value.count <= maximum else { return nil }
      return value
    }
    let tasks = (arguments["tasks"] as? [[String: Any]] ?? []).prefix(3).compactMap { task -> [String: Any]? in
      guard let id = text(task["id"]), let title = text(task["title"]),
            let coins = task["coins"] as? Int, coins >= 0, coins <= 999_999 else { return nil }
      return ["id": id, "title": title, "coins": coins]
    }
    let slugs = Set(policy.apps.map(\.app_slug))
    let offers = (arguments["offers"] as? [[String: Any]] ?? []).prefix(50).compactMap { offer -> [String: Any]? in
      guard let slug = text(offer["app_slug"]), slugs.contains(slug),
            let cost = offer["redeem_coin_cost"] as? Int, cost >= 0, cost <= 999_999,
            let minutes = offer["redeem_reward_minutes"] as? Int, minutes > 0, minutes <= 1440 else { return nil }
      var result: [String: Any] = ["app_slug": slug, "redeem_coin_cost": cost,
        "redeem_reward_minutes": minutes, "can_redeem": offer["can_redeem"] as? Bool == true]
      if let name = text(offer["display_name"]) { result["display_name"] = name }
      return result
    }
    let saved = ShieldPresentationStore.shared.saveContent(childId: child, balance: balance, tasks: tasks, offers: offers)
    ScreenTimeStore().defaults.set(saved, forKey: "shieldPresentationContentReady")
    return saved
  }

  func shieldAppDetails(childId: String, slug: String) -> [String: Any]? {
    guard ScreenTimeStore().policy?.child_id == childId else { return nil }
    ScreenTimeStore().refreshShields()
    return ShieldPresentationStore.shared.app(childId: childId, slug: slug)
  }

  func takeShieldOpen(childId: String) -> [String: Any]? {
    guard ScreenTimeStore().policy?.child_id == childId else {
      ShieldPresentationStore.shared.remove("intent")
      return nil
    }
    return ShieldPresentationStore.shared.takeOpen(childId: childId)
  }

  func releaseStatus() -> [String: Any] {
    let shared = ScreenTimeStore()
    let authorized = authorizationStatus() == "approved"
    let mapped = shared.selections
    let slugs = shared.policy?.apps.compactMap { mapped[$0.app_slug]?.applicationTokens.isEmpty == false ? $0.app_slug : nil } ?? []
    let required = shared.requiredAppSlugs
    let allMapped = shared.policy != nil && required.allSatisfy {
      mapped[$0]?.applicationTokens.isEmpty == false
    }
    if authorized { shared.refreshShields() }
    return [
      "child_id": shared.policy?.child_id ?? "",
      "policy_loaded": shared.policy != nil,
      "all_mapped": allMapped,
      "required_slugs": required.sorted(),
      "inventory_available": shared.inventoryAvailable,
      "inventory_slugs": shared.inventoryAvailable ? Array(shared.inventorySelections.keys).sorted() : [],
      // Local policy metadata lets a previously paired child reopen offline.
      // No selections or activity report data are included.
      "rules": shared.policy?.apps.map { rule -> [String: Any] in
        ["app_slug": rule.app_slug, "display_name": rule.display_name,
         "is_blocked": rule.is_blocked, "is_limited": rule.is_limited]
      } ?? [],
      "authorization": authorizationStatus(),
      "selected_applications": shared.allApplications.count,
      "selected_categories": 0,
      "shield_active": authorized && shared.defaults.bool(forKey: "shieldActive"),
      "monitoring_active": authorized && !required.isEmpty && allMapped && DeviceActivityCenter().activities.contains(ScreenTimeStore.activity),
      "global_blocked": shared.policy?.global_limit_minutes.map { $0 == 0 || shared.reached("@global", minutes: $0) } ?? false,
      "mapped_slugs": slugs,
    ]
  }

  func selectRule(_ slug: String, completion: @escaping (Result<Void, Error>) -> Void) {
    let shared = ScreenTimeStore()
    guard authorizationStatus() == "approved", shared.policy?.apps.contains(where: { $0.app_slug == slug }) == true,
          shared.selections[slug] == nil, let presenter = Self.topViewController() else {
      completion(.failure(NSError(domain: "Safini", code: 3, userInfo: [NSLocalizedDescriptionKey: "Authorize Screen Time and select an unlinked app. To change a saved selection, revoke access in Settings first."])))
      return
    }
    var hosting: UIViewController?
    let picker = FamilyPickerContainer(selection: FamilyActivitySelection()) { selection in
      hosting?.dismiss(animated: true)
      hosting = nil
      let alreadySelected = Set(shared.selections.values.flatMap { $0.applicationTokens })
      guard selection.applicationTokens.count == 1, selection.categoryTokens.isEmpty,
            selection.webDomainTokens.isEmpty,
            selection.applicationTokens.isDisjoint(with: alreadySelected) else {
        completion(.failure(ScreenTimeError.invalidSelection))
        return
      }
      let old = shared.selections
      var updated = old
      updated[slug] = selection
      shared.selections = updated
      do { try shared.installMonitoring(); completion(.success(())) }
      catch { shared.selections = old; completion(.failure(error)) }
    }
    hosting = UIHostingController(rootView: picker)
    presenter.present(hosting!, animated: true)
  }

  func showReport(_ labels: [String: String]) throws {
    guard authorizationStatus() == "approved", let presenter = Self.topViewController() else {
      throw NSError(domain: "Safini", code: 5, userInfo: [NSLocalizedDescriptionKey: "Authorize Screen Time before viewing activity."])
    }
    var host: UIViewController?
    host = UIHostingController(rootView: ScreenTimeReportHost(
      title: labels["title"] ?? "Screen Time", privacy: labels["privacy"] ?? "",
      today: labels["today"] ?? "Today", week: labels["week"] ?? "7 days", done: labels["done"] ?? "Done",
      dismiss: { host?.dismiss(animated: true); host = nil }))
    presenter.present(host!, animated: true)
  }
}
