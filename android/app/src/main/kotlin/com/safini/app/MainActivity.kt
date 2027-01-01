package com.safini.app

import android.app.admin.DevicePolicyManager
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import com.google.android.gms.common.api.ResolvableApiException
import com.google.android.gms.location.LocationRequest
import com.google.android.gms.location.LocationServices
import com.google.android.gms.location.LocationSettingsRequest
import com.google.android.gms.location.Priority
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {
    /** Waiting for the parent's answer to the "turn on location" dialog. */
    private var locationAnswer: MethodChannel.Result? = null

    /** True once location is on. False when refused, or when this phone cannot ask in place. */
    private fun turnOnLocation(result: MethodChannel.Result) {
        if (LocationSharing.enabled(this)) { result.success(true); return }
        locationAnswer?.success(false)
        locationAnswer = result
        val request = LocationSettingsRequest.Builder()
            .addLocationRequest(LocationRequest.Builder(Priority.PRIORITY_HIGH_ACCURACY, 1000L).build())
            .setAlwaysShow(true)
            .build()
        LocationServices.getSettingsClient(this).checkLocationSettings(request)
            .addOnSuccessListener { answerLocation(true) }
            .addOnFailureListener { error ->
                val asked = error is ResolvableApiException &&
                    runCatching { error.startResolutionForResult(this, TURN_ON_LOCATION) }.isSuccess
                if (!asked) answerLocation(false)
            }
    }

    private fun answerLocation(on: Boolean) {
        locationAnswer?.success(on)
        locationAnswer = null
    }

    @Deprecated("The dialog above still answers this way.")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == TURN_ON_LOCATION) { answerLocation(resultCode == RESULT_OK); return }
        @Suppress("DEPRECATION")
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Before the first push can arrive; the manifest names the protection
        // channel as FCM's fallback for anything posted earlier.
        PushNotifications.createChannels(this)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.safini.app/notifications")
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "show" -> {
                            PushNotifications.show(
                                this,
                                call.argument<String>("messageId")!!,
                                call.argument<String>("title") ?: "",
                                call.argument<String>("body") ?: "",
                                call.argument<String>("channelId"),
                                call.argument<String>("tag"),
                                call.argument<String>("imageUrl"),
                            )
                            result.success(null)
                        }
                        "enabled" -> result.success(PushNotifications.enabled(this))
                        "openSettings" -> { PushNotifications.openSettings(this); result.success(null) }
                        else -> result.notImplemented()
                    }
                } catch (e: Exception) { result.error("notifications", e.message, null) }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.safini.app/app_block")
            .setMethodCallHandler { call, result ->
                try {
                    val client = EnforcementClient(this)
                    when (call.method) {
                        "hasUsageAccess" -> result.success(usageAccess(this))
                        "hasOverlayPermission" -> result.success(Settings.canDrawOverlays(this))
                        "requestUsageAccess" -> {
                            startActivity(Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS)); result.success(null)
                        }
                        "requestOverlayPermission" -> {
                            startActivity(Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION, Uri.parse("package:$packageName")))
                            result.success(null)
                        }
                        "requestBatterySettings" -> {
                            startActivity(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)); result.success(null)
                        }
                        "batteryStepNeeded" -> result.success(batteryStepNeeded(this))
                        "skipBatteryStep" -> { skipBatteryStep(this); result.success(null) }
                        "hasBatteryExemption" -> result.success(batteryUnrestricted(this))
                        "requestBatteryExemption" -> {
                            // The one-tap system dialog; some OEM builds drop it, so fall back to the list.
                            val asked = runCatching {
                                startActivity(Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS, Uri.parse("package:$packageName")))
                            }.isSuccess
                            if (!asked) startActivity(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS))
                            result.success(null)
                        }
                        // Location sharing (SAF-362): asked only once a parent turned it on.
                        "locationSharing" -> result.success(LocationSharing.sharing(EnforcementStore(this)))
                        "hasLocationPermission" -> result.success(LocationSharing.hasPermission(this))
                        "requestLocationPermission" -> {
                            requestPermissions(arrayOf(
                                android.Manifest.permission.ACCESS_FINE_LOCATION,
                                android.Manifest.permission.ACCESS_COARSE_LOCATION,
                            ), 4713)
                            result.success(null)
                        }
                        "hasBackgroundLocation" -> result.success(LocationSharing.hasBackground(this))
                        "requestBackgroundLocation" -> {
                            // Android 11+ shows no dialog for this: the request opens the
                            // app's location page, where the child picks "Allow all the time".
                            if (Build.VERSION.SDK_INT >= 29) {
                                requestPermissions(arrayOf(android.Manifest.permission.ACCESS_BACKGROUND_LOCATION), 4714)
                            }
                            result.success(null)
                        }
                        "isLocationEnabled" -> result.success(LocationSharing.enabled(this))
                        // The parent's "my location" button on the map: one fix, shown on
                        // this phone only, never sent anywhere (SAF-362).
                        "currentLocation" -> {
                            if (!LocationSharing.hasPermission(this)) {
                                result.error("permission", "Location is not allowed.", null)
                            } else {
                                @Suppress("MissingPermission")
                                com.google.android.gms.location.LocationServices.getFusedLocationProviderClient(this)
                                    .getCurrentLocation(com.google.android.gms.location.Priority.PRIORITY_HIGH_ACCURACY, null)
                                    .addOnSuccessListener { location ->
                                        result.success(location?.let {
                                            mapOf("lat" to it.latitude, "lng" to it.longitude)
                                        })
                                    }
                                    .addOnFailureListener { result.error("location", it.message, null) }
                            }
                        }
                        // A build without MAPS_API_KEY shows the map's "not available" state instead of a grey map.
                        "hasMapsKey" -> result.success(BuildConfig.HAS_MAPS_KEY)
                        // Google's own "turn on location" dialog, over the app.
                        "turnOnLocation" -> turnOnLocation(result)
                        "openLocationSettings" -> {
                            startActivity(Intent(Settings.ACTION_LOCATION_SOURCE_SETTINGS)); result.success(null)
                        }
                        "needsAutostart" -> result.success(!Autostart.confirmed(this))
                        "openAutostart" -> { Autostart.open(this); result.success(null) }
                        "confirmAutostart" -> { Autostart.confirm(this); result.success(null) }
                        "hasDeviceAdmin" -> result.success(SafiniDeviceAdminReceiver.isActive(this))
                        "requestDeviceAdmin" -> {
                            startActivity(
                                Intent(DevicePolicyManager.ACTION_ADD_DEVICE_ADMIN)
                                    .putExtra(DevicePolicyManager.EXTRA_DEVICE_ADMIN, SafiniDeviceAdminReceiver.component(this))
                                    .putExtra(DevicePolicyManager.EXTRA_ADD_EXPLANATION, getString(R.string.device_admin_explanation))
                            )
                            result.success(null)
                        }
                        "isConfigured" -> result.success(client.configured(call.argument<String>("childId")!!))
                        "configure" -> {
                            val childId = call.argument<String>("childId")!!
                            if (client.childId() != childId) {
                                AppBlockForegroundService.instance?.shutdown()
                                EnforcementStore(this).clear()
                                LocationSharing.clear(this)
                            }
                            client.configure(call.argument<String>("baseUrl")!!, childId,
                                call.argument<String>("token")!!, call.argument<String>("expiresAt")!!)
                            call.argument<String>("language")?.let { EnforcementStore(this).language = it }
                            result.success(null)
                        }
                        "syncNow", "startService" -> {
                            if (!usageAccess(this) || !Settings.canDrawOverlays(this)) {
                                result.error("permissions", "Grant both app-limit permissions.", null)
                            } else {
                                if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission(android.Manifest.permission.POST_NOTIFICATIONS) != android.content.pm.PackageManager.PERMISSION_GRANTED) {
                                    requestPermissions(arrayOf(android.Manifest.permission.POST_NOTIFICATIONS), 4711)
                                }
                                startForegroundService(Intent(this, AppBlockForegroundService::class.java))
                                Watchdog.schedule(this)
                                syncWhenStarted(result, 0)
                            }
                        }
                        "purchaseTime" -> {
                            val service = AppBlockForegroundService.instance
                            if (service == null) result.error("service", "Connect app limits first.", null)
                            else service.purchaseTime(call.argument<String>("slug")!!,
                                call.argument<Int>("cost")!!, call.argument<Int>("minutes")!!) { snapshot, error ->
                                if (error == null) result.success(snapshot.toString()) else result.error("purchase", error.message, null)
                            }
                        }
                        "isRunning" -> result.success(AppBlockForegroundService.instance != null)
                        "hasSnapshot" -> result.success(EnforcementStore(this).snapshot.has("usage_date"))
                        "setLanguage" -> { EnforcementStore(this).language = call.argument<String>("language") ?: "en"; result.success(null) }
                        "stopService" -> {
                            AppBlockForegroundService.instance?.shutdown()
                            EnforcementStore(this).clear()
                            LocationSharing.clear(this)
                            // Sign-out is the sanctioned way off: drop admin so the
                            // app uninstalls normally again.
                            SafiniDeviceAdminReceiver.deactivate(this)
                            // Best effort remote revocation; local cleanup must also work offline.
                            Thread {
                                runCatching { client.request("/session", null, "DELETE") }
                                client.clear()
                                runOnUiThread { result.success(null) }
                            }.start()
                        }
                        "installedApps" -> inBackground(result) { AppIcons.installedApps(this) }
                        "syncInstalledApps" -> inBackground(result) {
                            InstalledAppsSync.uploadIfDue(this, client, EnforcementStore(this))
                        }
                        "appIcon" -> {
                            val app = call.argument<String>("packageName")!!
                            inBackground(result) { AppIcons.icon(this, app) }
                        }
                        else -> result.notImplemented()
                    }
                } catch (e: Exception) { result.error("enforcement", e.message, null) }
            }
    }
    private fun syncWhenStarted(result: MethodChannel.Result, attempt: Int) {
        val service = AppBlockForegroundService.instance
        if (service != null) service.syncNow { error ->
            if (error == null) result.success(null) else result.error("sync", error.message, null)
        } else if (attempt < 30) Handler(Looper.getMainLooper()).postDelayed({ syncWhenStarted(result, attempt+1) },100)
        else result.error("service", "Unable to start app limits.", null)
    }

    /** Icons take a second or two for a full phone; never on the UI thread. */
    private fun inBackground(result: MethodChannel.Result, work: () -> Any?) {
        iconWorkers.execute {
            val outcome = runCatching(work)
            runOnUiThread {
                outcome.fold({ result.success(it) }, { result.error("apps", it.message, null) })
            }
        }
    }

    private companion object {
        private const val TURN_ON_LOCATION = 4715
        /** Two, so a single icon for a tile does not queue behind a full sync. */
        val iconWorkers: ExecutorService = Executors.newFixedThreadPool(2)
    }
}
