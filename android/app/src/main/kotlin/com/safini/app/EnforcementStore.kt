package com.safini.app

import android.content.Context
import android.content.res.Resources
import org.json.JSONObject
import org.json.JSONArray
import java.time.Instant
import java.time.ZonedDateTime
import java.time.LocalTime
import java.time.ZoneId

/** Non-secret budgets live in device-protected storage so boot can resume offline. */
class EnforcementStore(context: Context) : FrontApp, InstalledAppsStore {
    private val appContext = context.applicationContext
    private val prefs = context.createDeviceProtectedStorageContext()
        .getSharedPreferences("safini_enforcement_v2", Context.MODE_PRIVATE)
    var snapshot: JSONObject = JSONObject(prefs.getString("snapshot", "{}")!!)
        private set
    /** Closed app mode from the snapshot (SAF-369), or null for an open child: then nothing changes. */
    var closedMode: ClosedMode? = ClosedMode.parse(snapshot)
        private set
    /**
     * Which packages closed app mode may close: apps with a launcher icon that are not the home screen,
     * Safini, Phone, Messages or Settings. Set by the enforcement service, which can tell. Null (the
     * default) means none, so nothing is ever closed by a store that does not know.
     */
    var launchable: ((String) -> Boolean)? = null
    private val usage = JSONObject(prefs.getString("usage", "{}")!!)
    /** Every app the child opened, uncapped, for "where the time went". Nothing is spent from it. */
    private val device = JSONObject(prefs.getString("device_usage", "{}")!!)
    /** Time in another space ([SpaceGap]) per day; nothing is spent from it either. */
    private val spaceUsage = JSONObject(prefs.getString("space_usage", "{}")!!)
    var cursor: Long = prefs.getLong("cursor", System.currentTimeMillis())
    /** When this pairing started counting live. The backfill covers the week before it. */
    var trackedFrom: Long = prefs.getLong("tracked_from", cursor)
        private set
    /** [BACKFILL_NONE] until the week before pairing is read, [BACKFILL_READ] until a sync carried it. */
    var backfill: Int
        get() = prefs.getInt("backfill", BACKFILL_NONE)
        set(value) { prefs.edit().putInt("backfill", value).apply() }

    init {
        // A phone paired before this build has already counted live over the days a backfill
        // would read, so reading them again would count those minutes twice.
        if (!prefs.contains("tracked_from") && prefs.contains("cursor")) backfill = BACKFILL_SENT
    }
    override var foreground: String? = prefs.getString("foreground", null)
    override var foregroundActivity: String? = prefs.getString("foreground_activity", null)
    override var covered: Boolean = prefs.getBoolean("covered", false)
    var enabled: Boolean
        get() = prefs.getBoolean("enabled", false)
        set(value) { prefs.edit().putBoolean("enabled", value).commit() }
    /** The language the child reads Safini in, for the block screen and the service notification. The app
     *  sends it as it opens, which is before a new pairing's configure() clears the store, so clear() keeps
     *  it: wiping it left the block screen in English on a Russian phone until Safini was reopened. */
    var language: String
        get() = prefs.getString("language", null) ?: phoneLanguage()
        set(value) { prefs.edit().putString("language", value).apply() }
    /** Until the app has said, follow the phone when it is Russian or English. */
    private fun phoneLanguage(): String {
        val locales = Resources.getSystem().configuration.locales
        return resolvePhoneLanguage((0 until locales.size()).map { locales[it].language })
    }
    /** True once the device-admin guard has been active for this pairing. Reset
     *  by clear() on a new pairing, so the heartbeat sends null until then. */
    var deviceAdminSeen: Boolean
        get() = prefs.getBoolean("device_admin_seen", false)
        set(value) { prefs.edit().putBoolean("device_admin_seen", value).apply() }

