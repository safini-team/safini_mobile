import CoreLocation
import Flutter

/// The parent's own place for the map's "my location" button (SAF-362).
/// One fix on request, handed to Dart and kept nowhere: never stored, never
/// sent. "While using" only; the parent's map needs no background location.
final class ParentLocator: NSObject, CLLocationManagerDelegate {
  private static let fixTimeout: TimeInterval = 15

  private let manager = CLLocationManager()
  private var permissionWaiters: [FlutterResult] = []
  private var fixWaiters: [FlutterResult] = []
  private var timeout: DispatchWorkItem?

  override init() {
    super.init()
    manager.delegate = self
    manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
  }

  /// "granted" | "denied" | "notDetermined" | "off" (Location Services are off
  /// for the whole phone).
  func status(result: @escaping FlutterResult) {
    let authorization = manager.authorizationStatus
    // locationServicesEnabled() can block, and iOS warns on the main thread.
    DispatchQueue.global(qos: .userInitiated).async {
      let enabled = CLLocationManager.locationServicesEnabled()
      DispatchQueue.main.async {
        result(Self.name(authorization, enabled: enabled))
      }
    }
  }

  /// Answers once the parent has answered the system prompt, or at once when
  /// there is nothing left to ask.
  func requestPermission(result: @escaping FlutterResult) {
    guard manager.authorizationStatus == .notDetermined else {
      result(nil)
      return
    }
    permissionWaiters.append(result)
    manager.requestWhenInUseAuthorization()
  }

  /// `["lat": Double, "lng": Double]`, or nil when the phone has no fix.
  func currentLocation(result: @escaping FlutterResult) {
    guard Self.isGranted(manager.authorizationStatus) else {
      result(FlutterError(code: "permission", message: "Location is not allowed", details: nil))
      return
    }
    fixWaiters.append(result)
    guard fixWaiters.count == 1 else { return }
    let timeout = DispatchWorkItem { [weak self] in self?.finish(nil) }
    self.timeout = timeout
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.fixTimeout, execute: timeout)
    manager.requestLocation()
  }

  func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
    guard manager.authorizationStatus != .notDetermined else { return }
    let waiters = permissionWaiters
    permissionWaiters = []
    waiters.forEach { $0(nil) }
  }

  func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    guard let here = locations.last?.coordinate else { return }
    finish(["lat": here.latitude, "lng": here.longitude])
  }

  func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
    finish(nil)
  }

  private func finish(_ fix: [String: Double]?) {
    timeout?.cancel()
    timeout = nil
    manager.stopUpdatingLocation()
    let waiters = fixWaiters
    fixWaiters = []
    waiters.forEach { $0(fix) }
  }

  private static func isGranted(_ status: CLAuthorizationStatus) -> Bool {
    status == .authorizedWhenInUse || status == .authorizedAlways
  }

  private static func name(_ status: CLAuthorizationStatus, enabled: Bool) -> String {
    guard enabled else { return "off" }
    if isGranted(status) { return "granted" }
    return status == .notDetermined ? "notDetermined" : "denied"
  }
}
