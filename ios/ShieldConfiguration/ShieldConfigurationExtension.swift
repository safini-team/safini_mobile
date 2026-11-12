import ManagedSettings
import ManagedSettingsUI
import UIKit

/// Apple's native layout, with the same mascot and Pine & Sand palette as
/// Android's BlockOverlay. No policy, tokens, reports or networking here.
final class ShieldConfigurationExtension: ShieldConfigurationDataSource {
  /// Safini shields a whole category only while a time window (bedtime,
  /// school, dinner) rests every app; a parent's rule shields single apps.
  private func configuration(name: String?, window: Bool = false) -> ShieldConfiguration {
    let name = name?.isEmpty == false ? name! : text("shield.app")
    let pineDeep = UIColor(red: 16 / 255, green: 59 / 255, blue: 47 / 255, alpha: 1)
    let sand = UIColor(red: 251 / 255, green: 250 / 255, blue: 246 / 255, alpha: 1)
    let opensSafini: Bool
    if #available(iOS 26.5, *) { opensSafini = true } else { opensSafini = false }
    return ShieldConfiguration(
      backgroundBlurStyle: .dark,
      backgroundColor: pineDeep,
      icon: mascot(),
      title: .init(text: window ? text("shield.window.title") : String(format: text("shield.title"), name), color: .white),
      // Do not claim that coins or tomorrow can override a parent's manual block.
      subtitle: .init(text: text(window ? "shield.window.body" : "shield.body"), color: .white.withAlphaComponent(0.78)),
      primaryButtonLabel: .init(text: opensSafini ? text("shield.open") : text("shield.close"), color: pineDeep),
      primaryButtonBackgroundColor: sand,
      secondaryButtonLabel: opensSafini ? .init(text: text("shield.close"), color: .white) : nil)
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
    configuration(name: application.localizedDisplayName)
  }
  override func configuration(shielding application: Application, in category: ActivityCategory) -> ShieldConfiguration {
    configuration(name: application.localizedDisplayName, window: true)
  }
  override func configuration(shielding webDomain: WebDomain) -> ShieldConfiguration {
    configuration(name: text("shield.website"))
  }
  override func configuration(shielding webDomain: WebDomain, in category: ActivityCategory) -> ShieldConfiguration {
    configuration(name: text("shield.website"))
  }
}