    override fun installedAppsFingerprint(): String? = prefs.getString("installed_apps_fingerprint", null)
    override fun installedAppsSuccessAt(): Long? = prefs.getLong("installed_apps_success_at", 0L).takeIf { it > 0 }
    override fun installedAppsAttemptAt(): Long? = prefs.getLong("installed_apps_attempt_at", 0L).takeIf { it > 0 }
    override fun markInstalledAppsAttempt(at: Long) {
        prefs.edit().putLong("installed_apps_attempt_at", at).commit()
    }
    override fun markInstalledAppsSuccess(fingerprint: String, at: Long) {
        prefs.edit()
            .putString("installed_apps_fingerprint", fingerprint)
            .putLong("installed_apps_success_at", at)
            .putLong("installed_apps_attempt_at", at)
            .commit()
    }

    fun day(at: Long): String = Instant.ofEpochMilli(at).atZone(zone()).toLocalDate().toString()
    /** Family-local midnight [days] days before the day of [at]. */
    fun startOfDay(at: Long, days: Long = 0): Long =
        Instant.ofEpochMilli(at).atZone(zone()).toLocalDate().minusDays(days).atStartOfDay(zone()).toInstant().toEpochMilli()
    fun hasTimezone(): Boolean = snapshot.has("family_timezone")
    private fun zone(): ZoneId = runCatching { ZoneId.of(snapshot.optString("family_timezone", "UTC")) }.getOrDefault(ZoneId.of("UTC"))
    fun apps(): List<JSONObject> = snapshot.optJSONArray("apps")?.let { list ->
        (0 until list.length()).map { list.getJSONObject(it) }
    } ?: emptyList()
    /** The rule for [pkg]; never one for Phone, Messages or Settings, whatever the server sent. */
    fun app(pkg: String): JSONObject? =
        if (AlwaysAllowed.contains(appContext, pkg)) null else apps().firstOrNull { it.optString("package_name") == pkg }
    fun used(pkg: String, date: String): Long = usage.optJSONObject(date)?.optLong(pkg) ?: 0
    fun deviceUsed(pkg: String, date: String): Long = device.optJSONObject(date)?.optLong(pkg) ?: 0

    fun record(pkg: String, from: Long, to: Long) = add(usage, pkg, from, to)
    fun recordDevice(pkg: String, from: Long, to: Long) = add(device, pkg, from, to)
    fun recordSpace(from: Long, to: Long) = add(spaceUsage, SPACE, from, to)

    private fun add(days: JSONObject, pkg: String, from: Long, to: Long) {
        var start = from
        while (start < to) {
            val date = day(start)
            val endOfDay = Instant.ofEpochMilli(start).atZone(zone()).toLocalDate().plusDays(1).atStartOfDay(zone()).toInstant().toEpochMilli()
            val end = minOf(to, endOfDay)
            val values = days.optJSONObject(date) ?: JSONObject().also { days.put(date, it) }
            values.put(pkg, (values.optLong(pkg) + end - start).coerceAtMost(86_400_000))
            start = end
        }
    }

    private fun rule(app: JSONObject) = BlockingRule(app.optBoolean("is_blocked"), app.optBoolean("is_limited", true),
        app.optLong("daily_limit_minutes")*60000, app.optLong("used_minutes")*60000,
        app.optLong("bonus_minutes_remaining")*60000)

    /** The overall daily cap left in ms, or null when the parent has not set one. */
    private fun globalRemaining(date: String, sameDay: Boolean): Long? {
        val cap = snapshot.optJSONObject("screen_time")
        if (cap == null || cap.isNull("global_limit_minutes")) return null
        if (cap.optString("budget_scope") == ALL_APPS) {
            val packages = device.optJSONObject(date)?.keys()?.asSequence()?.toSet().orEmpty() +
                apps().map { it.optString("package_name") }.filter { it.isNotEmpty() && it != "null" }
            val local = packages.filterNot { AlwaysAllowed.contains(appContext, it) }
                .associateWith { maxOf(used(it, date), deviceUsed(it, date)) }
            return BlockingPolicy.dayRemaining(cap.optLong("global_limit_minutes"), cap.optLong("global_used_minutes"),
                local, exemptPackages(), sameDay)
        }
        // A server from before every app counted: only apps with a rule use up the day.
        val localTotal = apps().sumOf { used(it.optString("package_name"), date) }
        val knownServer = apps().filter { it.optString("package_name").isNotEmpty() && it.optString("package_name") != "null" }.sumOf { it.optLong("used_minutes")*60000 }
        val other = if (sameDay) (cap.optLong("global_used_minutes")*60000-knownServer).coerceAtLeast(0) else 0
        return cap.optLong("global_limit_minutes")*60000-localTotal-other
    }

