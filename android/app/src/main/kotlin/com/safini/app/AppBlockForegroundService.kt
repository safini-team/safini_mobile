package com.safini.app

import android.app.*
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.*
import android.content.pm.ServiceInfo
import android.os.*
import android.provider.Settings
import org.json.JSONObject

/** Native enforcement and sync continue even when Flutter is suspended. */
class AppBlockForegroundService : Service(), BlockOverlay.Host {
    companion object {
        const val ACTION_SYNC = "com.safini.app.ENFORCEMENT_SYNC"
        var instance: AppBlockForegroundService? = null
            private set
    }
    private val handler = Handler(Looper.getMainLooper())
    private val threads = ServiceThreads()
    private lateinit var store: EnforcementStore
    private lateinit var client: EnforcementClient
    private lateinit var overlay: BlockOverlay
    private lateinit var tracker: ForegroundTracker
    private var syncing = false
    private var stopped = false
    private var nextSync = 0L
    private var nextPersist = 0L
    private var purchase = false
    private var backfilling = false
    private val waiters = mutableListOf<(Throwable?) -> Unit>()
    private val uploadSoon = Runnable { uploadInstalledApps() }
    private val packageChanges = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            // Install + replace fire back to back; one scan covers both.
            handler.removeCallbacks(uploadSoon)
            handler.postDelayed(uploadSoon, 2_000)
        }
    }
    private val gap = SpaceGap()
    private var spaces: List<Space> = emptyList()
    /** The spaces were just read for a profile broadcast; the next sync sends that read. */
    private var spacesFresh = false
    private val spacesSoon = Runnable { if (refreshSpaces()) { spacesFresh = true; syncNow() } }
    private val profileChanges = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            // A new space sends several of these at once; one read covers them.
            handler.removeCallbacks(spacesSoon)
            handler.postDelayed(spacesSoon, 2_000)
        }
    }
    private lateinit var location: LocationTracker
    /** What the notification last said about location, so it is redrawn only on a change. */
    private var locationLine: Int? = null
    private val locationSoon = Runnable { applyLocation(); syncNow() }
    private val locationChanges = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            // The location switch, from Settings or the quick panel: the parent hears
            // within about a minute instead of at the next heartbeat (SAF-362).
            handler.removeCallbacks(locationSoon)
            handler.postDelayed(locationSoon, 1_000)
        }
    }

    override fun onCreate() {
        super.onCreate()
        instance = this
        store = EnforcementStore(this)
        // Closed app mode (SAF-369) closes only what the child opens from an icon: never the home
        // screen, the keyboard, system services, Safini, Phone, Messages or Settings.
        store.launchable = { countsAsApp(it) }
        client = EnforcementClient(this)
        overlay = BlockOverlay(this, this)
        tracker = ForegroundTracker(store)
        location = LocationTracker(this)
        notification()
        // Geofences do not survive a reboot or a killed Play services; add them back.
        LocationSharing.forgetZones(this)
        applyLocation()
        listen(locationChanges, IntentFilter(android.location.LocationManager.PROVIDERS_CHANGED_ACTION))
        val filter = IntentFilter().apply {
            addAction(Intent.ACTION_PACKAGE_ADDED)
            addAction(Intent.ACTION_PACKAGE_REMOVED)
            addAction(Intent.ACTION_PACKAGE_CHANGED)
            addAction(Intent.ACTION_PACKAGE_REPLACED)
            addDataScheme("package")
        }
        listen(packageChanges, filter)
        refreshSpaces()
        // Spaces are added, removed, locked and unlocked; each Android version names a few more of these.
        listen(profileChanges, IntentFilter().apply {
            addAction(Intent.ACTION_MANAGED_PROFILE_ADDED)
            addAction(Intent.ACTION_MANAGED_PROFILE_REMOVED)
            addAction(Intent.ACTION_MANAGED_PROFILE_AVAILABLE)
            addAction(Intent.ACTION_MANAGED_PROFILE_UNAVAILABLE)
            addAction(Intent.ACTION_MANAGED_PROFILE_UNLOCKED)
            if (Build.VERSION.SDK_INT >= 31) { addAction(Intent.ACTION_PROFILE_ACCESSIBLE); addAction(Intent.ACTION_PROFILE_INACCESSIBLE) }
            if (Build.VERSION.SDK_INT >= 34) { addAction(Intent.ACTION_PROFILE_ADDED); addAction(Intent.ACTION_PROFILE_REMOVED) }
            if (Build.VERSION.SDK_INT >= 35) { addAction(Intent.ACTION_PROFILE_AVAILABLE); addAction(Intent.ACTION_PROFILE_UNAVAILABLE) }
        })
        handler.post(tick)
        Watchdog.schedule(this)
    }
    private fun listen(receiver: BroadcastReceiver, filter: IntentFilter) {
        if (Build.VERSION.SDK_INT >= 33) registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED)
        else registerReceiver(receiver, filter)
    }
    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        store.enabled = true
        if (intent?.action == ACTION_SYNC) syncNow()
        return START_STICKY
    }
    override fun onBind(intent: Intent?): IBinder? = null
    /** A recents swipe on Xiaomi/HONOR takes the process with it; ask to come back in seconds. */
    override fun onTaskRemoved(rootIntent: Intent?) {
        if (!stopped) Watchdog.schedule(this, 3_000)
        super.onTaskRemoved(rootIntent)
    }
    fun shutdown() {
        stopped = true
        if (instance === this) instance = null
        store.enabled = false
        store.clear()
        location.stop()
        LocationSharing.clear(this)
        // The cleared snapshot has no zones, so this removes the geofences.
        LocationSharing.watchZones(this, store)
        Watchdog.cancel(this)
        stopSelf()
    }

    override fun onDestroy() {
        if (!stopped) store.persist()
        stopped = true
        handler.removeCallbacks(tick)
        handler.removeCallbacks(uploadSoon)
        handler.removeCallbacks(spacesSoon)
        handler.removeCallbacks(locationSoon)
        location.stop()
        runCatching { unregisterReceiver(packageChanges) }
        runCatching { unregisterReceiver(profileChanges) }
        runCatching { unregisterReceiver(locationChanges) }
        removeOverlay()
        threads.shutdownNow()
        waiters.toList().forEach { it(IllegalStateException("App limits stopped.")) }
        waiters.clear()
        if (instance === this) instance = null
        super.onDestroy()
    }

    private val tick = object : Runnable {
        override fun run() {
            if (stopped) return
            val now = System.currentTimeMillis()
            try {
                if (getSystemService(UserManager::class.java).isUserUnlocked) {
                    if (usageAccess(this@AppBlockForegroundService)) account(now)
                    else { store.foreground = null; store.cursor = now; gap.reset() }
                    evaluateOverlay(now)
                    if (SystemClock.elapsedRealtime() >= nextSync && !syncing) syncNow()
                }
                if (SystemClock.elapsedRealtime() >= nextPersist) { store.persist(); nextPersist = SystemClock.elapsedRealtime()+5000 }
            } catch (_: Exception) {
                // Revoked Usage Access or a failed overlay must not crash the service.
                removeOverlay()
            } finally { if (!stopped) handler.postDelayed(this, 500) }
        }
    }

    private fun account(now: Long) {
        if (now < store.cursor) { store.cursor = now; gap.reset(); return }
        val cursor = store.cursor
        val events = getSystemService(UsageStatsManager::class.java).queryEvents(late.readFrom(cursor), now) ?: return
        val event = UsageEvents.Event()
        var from = cursor
        val overlays = Settings.canDrawOverlays(this)
        val spaceOpen = spaces.any { it.open }
        fun accrue(until: Long) {
            // A late event changes who is in front from now on; the time before it is already counted.
            if (until <= from) return
            val pkg = store.foreground
            if (pkg != null && !store.covered) {
                // Do not charge more usage than the budget, including during restart recovery.
                val allowed = store.remaining(pkg, from)
                val end = if (allowed == null) until else minOf(until, from+allowed)
                if (store.app(pkg) != null && end > from) store.record(pkg, from, end)
                // Where the time went counts what the child really spent: past the budget too,
                // unless the block screen was covering the app.
                val spent = if (allowed != null && overlays) end else until
                if (spent > from && countsAsApp(pkg)) store.recordDevice(pkg, from, spent)
            }
            // A limited app in a PiP/split window is not the foreground app, but it
            // is still on screen playing, so it must burn its own budget down to 0.
            for (other in tracker.visible) {
                if (other == pkg || other == packageName) continue
                val allowed = store.remaining(other, from) ?: continue
                if (allowed > 0) {
                    val end = minOf(until, from+allowed)
                    if (end > from && store.app(other) != null) store.record(other, from, end)
                    // A pool burns on device minutes: a game with no rule of its own still spends it.
                    else if (end > from && countsAsApp(other)) store.recordDevice(other, from, end)
                }
            }
            gap.take(until, spaceOpen)?.let { (start, end) -> store.recordSpace(start, end) }
            from = until
        }
        while (events.hasNextEvent()) {
            events.getNextEvent(event)
            if (!late.first(cursor, event.timeStamp, event.eventType, event.packageName, event.className)) continue
            accrue(event.timeStamp)
            when (event.eventType) {
                // MOVE_TO_FOREGROUND == ACTIVITY_RESUMED.
                UsageEvents.Event.MOVE_TO_FOREGROUND -> {
                    tracker.resumed(event.packageName, event.className)
                    gap.resumed()
                    store.covered = store.remaining(event.packageName, event.timeStamp) == 0L
                }
                // MOVE_TO_BACKGROUND == ACTIVITY_PAUSED.
                UsageEvents.Event.MOVE_TO_BACKGROUND -> {
                    tracker.paused(event.packageName, event.className)
                    // A pause is proof this user's front activity left, even when its resume came before
                    // counting started (pairing, a service restart): the home screen opening a space is
                    // the usual way in. SpaceGap ignores the pause of a phone going to sleep. Before
                    // API 28 no event says the screen went off, so a pause cannot start a stretch there.
                    if (store.foreground == null && Build.VERSION.SDK_INT >= 28) gap.left(event.timeStamp)
                }
                UsageEvents.Event.SCREEN_NON_INTERACTIVE -> { tracker.screenOff(); gap.screenOff() }
                UsageEvents.Event.KEYGUARD_SHOWN -> { tracker.screenOff(); gap.keyguardShown() }
                UsageEvents.Event.DEVICE_SHUTDOWN -> { tracker.screenOff(); gap.reset() }
                UsageEvents.Event.SCREEN_INTERACTIVE -> gap.screenOn(event.timeStamp)
                UsageEvents.Event.KEYGUARD_HIDDEN -> gap.keyguardHidden(event.timeStamp)
                // API 29+. The activity is gone from the screen, PiP window closed.
                else -> if (Build.VERSION.SDK_INT >= 29 && event.eventType == UsageEvents.Event.ACTIVITY_STOPPED) {
                    tracker.stopped(event.packageName, event.className)
                }
            }
        }
        accrue(now)
        store.cursor = now
    }

    /**
     * Decide whether the block screen should be up right now. The blocked app is
     * either UsageStats' single foreground app, or - the case a single foreground
     * slot misses - a limited, out-of-time app in a PiP/split window while some
     * other normal app is in front.
     *
     * We only raise the overlay for a floating app when the front app is itself a
     * normal, limitable app. If the child is deliberately in Phone, Settings or
     * Safini, a full-screen cover would trap them out of an essential app, so we
     * let the floating video be instead - it is still burning its own budget.
     */
    private fun evaluateOverlay(now: Long) {
        val interactive = getSystemService(PowerManager::class.java).isInteractive &&
            !getSystemService(KeyguardManager::class.java).isKeyguardLocked
        val pkg = store.foreground
        val frontLimitable = pkg != null && pkg != packageName && !AlwaysAllowed.contains(this, pkg)
        // A time window (bedtime, school, dinner) rests every app the child opens.
        val blocked = frontLimitable && (store.remaining(pkg, now) == 0L ||
            (countsAsApp(pkg) && store.windowNow(now) != null))
        val floating = if (frontLimitable && !blocked) floatingBlocked(now) else null
        val target = if (blocked) pkg else floating
        if (interactive && Settings.canDrawOverlays(this) && target != null) showOverlay(target, now)
        // The success screen stays over the reopened app until the child leaves it.
        else if (!interactive || (target == null && (pkg == null || !overlay.holds(pkg)))) removeOverlay()
    }

    /** A limited, out-of-time app on screen in a PiP/split window, newest first. */
    private fun floatingBlocked(now: Long): String? =
        tracker.visible.lastOrNull {
            it != packageName && it != store.foreground &&
                ((store.limited(it) && store.remaining(it, now) == 0L) ||
                    (countsAsApp(it) && store.windowNow(now) != null))
        }

    private val late = LateEvents()

    private val launchable = HashMap<String, Boolean>()

    /** An app the child opens: not Safini, the home screen, system UI, or Phone, Messages and Settings. */
    private fun countsAsApp(pkg: String): Boolean {
        if (pkg == packageName || AlwaysAllowed.contains(this, pkg)) return false
        return launchable.getOrPut(pkg) {
            val home = runCatching {
                packageManager.resolveActivity(Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME), 0)?.activityInfo?.packageName
            }.getOrNull()
            pkg != home && runCatching { packageManager.getLaunchIntentForPackage(pkg) != null }.getOrDefault(false)
        }
    }

    /**
     * `device_admin_active` for the heartbeat. Null until the guard has been on
     * once for this pairing, so neither an app upgrade (the service restarts
     * before the child re-grants) nor a half-finished setup reports a bare
     * `false` and false-alarms the parent. The server reads null as unknown.
     */
    private fun deviceAdminFlag(): Any {
        val active = SafiniDeviceAdminReceiver.isActive(this)
        if (active) store.deviceAdminSeen = true
        return if (store.deviceAdminSeen) active else JSONObject.NULL
    }

    fun syncNow(done: ((Throwable?) -> Unit)? = null) {
        done?.let { waiters.add(it) }
        if (syncing || stopped) return
        if (!getSystemService(UserManager::class.java).isUserUnlocked) return
        if (spacesFresh) spacesFresh = false else refreshSpaces()
        // Heartbeats must still run when Usage Access has been revoked.
        if (usageAccess(this)) runCatching { account(System.currentTimeMillis()) }
        syncing = true
        nextSync = SystemClock.elapsedRealtime()+60_000
        // Installs and a changed home app are picked up once a minute.
        launchable.clear()
        val backfill = store.backfill
        val (locationOn, locationAllowed, backgroundAllowed) = LocationSharing.flags(this, store)
        val body = JSONObject().put("usage", store.reports()).put("device_usage", store.deviceReports())
            .put("usage_access", usageAccess(this)).put("overlay_permission", Settings.canDrawOverlays(this))
            .put("service_running", true).put("manufacturer", Build.MANUFACTURER.take(80))
            .put("device_admin_active", deviceAdminFlag())
            .put("battery_unrestricted", if (batteryMatters()) batteryUnrestricted(this) else JSONObject.NULL)
            .put("spaces", Spaces.report(spaces, store.spaceReports()))
            .put("location_enabled", locationOn).put("location_permission", locationAllowed)
            .put("background_location_permission", backgroundAllowed)
        threads.network.execute {
            val response = runCatching { client.request("/sync", body) }
            // The points and crossings ride along with the heartbeat, behind anything already
            // queued (a purchase), and after the sync's own result is applied.
            if (response.isSuccess) runCatching { threads.network.execute { LocationSharing.flush(this, client) } }
            handler.post {
                if (stopped) return@post
                response.onSuccess {
                    store.applySnapshot(it); if (!purchase) refreshOverlay()
                    applyLocation()
                    runCatching { HomeWidgets.onSync(this, it, store.screenMinutesLeft(System.currentTimeMillis())) }
                    if (backfill == BACKFILL_READ && store.backfill == BACKFILL_READ) store.backfill = BACKFILL_SENT
                    // After the first snapshot, so the days are cut at the family's midnight.
                    if (store.backfill == BACKFILL_NONE) backfill()
                }
                syncing = false
                val callbacks = waiters.toList(); waiters.clear()
                callbacks.forEach { it(response.exceptionOrNull()) }
                uploadInstalledApps()
            }
        }
    }

    /** Starts or stops location and geofencing to match the parent's switch and the phone's permissions. */
    private fun applyLocation() {
        if (stopped) return
        location.update(store)
        LocationSharing.watchZones(this, store)
        if (locationLine != notificationLine()) notification()
    }

    /** A safe zone crossing just queued; send it without waiting for the heartbeat. */
    fun flushLocation() {
        if (stopped) return
        threads.network.execute { LocationSharing.flush(this, client) }
    }

    /** True when the spaces changed since the last read. */
    private fun refreshSpaces(): Boolean {
        val read = runCatching { Spaces.read(this) }.getOrDefault(spaces)
        val changed = read != spaces
        spaces = read
        return changed
    }

    /** Cheap when unchanged; renders icons only when a PUT is due. */
    fun uploadInstalledApps() {
        if (stopped) return
        threads.uploads.execute {
            if (stopped) return@execute
            runCatching { InstalledAppsSync.uploadIfDue(this, client, store) }
        }
    }

    /** Once per pairing: the week before Safini was watching, from what Android already kept. */
    private fun backfill() {
        if (backfilling || !usageAccess(this) || !store.hasTimezone()) return
        backfilling = true
        val until = store.trackedFrom
        val since = store.startOfDay(until, UsageBackfill.DAYS.toLong())
        threads.network.execute {
            val found = runCatching { UsageBackfill.read(this, since, until) }
            handler.post {
                backfilling = false
                if (stopped || store.backfill != BACKFILL_NONE) return@post
                found.onSuccess { stretches ->
                    for (s in stretches) if (countsAsApp(s.pkg)) store.recordDevice(s.pkg, s.from, s.to)
                    store.backfill = BACKFILL_READ
                    store.persist()
                    // The parent sees last week on the next sync rather than a minute later.
                    syncNow()
                }
            }
        }
    }

    /**
     * Buys [minutes] of [slug] for [cost] coins: one request, straight away. The server checks
     * the price, a pause and the day's cap itself and answers 409 when the rules moved, so the
     * child does not wait for a sync first. Only a refusal syncs, so the block screen can say why;
     * a success syncs afterwards, in the background, to send the minutes the server has not seen.
     * The network thread is one queue: a sync already running finishes before this request, and
     * its older snapshot is applied before the purchase's.
     */
    fun purchaseTime(slug: String, cost: Int, minutes: Int, done: (JSONObject?, Throwable?) -> Unit) {
        if (purchase) { done(null, IllegalStateException("Please wait for the current operation.")); return }
        if (stopped) { done(null, IllegalStateException("App limits stopped.")); return }
        purchase = true
        threads.network.execute {
            val result = runCatching {
                client.request("/redeem", JSONObject().put("app_slug", slug)
                    .put("request_id", client.purchaseId(slug)).put("expected_coin_cost", cost)
                    .put("expected_reward_minutes", minutes))
            }
            handler.post {
                purchase = false
                if (stopped) { done(null, IllegalStateException("App limits stopped.")); return@post }
                // The block screen switches to its success state itself; the tick drops it once the child leaves.
                result.onSuccess { client.purchased(); store.applySnapshot(it); done(it, null); syncNow() }
                    .onFailure { error ->
                        val refused = error is EnforcementHttpException && error.status in 400..499 &&
                            error.status != 408 && error.status != 429
                        if (refused) {
                            client.purchased()
                            syncNow { done(null, error) }
                        } else done(null, error)
                    }
            }
        }
    }

    private fun text(en: String, ru: String, uz: String, ky: String, kk: String): String =
        when (store.language) { "ru" -> ru; "uz" -> uz; "ky" -> ky; "kk" -> kk; else -> en }
    private fun showOverlay(pkg: String, now: Long) {
        overlay.show(pkg, store.blockFacts(pkg, now) ?: return)
        store.covered = true
    }
    private fun removeOverlay() {
        overlay.hide()
        store.covered = store.foreground?.let { store.remaining(it, System.currentTimeMillis()) == 0L } ?: false
    }
    /** New rules or balance re-render the takeover in place; an app that opened up again loses it. */
    private fun refreshOverlay() {
        val pkg = overlay.pkg ?: return
        val now = System.currentTimeMillis()
        if (store.remaining(pkg, now) == 0L) store.blockFacts(pkg, now)?.let { overlay.update(it) }
        else if (!overlay.holds(pkg)) removeOverlay()
    }

    override val language: String get() = store.language
    override fun facts(pkg: String) = store.blockFacts(pkg, System.currentTimeMillis())
    override fun buy(facts: BlockFacts, done: (Throwable?) -> Unit) = purchaseTime(facts.slug, facts.cost, facts.minutes) { _, error -> done(error) }
    override fun dismiss() = removeOverlay()

    /** Closed app mode: the child asks for [ask]'s app. The answer comes back with the fresh snapshot. */
    override fun ask(ask: AskFacts, appName: String, done: (Throwable?) -> Unit) {
        if (stopped) { done(IllegalStateException("App limits stopped.")); return }
        threads.network.execute {
            val result = runCatching {
                client.request("/app-requests", JSONObject().put("package_name", ask.packageName).put("app_name", appName))
            }
            handler.post {
                if (stopped) { done(IllegalStateException("App limits stopped.")); return@post }
                result.onSuccess { it.optJSONObject("snapshot")?.let(store::applySnapshot); done(null) }
                    .onFailure { done(it) }
            }
        }
    }

    /**
     * Closed app mode: open an asked-for app with coins after the wait. The purchase key is kept until the
     * server answers, so a retry after a timeout replays the first charge instead of making a second one.
     */
    override fun unlockClosed(ask: AskFacts, done: (Throwable?) -> Unit) {
        if (purchase) { done(IllegalStateException("Please wait for the current operation.")); return }
        if (stopped) { done(IllegalStateException("App limits stopped.")); return }
        purchase = true
        val key = "closed:${ask.packageName}"
        threads.network.execute {
            val result = runCatching {
                client.request("/app-unlock", JSONObject().put("package_name", ask.packageName)
                    .put("request_id", client.purchaseId(key)).put("expected_coin_cost", ask.fallbackCost)
                    .put("expected_minutes", ask.fallbackMinutes))
            }
            handler.post {
                purchase = false
                if (stopped) { done(IllegalStateException("App limits stopped.")); return@post }
                result.onSuccess { client.purchased(); store.applySnapshot(it); done(null); syncNow() }
                    .onFailure { error ->
                        val refused = error is EnforcementHttpException && error.status in 400..499 &&
                            error.status != 408 && error.status != 429
                        // Refused: the parent answered, the price moved or coins are short. Fetch the rules
                        // first, so the block screen shows what is true now.
                        if (refused) { client.purchased(); syncNow { done(error) } } else done(error)
                    }
            }
        }
    }

    /** 0: sharing is off. 1: the child shares location. 2: a parent turned it on, the phone does not allow it yet. */
    private fun notificationLine(): Int = when {
        !LocationSharing.sharing(store) -> 0
        location.running -> 1
        else -> 2
    }

    private fun notification() {
        val manager = getSystemService(NotificationManager::class.java)
        manager.createNotificationChannel(NotificationChannel("safini_limits", "Safini", NotificationManager.IMPORTANCE_LOW))
        val pending = PendingIntent.getActivity(this, 0, packageManager.getLaunchIntentForPackage(packageName), PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
        val line = notificationLine()
        locationLine = line
        // The child always sees that location is shared: never secret tracking (SAF-362).
        // Location comes first: a collapsed notification cuts the end of the line.
        val content = when (line) {
            1 -> text(
                "Location on · Keeping your app limits",
                "Геолокация включена · Контроль времени приложений",
                "Joylashuv yoqilgan · Ilova vaqtini nazorat qilish",
                "Жайгашкан жер күйүк · Колдонмо убактысын көзөмөлдөө",
                "Геолокация қосулы · Қолданба уақытын бақылау",
            )
            2 -> text(
                "Open Safini to turn on location",
                "Открой Safini и включи геолокацию",
                "Safini’ni och va joylashuvni yoq",
                "Safini’ни ачып, жайгашкан жерди күйгүз",
                "Safini-ді ашып, геолокацияны қос",
            )
            else -> text(
                "Keeping your app limits",
                "Контроль времени приложений",
                "Ilova vaqtini nazorat qilish",
                "Колдонмо убактысын көзөмөлдөө",
                "Қолданба уақытын бақылау",
            )
        }
        val notification = Notification.Builder(this, "safini_limits").setContentTitle("Safini")
            .setContentText(content)
            .setSmallIcon(R.drawable.ic_stat_safini).setColor(getColor(R.color.safini_pine)).setOngoing(true).setContentIntent(pending).build()
        if (Build.VERSION.SDK_INT >= 34) {
            // Location keeps full-rate fixes while the service runs. A start the OS
            // will not allow it for (no permission, a background start without
            // "all the time") falls back to the app-limits type alone.
            val special = ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE
            val withLocation = special or ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION
            val started = LocationSharing.sharing(store) && LocationSharing.hasPermission(this) &&
                runCatching { startForeground(4711, notification, withLocation) }.isSuccess
            if (!started) startForeground(4711, notification, special)
        } else if (Build.VERSION.SDK_INT >= 29 && LocationSharing.sharing(store) && LocationSharing.hasPermission(this)) {
            startForeground(4711, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION)
        } else startForeground(4711, notification)
    }
}

