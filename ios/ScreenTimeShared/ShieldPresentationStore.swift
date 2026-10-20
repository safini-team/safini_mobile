import Foundation
import Security
import ManagedSettings

/// Device-local presentation only. Never stores auth credentials or activity
/// reports; the report extension has no entitlement for this Keychain group.
/// Separate records avoid a monitor callback replacing a newer wallet snapshot.
final class ShieldPresentationStore {
  static let shared = ShieldPresentationStore()
  private let service: String
  private let accessGroup: String?
  private let now: () -> Date
  private(set) var lastReadStatus: OSStatus = errSecSuccess

  init(service: String = "com.safini.app.shield-presentation",
       accessGroup: String? = Bundle.main.object(forInfoDictionaryKey: "SafiniShieldKeychainGroup") as? String,
       now: @escaping () -> Date = Date.init) {
    self.service = service
    self.accessGroup = accessGroup
    self.now = now
  }

  private func query(_ record: String? = nil) -> [String: Any]? {
    guard let accessGroup, !accessGroup.isEmpty, !accessGroup.contains("$(") else { return nil }
    var result: [String: Any] = [kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: service, kSecAttrAccessGroup as String: accessGroup]
    if let record { result[kSecAttrAccount as String] = record }
    return result
  }

  func read(_ record: String) -> [String: Any]? {
    guard var query = query(record) else { return nil }
    query[kSecReturnData as String] = true
    query[kSecMatchLimit as String] = kSecMatchLimitOne
    var value: CFTypeRef?
    lastReadStatus = SecItemCopyMatching(query as CFDictionary, &value)
    guard lastReadStatus == errSecSuccess,
          let data = value as? Data, data.count <= 65_536 else { return nil }
    return (try? JSONSerialization.jsonObject(with: data)) as? [String: Any]
  }

  @discardableResult
  func write(_ record: String, _ value: [String: Any]) -> Bool {
    guard let query = query(record), JSONSerialization.isValidJSONObject(value),
          let data = try? JSONSerialization.data(withJSONObject: value), data.count <= 65_536 else { return false }
    let attributes: [String: Any] = [kSecValueData as String: data,
      kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly]
    let status = SecItemUpdate(query as CFDictionary, attributes as CFDictionary)
    if status == errSecSuccess { return true }
    guard status == errSecItemNotFound else { return false }
    return SecItemAdd(query.merging(attributes) { _, new in new } as CFDictionary, nil) == errSecSuccess
  }

  func remove(_ record: String) {
    if let query = query(record) { SecItemDelete(query as CFDictionary) }
  }

  func clear() {
    if let query = query() { SecItemDelete(query as CFDictionary) }
  }

  func savePolicy(_ value: [String: Any]) {
    guard let child = value["child_id"] as? String, !child.isEmpty else { return }
    let previous = read("policy")
    if let previousChild = previous?["child_id"] as? String, previousChild != child { clear() }
    if let previous, NSDictionary(dictionary: previous).isEqual(to: value) { return }
    write("policy", value)
  }

  /// Opaque application-token keys are used only inside this device's native
  /// extensions. Neither tokens nor their encoded keys enter Flutter or HTTP.
  func app(forTokenKey key: String) -> [String: Any]? {
    guard let policy = read("policy"),
          let child = policy["child_id"] as? String,
          let tokens = policy["token_slugs"] as? [String: String], let slug = tokens[key] else { return nil }
    return app(childId: child, slug: slug)
  }

  /// Apple's tokens are Equatable. Their serialized byte representation is
  /// opaque and is not an identity contract across extension processes.
  func app(for token: ApplicationToken) -> [String: Any]? {
    guard let policy = read("policy"), let child = policy["child_id"] as? String,
          let tokens = policy["token_slugs"] as? [String: String] else { return nil }
    for (key, slug) in tokens {
      guard let data = Data(base64Encoded: key),
            let saved = try? JSONDecoder().decode(ApplicationToken.self, from: data) else { continue }
      if saved == token { return app(childId: child, slug: slug) }
    }
    return nil
  }