    /** Learning apps Fini keeps out of the daily cap: they neither use it up nor close with it. */
    private fun exemptPackages(): Set<String> = snapshot.optJSONObject("screen_time")?.optJSONArray("exempt_packages")
        ?.let { list -> (0 until list.length()).map { list.getString(it) }.toSet() }.orEmpty()

    /**
     * The daily cap left for [pkg], or null when the cap does not close it. An app without a rule is only
     * closed when every app counts, and never the home screen, Safini, Phone, Messages or Settings.
     */
    private fun capFor(pkg: String, date: String, sameDay: Boolean): Long? {
        if (pkg in exemptPackages()) return null
        if (app(pkg) == null) {
            if (snapshot.optJSONObject("screen_time")?.optString("budget_scope") != ALL_APPS) return null
            if (launchable?.invoke(pkg) != true || AlwaysAllowed.contains(appContext, pkg)) return null
        }
        return globalRemaining(date, sameDay)
    }

    /** Whole minutes of the daily cap left now, for the home-screen widget; null without a cap. */
    fun screenMinutesLeft(now: Long): Int? {
        val date = day(now)
        return globalRemaining(date, snapshot.optString("usage_date") == date)?.let { (it.coerceAtLeast(0) / 60_000).toInt() }
    }

    fun pools(): List<JSONObject> = snapshot.optJSONArray("pools")?.let { list ->
        (0 until list.length()).map { list.getJSONObject(it) }
    } ?: emptyList()

    private fun packagesOf(pool: JSONObject): List<String> = pool.optJSONArray("package_names")?.let { list ->
        (0 until list.length()).map { list.getString(it) }
    } ?: emptyList()

    /** Fini's budget pools [pkg] is in: one shared daily limit over every app of a category (SAF-274). */
    private fun poolsOf(pkg: String): List<JSONObject> =
        if (AlwaysAllowed.contains(appContext, pkg)) emptyList() else pools().filter { pkg in packagesOf(it) }

    /** Time left in [pool] today: its limit minus what its apps used here, or what the server saw if more. */
    private fun poolRemaining(pool: JSONObject, date: String, sameDay: Boolean): Long {
        val local = packagesOf(pool).sumOf { deviceUsed(it, date) }
        return BlockingPolicy.poolRemaining(pool.optLong("limit_minutes"), pool.optLong("used_minutes"), local, sameDay)
    }

    /** The tightest pool [pkg] is in, with its time left, or null when it is in none. */
    private fun tightestPool(pkg: String, date: String, sameDay: Boolean): Pair<JSONObject, Long>? =
        poolsOf(pkg).map { it to poolRemaining(it, date, sameDay) }.minByOrNull { it.second }

    /** The time windows the parent set (SAF-277), from the last snapshot. */
    fun windows(): List<TimeWindows.Window> = snapshot.optJSONArray("windows")?.let { list ->
        (0 until list.length()).mapNotNull { index ->
            runCatching {
                val w = list.getJSONObject(index)
                TimeWindows.Window(w.optString("intent"), LocalTime.parse(w.getString("start")),
                    LocalTime.parse(w.getString("end")), w.optInt("days", 127))
            }.getOrNull()
        }
    } ?: emptyList()

    /** The window on at [now] and when it ends, in the family's time zone. */
    fun windowNow(now: Long): Pair<TimeWindows.Window, ZonedDateTime>? =
        TimeWindows.active(windows(), Instant.ofEpochMilli(now).atZone(zone()))

