import FamilyControls
import FacebookCore
import Flutter
import GoogleMaps
import StoreKit
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private static let screenTimeChannelName = "com.safini.app/screen_time"
  private static let storeChannelName = "com.safini.app/store"
  private static let metaChannelName = "com.safini.app/meta_app_events"
  private static let mapsChannelName = "com.safini.app/maps"
  private static let installAttributionKey = "skan_install_attribution_sent"
  private var metaParentMode = false
  private var metaInitialized = false
  private var metaSessionGeneration = 0
  /// Made on the first "my location" tap, so a phone that never opens the
  /// parent's map never creates a location manager.
  private lazy var parentLocator = ParentLocator()

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    Self.reportInstallAttribution()
    if let key = Self.mapsKey { GMSServices.provideAPIKey(key) }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  /// The Google Maps key from `Secrets.xcconfig` (SAF-362). Nil when the build
  /// has none: the value is empty or still the unexpanded `$(MAPS_IOS_API_KEY)`.
  private static var mapsKey: String? {
    guard let key = Bundle.main.object(forInfoDictionaryKey: "GMSApiKey") as? String,
      !key.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
      !key.hasPrefix("$(")
    else { return nil }
    return key
  }

  /// Lets Apple send Meta an anonymous install postback for App promotion
  /// campaigns. Keep a single owner of SKAN conversion values: Meta's SKAN
  /// reporter is disabled. Retried on the next launch until it succeeds.
  private static func reportInstallAttribution() {
    let defaults = UserDefaults.standard
    guard !defaults.bool(forKey: installAttributionKey) else { return }
    SKAdNetwork.updatePostbackConversionValue(0, coarseValue: .low, lockWindow: false) { error in
      if error == nil {
        defaults.set(true, forKey: installAttributionKey)
      }
    }
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "SafiniScreenTime") {
      setUpScreenTimeChannel(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "SafiniStore") {
      setUpStoreChannel(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "SafiniMetaAppEvents") {
      setUpMetaChannel(messenger: registrar.messenger())
    }
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "SafiniMaps") {
      setUpMapsChannel(messenger: registrar.messenger())
    }
  }

  /// Tells Dart whether the parent's map can draw; without a key it shows
  /// "Map unavailable" instead of a grey GoogleMap.
  private func setUpMapsChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: Self.mapsChannelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      switch call.method {
      case "hasMapsKey":
        result(Self.mapsKey != nil)
      case "locationStatus", "requestLocationPermission", "currentLocation":
        guard let locator = self?.parentLocator else { result(nil); return }
        switch call.method {
        case "locationStatus": locator.status(result: result)
        case "requestLocationPermission": locator.requestPermission(result: result)
        default: locator.currentLocation(result: result)
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  /// The SDK is initialized only after an explicit parent choice or a restored
  /// parent account. Never pass account IDs, child data, or onboarding answers.
  private func setUpMetaChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: Self.metaChannelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { result(nil); return }
      switch call.method {
      case "setParentMode":
        guard let enabled = call.arguments as? Bool else {
          result(FlutterError(code: "invalid_mode", message: "Expected a boolean", details: nil))
          return
        }
        if self.metaParentMode != enabled { self.metaSessionGeneration += 1 }
        self.metaParentMode = enabled
        if enabled { self.activateMetaApp(result: result) } else { result(nil) }
      case "activateApp":
        self.activateMetaApp(result: result)
      case "logEvent":
        self.logMetaEvent(arguments: call.arguments as? [String: String] ?? [:])
        result(nil)
      case "reportTransaction":
        self.reportMetaTransaction(arguments: call.arguments as? [String: String] ?? [:], result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  private func logMetaEvent(arguments: [String: String]) {
    guard metaParentMode, metaInitialized else { return }
    var parameters = metaPaywallParameters(arguments)
    if let method = arguments["method"], ["apple", "google", "email"].contains(method) {
      parameters[AppEvents.ParameterName("auth_method")] = method
    }
    switch arguments["event"] {
    case "onboardingStep", "onboardingBack":
      let allowed: Set<String> = ["welcome", "child", "screenTime", "pain", "truth", "goals",
        "pace", "building", "plan", "howItWorks", "signIn"]
      guard let step = arguments["step"], allowed.contains(step) else { return }
      AppEvents.shared.logEvent(AppEvents.Name(arguments["event"] == "onboardingStep"
        ? "safini_onboarding_step" : "safini_onboarding_back"),
        parameters: [AppEvents.ParameterName("step"): step])
    case "onboardingCompleted":
      AppEvents.shared.logEvent(.completedTutorial)
    case "registrationCompleted":
      AppEvents.shared.logEvent(.completedRegistration)
    case "paywallViewed":
      AppEvents.shared.logEvent(.viewedContent, parameters: [.contentType: "subscription"])
    case "checkoutStarted", "planSelected":
      guard let product = arguments["productId"], !product.isEmpty, product.count <= 200 else { return }
      parameters[.contentID] = product
      parameters[.contentType] = "subscription"
      AppEvents.shared.logEvent(arguments["event"] == "checkoutStarted"
        ? .initiatedCheckout : AppEvents.Name("safini_plan_selected"), parameters: parameters)
    default:
      let names = [
        "authStarted": "safini_signin_started", "authCompleted": "safini_signin_completed",
        "authCancelled": "safini_signin_cancelled", "authFailed": "safini_signin_failed",
        "paywallExposure": "safini_paywall_exposure", "paywallClosed": "safini_paywall_closed",
        "checkoutCancelled": "safini_checkout_cancelled", "checkoutFailed": "safini_checkout_failed",
        "checkoutPending": "safini_checkout_pending", "restoreStarted": "safini_restore_started",
        "restoreCompleted": "safini_restore_completed", "restoreEmpty": "safini_restore_empty",
        "restoreFailed": "safini_restore_failed",
      ]
      guard let event = arguments["event"], let name = names[event] else { return }
      AppEvents.shared.logEvent(AppEvents.Name(name), parameters: parameters)
    }
  }

  private func metaPaywallParameters(_ arguments: [String: String]) -> [AppEvents.ParameterName: Any] {
    var parameters: [AppEvents.ParameterName: Any] = [:]
    if let offering = arguments["offering"], offering.count <= 100,
      offering.range(of: "^[A-Za-z0-9._-]+$", options: .regularExpression) != nil {
      parameters[AppEvents.ParameterName("paywall_offering")] = offering
    }
    for (key, allowed) in [
      "placement": ["onboarding", "free_limit", "settings", "fini_paused"],
      "layout": ["long", "short"], "renderer": ["native", "revenueCat"],
    ] {
      if let value = arguments[key], allowed.contains(value) {
        parameters[AppEvents.ParameterName("paywall_" + key)] = value
      }
    }
    return parameters
  }

  private func reportMetaTransaction(arguments: [String: String], result: @escaping FlutterResult) {
    guard metaParentMode, metaInitialized,
      let product = arguments["productId"],
      let rawID = arguments["transactionId"], let transactionID = UInt64(rawID)
    else { result(nil); return }
    let session = metaSessionGeneration
    Task { @MainActor [weak self] in
      guard let verification = await StoreKit.Transaction.latest(for: product),
        case .verified(let transaction) = verification,
        transaction.id == transactionID, transaction.productID == product,
        let self, self.metaParentMode, self.metaInitialized,
        self.metaSessionGeneration == session,
        let measurement = MetaPurchaseMeasurement.classify(
          price: transaction.price, currency: transaction.currency?.identifier,
          freeTrial: transaction.offer?.paymentMode == .freeTrial,
          subscription: transaction.productType == .autoRenewable,
          production: transaction.environment == .production,
          revoked: transaction.revocationDate != nil,
          purchased: transaction.ownershipType == .purchased)
      else { result(nil); return }
      let key = "meta_reported_store_transactions_v1"
      var reported = UserDefaults.standard.stringArray(forKey: key) ?? []
      guard !reported.contains(rawID) else { result(nil); return }
      reported.append(rawID)
      UserDefaults.standard.set(Array(reported.suffix(1000)), forKey: key)
      var parameters = self.metaPaywallParameters(arguments)
      parameters[.contentID] = product
      switch measurement {
      case .trial:
        AppEvents.shared.logEvent(.startTrial, parameters: parameters)
      case .paid(let amount, let currency, let subscription):
        parameters[.currency] = currency
        if subscription {
          AppEvents.shared.logEvent(.subscribe, valueToSum: amount, parameters: parameters)
        } else {
          AppEvents.shared.logPurchase(amount: amount, currency: currency, parameters: parameters)
        }
      }
      result(nil)
    }
  }

  private func activateMetaApp(result: FlutterResult) {
    guard metaParentMode else { result(nil); return }
    guard let token = Bundle.main.object(forInfoDictionaryKey: "FacebookClientToken") as? String,
      !token.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
      !token.contains("$(")
    else {
      result(FlutterError(code: "meta_configuration_missing",
        message: "Meta Client Token is not configured", details: nil))
      return
    }
    if !metaInitialized {
      ApplicationDelegate.shared.application(UIApplication.shared, didFinishLaunchingWithOptions: nil)
      Settings.shared.isAutoLogAppEventsEnabled = false
      Settings.shared.isAdvertiserIDCollectionEnabled = false
      Settings.shared.isSKAdNetworkReportEnabled = false
      Settings.shared.isEventDataUsageLimited = true
      metaInitialized = true
    }
    // activateApp publishes the install once and records app activation even
    // with automatic logging disabled. IDFA collection remains disabled.
    AppEvents.shared.activateApp()
    result(nil)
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
      case "usageTracking":
        do {
          let enabled = (call.arguments as? [String: Any])?["enabled"] as? Bool
          result(try manager.usageTracking(enabled))
        } catch { result(FlutterError(code: "usage_failed", message: error.localizedDescription, details: nil)) }
      case "releaseStatus":
        manager.whenAuthorizationSettled { result(manager.releaseStatus()) }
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