/**
 * Android 15+ is where the watchdog needs the battery exemption: a background
 * start there wants a visible overlay or the exemption. Up to Android 14 the
 * overlay permission kid setup already grants is enough (below 12 nothing is
 * needed), so the step and the heartbeat flag stay off on those phones.
 */
fun batteryMatters(sdk: Int = Build.VERSION.SDK_INT): Boolean = sdk >= 35

/**
 * Whether kid setup lists the battery step (granted shows as done). A skip
 * drops it: the way out on OEM builds that never grant the exemption. The
 * heartbeat still reports the real flag, so the parent hears the cause.
 */
fun batteryStepNeeded(context: Context): Boolean =
    batteryMatters() && (batteryUnrestricted(context) || !setupPrefs(context).getBoolean("battery_skipped", false))

fun skipBatteryStep(context: Context) { setupPrefs(context).edit().putBoolean("battery_skipped", true).apply() }

fun setupPrefs(context: Context): SharedPreferences = context.getSharedPreferences("safini_setup", Context.MODE_PRIVATE)

/** Exempt from battery optimisation: the OS lets the watchdog restart us from the background. */
fun batteryUnrestricted(context: Context): Boolean =
    context.getSystemService(PowerManager::class.java)?.isIgnoringBatteryOptimizations(context.packageName) == true

fun usageAccess(context: Context): Boolean {
    val ops = context.getSystemService(AppOpsManager::class.java)
    @Suppress("DEPRECATION")
    return ops.checkOpNoThrow(AppOpsManager.OPSTR_GET_USAGE_STATS, android.os.Process.myUid(), context.packageName) == AppOpsManager.MODE_ALLOWED
}