    /** The block screen while a window is on: every app rests until it ends. */
    fun windowFacts(pkg: String, now: Long): BlockFacts? {
        val (window, end) = windowNow(now) ?: return null
        return BlockFacts(
            slug = "",
            appName = label(pkg),
            paused = false,
            dayCap = false,
            canUnlock = false,
            cost = 0,
            minutes = 0,
            balance = snapshot.optInt("balance"),
            allowanceMinutes = 0,
            resetInMinutes = (end.toInstant().toEpochMilli()-now+59_999)/60_000,
            remainingSeconds = 0,
            pool = "window_" + window.intent.ifBlank { "other" },
            until = end.toLocalTime().toString(),
        )
    }

    private fun label(pkg: String) = runCatching {
        appContext.packageManager.getApplicationLabel(appContext.packageManager.getApplicationInfo(pkg, 0)).toString()
    }.getOrDefault(pkg)

    fun remaining(pkg: String, now: Long): Long? {
        val date = day(now)
        val sameDay = date == snapshot.optString("usage_date")
        val pool = tightestPool(pkg, date, sameDay)?.second
        val cap = capFor(pkg, date, sameDay)
        val app = app(pkg) ?: return listOfNotNull(cap, pool ?: closedRemaining(pkg, now)).minOrNull()?.coerceAtLeast(0)
        val shared = listOfNotNull(cap, pool).minOrNull()
        return BlockingPolicy.remaining(rule(app), used(pkg, date), sameDay, shared)
    }

    /** Whether [pkg] is limited at all: its own rule, a pool, closed app mode or the daily cap. */
    fun limited(pkg: String): Boolean = app(pkg) != null || remaining(pkg, System.currentTimeMillis()) != null

    /** Closed app mode only applies to a launchable app that no rule, pool or Phone/Messages/Settings covers. */
    private fun closes(pkg: String): Boolean {
        if (closedMode == null) return false
        if (launchable?.invoke(pkg) != true || AlwaysAllowed.contains(appContext, pkg)) return false
        return app(pkg) == null && poolsOf(pkg).isEmpty()
    }

    /** Time left for [pkg] under closed app mode in ms, or null when the mode leaves it open. */
    private fun closedRemaining(pkg: String, now: Long): Long? {
        val mode = closedMode ?: return null
        if (!closes(pkg)) return null
        return mode.remaining(pkg, java.time.LocalDate.parse(day(now)), deviceUsed(pkg, day(now)))
    }

    /** What the block screen tells the child about [pkg]: why it is closed and what coins can still do. */
    fun blockFacts(pkg: String, now: Long): BlockFacts? {
        windowFacts(pkg, now)?.let { return it }
        val date = day(now)
        val sameDay = date == snapshot.optString("usage_date")
        val tightest = tightestPool(pkg, date, sameDay)
        val pool = tightest?.takeIf { it.second <= 0 }?.first
        val global = capFor(pkg, date, sameDay)
        val app = app(pkg) ?: return when {
            // Asking a parent cannot help once the day is spent, so the cap's reason wins over closed mode's.
            global != null && global <= 0 && !(closes(pkg) && closedMode?.blocked(pkg) == true) -> dayCapFacts(pkg, now)
            pool != null -> poolFacts(pkg, pool, now)
            else -> closedFacts(pkg, now)
        }
        val rule = rule(app)
        // The server refuses purchases once the overall cap is spent, so that reason wins over the app's own.
        val dayCap = !rule.blocked && global != null && global <= 0
        // A spent pool closes every app in it; coins buy one app's minutes, not the pool's.
        if (!rule.blocked && !dayCap && pool != null) return poolFacts(pkg, pool, now)
        val allowance = when {
            dayCap -> snapshot.getJSONObject("screen_time").optLong("global_limit_minutes")*60000
            sameDay -> maxOf(rule.dailyMs, rule.serverUsedMs)+rule.bonusRemainingMs
            else -> rule.dailyMs
        }
        val reset = Instant.ofEpochMilli(now).atZone(zone()).toLocalDate().plusDays(1).atStartOfDay(zone()).toInstant().toEpochMilli()
        return BlockFacts(
            slug = app.optString("app_slug"),
            appName = app.optString("display_name").ifBlank { app.optString("app_slug") },
            paused = rule.blocked,
            dayCap = dayCap,
            canUnlock = app.optBoolean("can_redeem") && app.optInt("redeem_reward_minutes") > 0,
            cost = app.optInt("redeem_coin_cost"),
            minutes = app.optInt("redeem_reward_minutes"),
            balance = snapshot.optInt("balance"),
            allowanceMinutes = allowance/60000,
            resetInMinutes = (reset-now+59_999)/60_000,
            remainingSeconds = BlockingPolicy.remaining(rule, used(pkg, date), sameDay,
                listOfNotNull(global, tightest?.second).minOrNull())?.let { it/1000 },
            tasks = tasks(),
        )
    }

