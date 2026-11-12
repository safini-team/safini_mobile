import DeviceActivity
import Foundation

final class ScreenTimeMonitor: DeviceActivityMonitor {
  override func intervalDidStart(for activity: DeviceActivityName) {
    super.intervalDidStart(for: activity)
    if ScreenTimeStore.isWindow(activity) { return refreshWindow() }
    guard activity == ScreenTimeStore.activity else { return }
    // Date-scoped thresholds reset naturally; manual blocks and zero limits
    // continue, while yesterday's earned minutes no longer extend the cap.
    ScreenTimeStore().refreshShields()
  }
  override func intervalDidEnd(for activity: DeviceActivityName) {
    super.intervalDidEnd(for: activity)
    if ScreenTimeStore.isWindow(activity) { refreshWindow() }
  }
  /// A callback delivered a moment early must still land on the right side of
  /// the window's start or end minute.
  private func refreshWindow() {
    ScreenTimeStore().refreshShields(at: Date().addingTimeInterval(2))
  }
  override func eventDidReachThreshold(_ event: DeviceActivityEvent.Name, activity: DeviceActivityName) {
    super.eventDidReachThreshold(event, activity: activity)
    guard activity == ScreenTimeStore.activity else { return }
    ScreenTimeStore().record(event)
  }
}
