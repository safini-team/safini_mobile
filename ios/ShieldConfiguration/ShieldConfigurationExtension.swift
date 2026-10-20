import ManagedSettings
import ManagedSettingsUI
import UIKit

/// Keep this extension self-contained: no policy, tokens, reports or networking.
final class ShieldConfigurationExtension: ShieldConfigurationDataSource {
  private func configuration() -> ShieldConfiguration {
    // Apple renders the shield in its own appearance, independently of Flutter.
    // Semantic colors keep the copy readable when the host uses Dark Mode.
    let pine = UIColor(red: 26 / 255, green: 92 / 255, blue: 74 / 255, alpha: 1)
    let icon = UIImage(systemName: "hourglass.circle.fill")?
      .withTintColor(.label, renderingMode: .alwaysOriginal)
    return ShieldConfiguration(
      backgroundBlurStyle: .systemMaterial,
      backgroundColor: .systemBackground,
      icon: icon,
      title: .init(text: NSLocalizedString("shield.title", comment: "Safini shield title"), color: .label),
      subtitle: .init(text: NSLocalizedString("shield.body", comment: "How to get help with an app limit"), color: .secondaryLabel),
      primaryButtonLabel: .init(text: NSLocalizedString("shield.close", comment: "Close the restricted app"), color: .white),
      primaryButtonBackgroundColor: pine)
  }

  override func configuration(shielding application: Application) -> ShieldConfiguration { configuration() }
  override func configuration(shielding application: Application, in category: ActivityCategory) -> ShieldConfiguration { configuration() }
  override func configuration(shielding webDomain: WebDomain) -> ShieldConfiguration { configuration() }
  override func configuration(shielding webDomain: WebDomain, in category: ActivityCategory) -> ShieldConfiguration { configuration() }
}