    private fun tasks(): List<BlockTask> = snapshot.optJSONArray("tasks")
        ?.let { list -> (0 until list.length()).map { list.getJSONObject(it) } }.orEmpty()
        .map { BlockTask(it.optString("title"), it.optString("category"), it.optInt("coin_reward")) }
        .filter { it.title.isNotBlank() }.sortedByDescending { it.coins }

    /** The block screen for an app without a rule once the day's limit is spent: back tomorrow. */
    private fun dayCapFacts(pkg: String, now: Long): BlockFacts = BlockFacts(
        slug = "",
        appName = label(pkg),
        paused = false,
        dayCap = true,
        canUnlock = false,
        cost = 0,
        minutes = 0,
        balance = snapshot.optInt("balance"),
        allowanceMinutes = snapshot.getJSONObject("screen_time").optLong("global_limit_minutes"),
        resetInMinutes = (startOfDay(now, -1)-now+59_999)/60_000,
        remainingSeconds = 0,
        tasks = tasks(),
    )

    /** The block screen for an app closed by closed app mode: ask a parent, or wait, or coins after the wait. */
    private fun closedFacts(pkg: String, now: Long): BlockFacts? {
        val mode = closedMode ?: return null
        if (closedRemaining(pkg, now) != 0L) return null
        val reset = Instant.ofEpochMilli(now).atZone(zone()).toLocalDate().plusDays(1).atStartOfDay(zone()).toInstant().toEpochMilli()
        val blocked = mode.blocked(pkg)
        return BlockFacts(
            slug = "",
            appName = label(pkg),
            paused = blocked,
            dayCap = false,
            canUnlock = false,
            cost = 0,
            minutes = 0,
            balance = snapshot.optInt("balance"),
            allowanceMinutes = 0,
            resetInMinutes = (reset-now+59_999)/60_000,
            remainingSeconds = 0,
            tasks = tasks(),
            ask = if (blocked) null else mode.ask(pkg, now),
        )
    }

    /** The block screen for an app whose pool is spent: no coins, back tomorrow. */
    private fun poolFacts(pkg: String, pool: JSONObject, now: Long): BlockFacts {
        val reset = Instant.ofEpochMilli(now).atZone(zone()).toLocalDate().plusDays(1).atStartOfDay(zone()).toInstant().toEpochMilli()
        val label = runCatching {
            appContext.packageManager.getApplicationLabel(appContext.packageManager.getApplicationInfo(pkg, 0)).toString()
        }.getOrDefault(pkg)
        return BlockFacts(
            slug = "",
            appName = label,
            paused = false,
            dayCap = false,
            canUnlock = false,
            cost = 0,
            minutes = 0,
            balance = snapshot.optInt("balance"),
            allowanceMinutes = pool.optLong("limit_minutes"),
            resetInMinutes = (reset-now+59_999)/60_000,
            remainingSeconds = 0,
            pool = pool.optString("intent").ifBlank { "other" },
        )
    }

