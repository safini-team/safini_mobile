package com.safini.app

import android.Manifest
import android.annotation.SuppressLint
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.location.Location
import android.location.LocationManager
import android.os.Build
import android.os.Looper
import com.google.android.gms.location.Geofence
import com.google.android.gms.location.GeofencingEvent
import com.google.android.gms.location.GeofencingRequest
import com.google.android.gms.location.LocationCallback
import com.google.android.gms.location.LocationRequest
import com.google.android.gms.location.LocationResult
import com.google.android.gms.location.LocationServices
import com.google.android.gms.location.Priority
import org.json.JSONArray
import org.json.JSONObject
import java.time.Instant

/**
 * Location sharing for the parent's map (SAF-362). A parent turns it on per
 * child; the phone learns that from the sync snapshot (`location_sharing`) and
 * only then asks for, reads or sends anything.
 *
 * A point is kept when the child has moved at least 30 m and further than the
 * fix's own accuracy, so a phone lying on a desk indoors does not draw a
 * scribble. Points and safe zone crossings queue here while offline and leave
 * in batches; the server keys both by when they happened, so a retry adds
 * nothing twice.
 */
object LocationSharing {
    const val MIN_STEP_METERS = 30f
    private const val QUEUE_CAP = 2000
    private const val BATCH = 500

    private fun prefs(context: Context) = context.createDeviceProtectedStorageContext()
        .getSharedPreferences("safini_location_v1", Context.MODE_PRIVATE)

    fun sharing(store: EnforcementStore): Boolean = store.snapshot.optBoolean("location_sharing", false)

    fun hasPermission(context: Context): Boolean =
        granted(context, Manifest.permission.ACCESS_FINE_LOCATION) ||
            granted(context, Manifest.permission.ACCESS_COARSE_LOCATION)

    /** "Allow all the time". Below Android 10 the foreground grant covers it. */
    fun hasBackground(context: Context): Boolean =
        if (Build.VERSION.SDK_INT >= 29) granted(context, Manifest.permission.ACCESS_BACKGROUND_LOCATION)
        else hasPermission(context)

    fun enabled(context: Context): Boolean =
        context.getSystemService(LocationManager::class.java)?.isLocationEnabled == true

    /** Everything the map needs: the child can share right now. */
    fun ready(context: Context): Boolean = hasPermission(context) && hasBackground(context) && enabled(context)

    private fun granted(context: Context, permission: String) =
        context.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED

    /**
     * The heartbeat's three flags. Null while sharing is off, and until the
     * child has granted location once after a parent turned it on: setup is
     * not a switch the child flipped, so it must not alert the parent.
     */
    fun flags(context: Context, store: EnforcementStore): Triple<Any, Any, Any> {
        val prefs = prefs(context)
        if (!sharing(store)) {
            prefs.edit().putBoolean("seen", false).apply()
            return Triple(JSONObject.NULL, JSONObject.NULL, JSONObject.NULL)
        }
        if (hasPermission(context)) prefs.edit().putBoolean("seen", true).apply()
        if (!prefs.getBoolean("seen", false)) return Triple(JSONObject.NULL, JSONObject.NULL, JSONObject.NULL)
        return Triple(enabled(context), hasPermission(context), hasBackground(context))
    }

    // ── queue ────────────────────────────────────────────────────────────

    @Synchronized
    private fun append(context: Context, key: String, item: JSONObject) {
        val prefs = prefs(context)
        val queue = JSONArray(prefs.getString(key, "[]"))
        queue.put(item)
        // A phone offline for days keeps the newest; the server drops points over 30 days old anyway.
        val trimmed = if (queue.length() <= QUEUE_CAP) queue
        else JSONArray().also { for (i in queue.length()-QUEUE_CAP until queue.length()) it.put(queue.get(i)) }
        prefs.edit().putString(key, trimmed.toString()).apply()
    }

    @Synchronized
    private fun peek(context: Context, key: String): JSONArray {
        val queue = JSONArray(prefs(context).getString(key, "[]"))
        return JSONArray().also { for (i in 0 until minOf(queue.length(), BATCH)) it.put(queue.get(i)) }
    }

    /** Drops what was sent; anything queued meanwhile stays. */
    @Synchronized
    private fun drop(context: Context, key: String, sent: Int) {
        val prefs = prefs(context)
        val queue = JSONArray(prefs.getString(key, "[]"))
        val rest = JSONArray().also { for (i in sent until queue.length()) it.put(queue.get(i)) }
        prefs.edit().putString(key, rest.toString()).apply()
    }

    @Synchronized
    fun clear(context: Context) { prefs(context).edit().clear().commit() }

    /** The fix, if the child moved far enough since the last kept one. */
    fun accept(context: Context, location: Location) {
        val prefs = prefs(context)
        if (prefs.contains("last_lat")) {
            val last = Location("safini").apply {
                latitude = prefs.getFloat("last_lat", 0f).toDouble()
                longitude = prefs.getFloat("last_lng", 0f).toDouble()
            }
            val step = maxOf(MIN_STEP_METERS, if (location.hasAccuracy()) location.accuracy else 0f)
            if (location.distanceTo(last) < step) return
        }
        prefs.edit().putFloat("last_lat", location.latitude.toFloat())
            .putFloat("last_lng", location.longitude.toFloat()).apply()
        append(context, "points", JSONObject()
            .put("lat", location.latitude).put("lng", location.longitude)
            .put("accuracy_m", if (location.hasAccuracy()) location.accuracy.toDouble() else JSONObject.NULL)
            .put("recorded_at", Instant.ofEpochMilli(location.time).toString()))
    }

