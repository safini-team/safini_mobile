import DeviceActivity

final class ScreenTimeMonitor: DeviceActivityMonitor {
  override func intervalDidStart(for activity: DeviceActivityName) {
    super.intervalDidStart(for: activity)
    if activity.rawValue.hasPrefix("safini.sync.") {
      PolicySync.fetchAndApplyWaiting()
      PolicySync.uploadUsageWaiting(force: true)
      return
    }
    guard activity == ScreenTimeStore.activity else { return }
    // Date-scoped thresholds reset naturally; manual blocks and zero limits
    // continue, while yesterday's earned minutes no longer extend the cap.
    let store = ScreenTimeStore()
    store.pruneThresholds()
    store.refreshShields()
  }
  override func eventDidReachThreshold(_ event: DeviceActivityEvent.Name, activity: DeviceActivityName) {
    super.eventDidReachThreshold(event, activity: activity)
    if activity == ScreenTimeStore.usageActivity {
      ScreenTimeStore().recordUsage(event)
      PolicySync.uploadUsageWaiting()
      return
    }
    guard activity == ScreenTimeStore.activity else { return }
    ScreenTimeStore().record(event)
  }
}