    fun applySnapshot(data: JSONObject) {
        val date = data.getString("usage_date")
        snapshot = data
        closedMode = ClosedMode.parse(data)
        val values = usage.optJSONObject(date) ?: JSONObject().also { usage.put(date, it) }
        for (app in apps()) {
            val pkg = app.optString("package_name")
            if (pkg.isNotEmpty() && pkg != "null") values.put(pkg, maxOf(used(pkg, date), app.optLong("used_minutes")*60000))
        }
        persist()
    }

    fun reports(): JSONArray {
        val reports = JSONArray()
        for (date in usage.keys().asSequence().sorted().toList().takeLast(7)) {
            for (app in apps()) {
                val minutes = used(app.optString("package_name"), date)/60000
                if (minutes > 0) reports.put(JSONObject().put("app_slug", app.getString("app_slug"))
                    .put("usage_date", date).put("used_minutes", minutes).put("source", "android"))
            }
        }
        return reports
    }

    /** Days of device usage kept and sent: today and yesterday, or the whole backfilled week until it is sent. */
    private fun deviceDays() = if (backfill == BACKFILL_READ) UsageBackfill.DAYS+1 else 2

    /** Cumulative whole minutes per package per day; the server keeps the larger total. */
    fun deviceReports(): JSONArray {
        val reports = JSONArray()
        for (date in device.keys().asSequence().sorted().toList().takeLast(deviceDays()).asReversed()) {
            val values = device.getJSONObject(date)
            for (pkg in values.keys()) {
                val minutes = values.optLong(pkg)/60000
                if (minutes > 0 && reports.length() < 1000) reports.put(JSONObject().put("package_name", pkg)
                    .put("usage_date", date).put("used_minutes", minutes))
            }
        }
        return reports
    }

    /** Cumulative whole minutes in another space for today and yesterday; the server keeps the larger total. */
    fun spaceReports(): JSONArray {
        val reports = JSONArray()
        for (date in spaceUsage.keys().asSequence().sorted().toList().takeLast(2).asReversed()) {
            val minutes = spaceUsage.getJSONObject(date).optLong(SPACE)/60000
            if (minutes > 0) reports.put(JSONObject().put("usage_date", date).put("used_minutes", minutes))
        }
        return reports
    }

    fun persist() {
        usage.keys().asSequence().sorted().toList().dropLast(7).forEach { usage.remove(it) }
        device.keys().asSequence().sorted().toList().dropLast(deviceDays()).forEach { device.remove(it) }
        spaceUsage.keys().asSequence().sorted().toList().dropLast(2).forEach { spaceUsage.remove(it) }
        prefs.edit().putLong("tracked_from", trackedFrom).putString("snapshot", snapshot.toString()).putString("usage", usage.toString())
            .putString("device_usage", device.toString()).putString("space_usage", spaceUsage.toString())
            .putLong("cursor", cursor).putString("foreground", foreground)
            .putString("foreground_activity", foregroundActivity).putBoolean("covered", covered).commit()
    }
    fun clear() {
        // An editor applies clear() before its puts, whatever the call order.
        val editor = prefs.edit().clear()
        prefs.getString("language", null)?.let { editor.putString("language", it) }
        editor.commit()
        snapshot = JSONObject()
        closedMode = null
        usage.keys().asSequence().toList().forEach { usage.remove(it) }
        device.keys().asSequence().toList().forEach { device.remove(it) }
        spaceUsage.keys().asSequence().toList().forEach { spaceUsage.remove(it) }
        cursor = System.currentTimeMillis()
        trackedFrom = cursor
        foreground = null
        foregroundActivity = null
        covered = false
    }

}

const val BACKFILL_NONE = 0
const val BACKFILL_READ = 1
const val BACKFILL_SENT = 2
private const val SPACE = "space"
/** `screen_time.budget_scope` when every app uses up the daily cap. */
private const val ALL_APPS = "all_apps"

/** Device default for the block screen until Flutter sends the app language. Uzbek, Kyrgyz and Kazakh are never inferred. */
internal fun resolvePhoneLanguage(languageCodes: Iterable<String>): String =
    languageCodes.firstOrNull { it == "ru" || it == "en" } ?: "ru"
