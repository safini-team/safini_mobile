import ManagedSettings
import ManagedSettingsUI
import UIKit

/// Keep this extension self-contained: no policy, tokens, reports or networking.
final class ShieldConfigurationExtension: ShieldConfigurationDataSource {
  private func configuration() -> ShieldConfiguration {
    // Pine & Sand tokens from Flutter's AppColors, used by Apple's shield UI.
    let pine = UIColor(red: 26 / 255, green: 92 / 255, blue: 74 / 255, alpha: 1)
    let ink = UIColor(red: 12 / 255, green: 35 / 255, blue: 28 / 255, alpha: 1)
    let sand = UIColor(red: 247 / 255, green: 245 / 255, blue: 240 / 255, alpha: 1)
    let icon = UIImage(systemName: "hourglass.circle.fill")?
      .withTintColor(pine, renderingMode: .alwaysOriginal)
    return ShieldConfiguration(
      backgroundBlurStyle: nil,
      backgroundColor: sand,
      icon: icon,
      title: .init(text: NSLocalizedString("shield.title", comment: "Safini shield title"), color: ink),
      subtitle: .init(text: NSLocalizedString("shield.body", comment: "How to get help with an app limit"), color: ink),
      primaryButtonLabel: .init(text: NSLocalizedString("shield.close", comment: "Close the restricted app"), color: .white),
      primaryButtonBackgroundColor: pine)
  }

  override func configuration(shielding application: Application) -> ShieldConfiguration { configuration() }
  override func configuration(shielding application: Application, in category: ActivityCategory) -> ShieldConfiguration { configuration() }
  override func configuration(shielding webDomain: WebDomain) -> ShieldConfiguration { configuration() }
  override func configuration(shielding webDomain: WebDomain, in category: ActivityCategory) -> ShieldConfiguration { configuration() }
}
