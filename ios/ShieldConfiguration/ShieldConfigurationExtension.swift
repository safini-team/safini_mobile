import ManagedSettings
import ManagedSettingsUI
import UIKit
import Foundation

/// Apple's native layout, with the same mascot and Pine & Sand palette as
/// Android's BlockOverlay. Cached presentation stays device-local; this
/// extension never performs networking or reads DeviceActivityReport data.
final class ShieldConfigurationExtension: ShieldConfigurationDataSource {
  private func configuration(name: String?, token: ApplicationToken? = nil) -> ShieldConfiguration {
    let name = name?.isEmpty == false ? name! : text("shield.app")
    let app = token.flatMap { ShieldPresentationStore.shared.app(for: $0) }
    ShieldPresentationStore.shared.recordHealth(context: "configuration", token: token, matched: app != nil)
    if let child = app?["child_id"] as? String, let slug = app?["app_slug"] as? String {
      ShieldPresentationStore.shared.saveLabel(childId: child, slug: slug, name: name)
    }
    let pineDeep = UIColor(red: 16 / 255, green: 59 / 255, blue: 47 / 255, alpha: 1)
    let sand = UIColor(red: 251 / 255, green: 250 / 255, blue: 246 / 255, alpha: 1)
    let opensSafini: Bool
    if #available(iOS 26.5, *) { opensSafini = true } else { opensSafini = false }
    return ShieldConfiguration(
      backgroundBlurStyle: .dark,
      backgroundColor: pineDeep,
      icon: mascot(),
      title: .init(text: String(format: text("shield.title"), name), color: .white),
      // Do not claim that coins or tomorrow can override a parent's manual block.
      subtitle: .init(text: summary(app), color: .white.withAlphaComponent(0.78)),
      primaryButtonLabel: .init(text: opensSafini ? text("shield.open") : text("shield.close"), color: pineDeep),
      primaryButtonBackgroundColor: sand,
      secondaryButtonLabel: opensSafini ? .init(text: text("shield.close"), color: .white) : nil)
  }

  private func summary(_ app: [String: Any]?) -> String {
    guard let app else { return text("shield.body") }
    var lines: [String] = []
    if app["is_blocked"] as? Bool == true {
      lines.append(text("shield.paused"))
    } else if app["global_blocked"] as? Bool == true {
      lines.append(text("shield.dayCap"))
    } else if let allowance = app["allowance_minutes"] as? Int,
        app["limit_reached"] as? Bool == true {
      lines.append(String(format: text("shield.allowanceUsed"), allowance, allowance))
    }
    if let balance = app["balance"] as? Int {
      lines.append(String(format: text("shield.balance"), balance))
    }
    if app["is_blocked"] as? Bool != true, app["global_blocked"] as? Bool != true,
        app["can_redeem"] as? Bool == true,
        let minutes = app["redeem_reward_minutes"] as? Int, let cost = app["redeem_coin_cost"] as? Int {
      lines.append(String(format: text("shield.price"), minutes, cost))
    }
    if app["is_blocked"] as? Bool != true,
        let raw = app["next_reset_at"] as? String, let reset = ISO8601DateFormatter().date(from: raw) {
      let minutes = max(0, Int(ceil(reset.timeIntervalSinceNow / 60)))
      lines.append(String(format: text("shield.reset"), minutes / 60, minutes % 60))
    }
    if let task = (app["tasks"] as? [[String: Any]])?.first,
        let title = task["title"] as? String, let coins = task["coins"] as? Int {
      lines.append(String(format: text("shield.task"), String(title.prefix(60)), coins))
    }
    lines.append(text("shield.openDetails"))
    return lines.joined(separator: "\n")
  }

  private func text(_ key: String) -> String {
    NSLocalizedString(key, comment: "Safini app shield")
  }

  private func mascot() -> UIImage? {
    guard let source = UIImage(named: "shield-mascot", in: Bundle(for: Self.self), compatibleWith: nil) else {
      return UIImage(systemName: "hourglass.circle.fill")?.withTintColor(.white, renderingMode: .alwaysOriginal)
    }
    // Keep the existing Android artwork's aspect ratio within Apple's icon slot.
    let size = CGSize(width: 120, height: 128)
    return UIGraphicsImageRenderer(size: size).image { _ in
      source.draw(in: CGRect(origin: .zero, size: size))
    }
  }

  override func configuration(shielding application: Application) -> ShieldConfiguration {
    configuration(name: application.localizedDisplayName, token: application.token)
  }
  override func configuration(shielding application: Application, in category: ActivityCategory) -> ShieldConfiguration {
    configuration(name: application.localizedDisplayName, token: application.token)
  }
  override func configuration(shielding webDomain: WebDomain) -> ShieldConfiguration {
    configuration(name: text("shield.website"))
  }
  override func configuration(shielding webDomain: WebDomain, in category: ActivityCategory) -> ShieldConfiguration {
    configuration(name: text("shield.website"))
  }
}
