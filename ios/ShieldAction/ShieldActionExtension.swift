import ManagedSettings

/// Navigation never spends coins or grants time; it only lifts the learning shield.
final class ShieldActionExtension: ShieldActionDelegate {
  static func response(to action: ShieldAction) -> ShieldActionResponse {
    if #available(iOS 26.5, *), action == .primaryButtonPressed {
      return .openParentalControlsApp
    }
    return .close
  }

  override func handle(action: ShieldAction, for application: ApplicationToken,
    completionHandler: @escaping (ShieldActionResponse) -> Void) {
    completionHandler(Self.response(to: action))
  }
  /// A category shield is the learning shield unless today's overall budget
  /// ran out. The configuration already lifted it; ask the system to look again.
  override func handle(action: ShieldAction, for category: ActivityCategoryToken,
    completionHandler: @escaping (ShieldActionResponse) -> Void) {
    let store = ScreenTimeStore()
    let globalBlocked = store.policy?.globalBlocked { store.reached($0, minutes: $1) } ?? false
    guard action == .primaryButtonPressed, store.learningEnabled, !globalBlocked else {
      completionHandler(Self.response(to: action)); return
    }
    store.refreshShields()
    completionHandler(.defer)
  }
  override func handle(action: ShieldAction, for webDomain: WebDomainToken,
    completionHandler: @escaping (ShieldActionResponse) -> Void) {
    completionHandler(Self.response(to: action))
  }
}