  /// One bounded support file in this extension's private cache. Contains no
  /// tokens, identifiers, names, wallet, tasks, credentials or report data.
  func recordHealth(context: String, token: ApplicationToken?, matched: Bool) {
    let policy = read("policy")
    let status = lastReadStatus
    guard let folder = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first else { return }
    try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    let health: [String: Any] = ["context": context, "policy_read_status": status,
      "policy_available": policy != nil,
      "policy_token_count": (policy?["token_slugs"] as? [String: String])?.count ?? 0,
      "application_token_available": token != nil, "matched": matched]
    guard let data = try? JSONSerialization.data(withJSONObject: health) else { return }
    try? data.write(to: folder.appendingPathComponent("shield-presentation-health.json"), options: .atomic)
  }

  func app(childId child: String, slug: String) -> [String: Any]? {
    guard let policy = read("policy"), policy["child_id"] as? String == child,
          let apps = policy["apps"] as? [[String: Any]],
          var app = apps.first(where: { $0["app_slug"] as? String == slug }) else { return nil }
    app["child_id"] = child
    app["next_reset_at"] = policy["next_reset_at"]
    if let content = content(childId: child) {
      app["balance"] = content["balance"]
      app["content_updated_at"] = content["updated_at"]
      let fresh = now().timeIntervalSince1970 - (content["updated_at"] as? Double ?? 0) < 300
      if fresh { app["tasks"] = content["tasks"] }
      if fresh, let offers = content["offers"] as? [[String: Any]],
          let offer = offers.first(where: { $0["app_slug"] as? String == slug }) {
        for key in ["can_redeem", "redeem_coin_cost", "redeem_reward_minutes", "display_name", "icon_url"] {
          if let value = offer[key] { app[key] = value }
        }
      }
    }
    if let label = read("label.\(slug)"), label["child_id"] as? String == child {
      app["display_name"] = label["name"]
    }
    return app
  }

  func saveLabel(childId: String, slug: String, name: String) {
    guard !name.isEmpty, name.count <= 255, read("policy")?["child_id"] as? String == childId else { return }
    let value: [String: Any] = ["child_id": childId, "name": name]
    if let old = read("label.\(slug)"), NSDictionary(dictionary: old).isEqual(to: value) { return }
    write("label.\(slug)", value)
  }

  func content(childId: String) -> [String: Any]? {
    guard let content = read("content"), content["child_id"] as? String == childId,
          let date = content["updated_at"] as? Double,
          date <= now().timeIntervalSince1970 + 5,
          now().timeIntervalSince1970 - date < 86_400 else { return nil }
    return content
  }

  /// The Runner validates the claimed child before this sanitized snapshot is
  /// written. Timestamps are device-generated, never supplied by Dart.
  func saveContent(childId: String, balance: Int, tasks: [[String: Any]], offers: [[String: Any]]) -> Bool {
    guard read("policy")?["child_id"] as? String == childId, balance >= 0, balance <= 999_999 else { return false }
    return write("content", ["child_id": childId, "balance": balance,
      "updated_at": now().timeIntervalSince1970,
      "tasks": Array(tasks.prefix(3)), "offers": Array(offers.prefix(50))])
  }

  func queueOpen(_ app: [String: Any]) {
    guard let child = app["child_id"] as? String, let slug = app["app_slug"] as? String,
          read("policy")?["child_id"] as? String == child else { return }
    write("intent", ["child_id": child, "app_slug": slug,
      "created_at": now().timeIntervalSince1970])
  }

  /// Consume once; discard expired, future-dated and other-profile intents.
  /// Returned values contain no Apple token or native lookup key.
  func takeOpen(childId: String) -> [String: Any]? {
    let intent = read("intent")
    remove("intent")
    guard let intent, intent["child_id"] as? String == childId,
          read("policy")?["child_id"] as? String == childId,
          let date = intent["created_at"] as? Double,
          date <= now().timeIntervalSince1970 + 5,
          now().timeIntervalSince1970 - date < 300,
          let slug = intent["app_slug"] as? String else { return nil }
    return ["child_id": childId, "app_slug": slug]
  }

  func endSession() {
    remove("content")
    remove("intent")
    // Saved native restrictions and the policy are deliberately retained.
  }
}
