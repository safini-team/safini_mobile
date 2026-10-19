import ManagedSettings

/// Closing the restricted app never changes its shields or grants time.
final class ShieldActionExtension: ShieldActionDelegate {
  override func handle(action: ShieldAction, for application: ApplicationToken,
    completionHandler: @escaping (ShieldActionResponse) -> Void) {
    completionHandler(.close)
  }
  override func handle(action: ShieldAction, for category: ActivityCategoryToken,
    completionHandler: @escaping (ShieldActionResponse) -> Void) {
    completionHandler(.close)
  }
  override func handle(action: ShieldAction, for webDomain: WebDomainToken,
    completionHandler: @escaping (ShieldActionResponse) -> Void) {
    completionHandler(.close)
  }
}
