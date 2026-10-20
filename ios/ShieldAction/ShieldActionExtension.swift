import ManagedSettings
import Foundation

/// Navigation never changes shields, spends coins or grants time.
final class ShieldActionExtension: ShieldActionDelegate {
  static func response(to action: ShieldAction) -> ShieldActionResponse {
    if #available(iOS 26.5, *), action == .primaryButtonPressed {
      return .openParentalControlsApp
    }
    return .close
  }

  override func handle(action: ShieldAction, for application: ApplicationToken,
    completionHandler: @escaping (ShieldActionResponse) -> Void) {
    if #available(iOS 26.5, *), action == .primaryButtonPressed,
        let key = try? JSONEncoder().encode(application).base64EncodedString(),
        let app = ShieldPresentationStore.shared.app(forTokenKey: key) {
      ShieldPresentationStore.shared.queueOpen(app)
    }
    completionHandler(Self.response(to: action))
  }
  override func handle(action: ShieldAction, for category: ActivityCategoryToken,
    completionHandler: @escaping (ShieldActionResponse) -> Void) {
    completionHandler(Self.response(to: action))
  }
  override func handle(action: ShieldAction, for webDomain: WebDomainToken,
    completionHandler: @escaping (ShieldActionResponse) -> Void) {
    completionHandler(Self.response(to: action))
  }
}