    fun crossed(context: Context, zoneId: String, kind: String, at: Long) {
        append(context, "zone_events", JSONObject().put("zone_id", zoneId).put("kind", kind)
            .put("recorded_at", Instant.ofEpochMilli(at).toString()))
    }

    /** Sends the queues. Network thread only. A failure keeps them for the next try. */
    fun flush(context: Context, client: EnforcementClient) {
        for ((key, path, field) in listOf(
            Triple("points", "/locations", "points"),
            Triple("zone_events", "/zone-events", "events"),
        )) {
            val batch = peek(context, key)
            if (batch.length() == 0) continue
            runCatching { client.request(path, JSONObject().put(field, batch)) }
                .onSuccess { drop(context, key, batch.length()) }
        }
    }

    // ── safe zones ───────────────────────────────────────────────────────

    private fun zonesIntent(context: Context): PendingIntent = PendingIntent.getBroadcast(
        context, 4712, Intent(context, SafeZoneReceiver::class.java),
        // Geofencing fills the intent in, so it has to be mutable.
        PendingIntent.FLAG_UPDATE_CURRENT or (if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0),
    )

    /** Geofences vanish on reboot and when location goes off; the next [watchZones] adds them back. */
    fun forgetZones(context: Context) { prefs(context).edit().remove("zones_key").apply() }

    /** Watches exactly the snapshot's zones, or none while sharing is off or not allowed. */
    @SuppressLint("MissingPermission")
    fun watchZones(context: Context, store: EnforcementStore) {
        val zones = if (sharing(store) && ready(context)) store.snapshot.optJSONArray("safe_zones") ?: JSONArray() else JSONArray()
        val key = zones.toString()
        val prefs = prefs(context)
        if (prefs.getString("zones_key", null) == key) return
        val client = LocationServices.getGeofencingClient(context)
        client.removeGeofences(zonesIntent(context)).addOnCompleteListener {
            if (zones.length() == 0) { prefs.edit().putString("zones_key", key).apply(); return@addOnCompleteListener }
            val fences = (0 until zones.length()).map { i ->
                val zone = zones.getJSONObject(i)
                Geofence.Builder().setRequestId(zone.getString("id"))
                    .setCircularRegion(zone.getDouble("lat"), zone.getDouble("lng"), zone.getDouble("radius_m").toFloat())
                    .setExpirationDuration(Geofence.NEVER_EXPIRE)
                    .setTransitionTypes(Geofence.GEOFENCE_TRANSITION_ENTER or Geofence.GEOFENCE_TRANSITION_EXIT)
                    .build()
            }
            // No initial trigger: a zone drawn around where the child already is is not an arrival.
            val request = GeofencingRequest.Builder().setInitialTrigger(0).addGeofences(fences).build()
            runCatching {
                client.addGeofences(request, zonesIntent(context))
                    .addOnSuccessListener { prefs.edit().putString("zones_key", key).apply() }
            }
        }
    }
}

/** Fused location while the service runs and sharing is on and allowed. */
class LocationTracker(private val context: Context) {
    private val fused = LocationServices.getFusedLocationProviderClient(context)
    private var callback: LocationCallback? = null
    val running get() = callback != null

    fun update(store: EnforcementStore) {
        if (LocationSharing.sharing(store) && LocationSharing.hasPermission(context) && LocationSharing.enabled(context)) start()
        else stop()
    }

    @SuppressLint("MissingPermission")
    private fun start() {
        if (callback != null) return
        // Balanced power: Wi-Fi and cell first, GPS only when it must. The
        // distance filter means a still phone gets almost no fixes at all.
        val request = LocationRequest.Builder(Priority.PRIORITY_BALANCED_POWER_ACCURACY, 120_000)
            .setMinUpdateIntervalMillis(60_000)
            .setMinUpdateDistanceMeters(LocationSharing.MIN_STEP_METERS)
            .build()
        val cb = object : LocationCallback() {
            override fun onLocationResult(result: LocationResult) {
                for (location in result.locations) LocationSharing.accept(context, location)
            }
        }
        val started = runCatching { fused.requestLocationUpdates(request, cb, Looper.getMainLooper()) }.isSuccess
        if (started) callback = cb
    }

    fun stop() {
        callback?.let { runCatching { fused.removeLocationUpdates(it) } }
        callback = null
    }
}

/** A safe zone crossing from the geofencing API: queue it and send it now. */
class SafeZoneReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val event = GeofencingEvent.fromIntent(intent) ?: return
        if (event.hasError()) return
        val kind = when (event.geofenceTransition) {
            Geofence.GEOFENCE_TRANSITION_ENTER -> "enter"
            Geofence.GEOFENCE_TRANSITION_EXIT -> "exit"
            else -> return
        }
        val at = event.triggeringLocation?.time ?: System.currentTimeMillis()
        for (fence in event.triggeringGeofences.orEmpty()) LocationSharing.crossed(context, fence.requestId, kind, at)
        AppBlockForegroundService.instance?.flushLocation()
    }
}
