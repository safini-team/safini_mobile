import FamilyControls
import Flutter
import StoreKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private static let screenTimeChannelName = "com.safini.app/screen_time"
  private static let storeChannelName = "com.safini.app/store"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "SafiniScreenTime") {
      setUpScreenTimeChannel(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "SafiniStore") {
      setUpStoreChannel(messenger: registrar.messenger())
    }
  }

  /// Apple's own subscription sheet, inside the app (SAF-309). It shows the
  /// Apple ID the App Store buys with, sandbox included; the App Store link
  /// only ever shows the real Apple ID.
  private func setUpStoreChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: Self.storeChannelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "showManageSubscriptions" else {
        result(FlutterMethodNotImplemented)
        return
      }
      Task { @MainActor in
        guard
          let scene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first(where: { $0.activationState == .foregroundActive })
        else {
          result(FlutterError(code: "no_scene", message: "No active window", details: nil))
          return
        }
        do {
          try await AppStore.showManageSubscriptions(in: scene)
          result(nil)
        } catch {
          result(
            FlutterError(code: "manage_failed", message: error.localizedDescription, details: nil))
        }
      }
    }
  }

  /// Bridges Dart's `ScreenTimeService` to the native `ScreenTimeManager`.
  private func setUpScreenTimeChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: Self.screenTimeChannelName,
      binaryMessenger: messenger
    )
    channel.setMethodCallHandler { call, result in
      let manager = ScreenTimeManager.shared
      switch call.method {
      case "publishShieldContent":
        result(manager.publishShieldContent(call.arguments as? [String: Any] ?? [:]))
      case "shieldAppDetails":
        let arguments = call.arguments as? [String: Any] ?? [:]
        result(manager.shieldAppDetails(childId: arguments["child_id"] as? String ?? "",
          slug: arguments["app_slug"] as? String ?? ""))
      case "takeShieldOpen":
        result(manager.takeShieldOpen(childId: (call.arguments as? [String: Any])?["child_id"] as? String ?? ""))
      case "endShieldPresentationSession":
        manager.cancelAuthorizedUsage()
        ShieldPresentationStore.shared.endSession()
        result(nil)
      case "cancelAuthorizedUsage":
        manager.cancelAuthorizedUsage()
        result(nil)
      case "authorizedUsage":
        let arguments = call.arguments as? [String: Any] ?? [:]
        manager.authorizedUsage(childId: arguments["child_id"] as? String ?? "",
          familyTimeZone: arguments["family_timezone"] as? String ?? "") { outcome in
          switch outcome {
          case .success(let snapshot): result(snapshot)
          case .failure: result(FlutterError(code: "usage_failed", message: "Unable to read authorized activity.", details: nil))
          }
        }
      case "installedAppInventory":
        let childId = (call.arguments as? [String: Any])?["child_id"] as? String ?? ""
        manager.installedAppInventory(childId: childId) { outcome in
          switch outcome {
          case .success(let inventory): result(inventory)
          case .failure: result(FlutterError(code: "inventory_failed", message: "Unable to read this child's installed apps.", details: nil))
          }
        }
      case "bindAppInventory":
        do {
          let arguments = call.arguments as? [String: Any] ?? [:]
          guard let apps = arguments["apps"] as? [[String: String]] else { throw ScreenTimeError.invalidSelection }
          try manager.bindAppInventory(childId: arguments["child_id"] as? String ?? "",
            apps: apps)
          result(manager.releaseStatus())
        } catch { result(FlutterError(code: "inventory_failed", message: "Unable to link installed apps.", details: nil)) }
      case "configurePolicy":
        do {
          let data = try JSONSerialization.data(withJSONObject: call.arguments ?? [:])
          try manager.configurePolicy(data)
          result(manager.releaseStatus())
        } catch { result(FlutterError(code: "policy_failed", message: error.localizedDescription, details: nil)) }
      case "releaseStatus":
        result(manager.releaseStatus())
      case "selectRule":
        let slug = (call.arguments as? [String: Any])?["slug"] as? String ?? ""
        manager.selectRule(slug) { outcome in
          switch outcome {
          case .success: result(manager.releaseStatus())
          case .failure(let error):
            result(FlutterError(code: (error as? ScreenTimeError)?.bridgeCode ?? "selection_failed",
              message: error.localizedDescription, details: nil))
          }
        }
      case "showReport":
        do { try manager.showReport(call.arguments as? [String: String] ?? [:]); result(nil) }
        catch { result(FlutterError(code: "report_failed", message: error.localizedDescription, details: nil)) }
      case "authorizationStatus":
        result(manager.authorizationStatus())

      case "requestAuthorization":
        let member =
          (call.arguments as? [String: Any])?["member"] as? String ?? "individual"
        manager.requestAuthorization(member: member) { outcome in
          switch outcome {
          case .success(let status):
            result(status)
          case .failure(let error):
            let ns = error as NSError
            result(
              FlutterError(
                code: Self.familyControlsCode(error),
                message: error.localizedDescription,
                details: ["domain": ns.domain, "code": ns.code]
              )
            )
          }
        }

      case "presentPicker":
        manager.presentPicker { outcome in
          switch outcome {
          case .success(let counts):
            result(counts)
          case .failure(let error):
            result(
              FlutterError(
                code: "picker_failed",
                message: error.localizedDescription,
                details: nil
              )
            )
          }
        }

      case "applyShield":
        result(manager.applyShield())

      case "clearShield":
        manager.clearShield()
        result(nil)

      case "selectionCounts":
        result(manager.selectionCounts())

      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  /// A stable code for the Dart bridge, matched on the `FamilyControlsError`
  /// case itself.
  ///
  /// Do not read `NSError.code` against a hand-written table. Those raw values
  /// are only the declaration order of `FamilyControlsError`, which is
  /// `restricted, unavailable, invalidAccountType, invalidArgument,
  /// authorizationConflict, authorizationCanceled, networkError, ...`. The old
  /// table began at `invalidAccountType`, so every error was reported one case
  /// off: App Review hit `invalidAccountType` on 2026-09-15 and was shown the
  /// "rebuild with Family Controls in the signed app" text meant for
  /// `unavailable`.
  ///
  /// The message stays Apple's own `errorDescription`; Dart localizes off the
  /// code and only falls back to this text for an unrecognized one.
  private static func familyControlsCode(_ error: Error) -> String {
    guard let error = error as? FamilyControlsError else {
      return "authorization_failed"
    }
    switch error {
    case .restricted: return "restricted"
    case .unavailable: return "unavailable"
    case .invalidAccountType: return "invalid_account"
    case .invalidArgument: return "invalid_argument"
    case .authorizationConflict: return "authorization_conflict"
    case .authorizationCanceled: return "canceled"
    case .networkError: return "network"
    default: return "authorization_failed"
    }
  }
}
