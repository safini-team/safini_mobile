package com.safini.app

import org.json.JSONObject
import java.time.Instant
import java.time.LocalDate

/**
 * Closed app mode (SAF-369): everything a parent has not allowed stays closed. Plain values from the
 * sync snapshot's `app_mode` key, so the rules are unit tested without a phone.
 *
 * The key is only sent for a closed child: an open child parses to null and nothing here applies,
 * so every phone in today's mode behaves exactly as before. Which packages the mode may close at all
 * (apps with a launcher icon, never the home screen, the keyboard, Phone, Messages or Settings) is
 * the caller's job; see [EnforcementStore.launchable].
 */
data class ClosedMode(
    /** The family-local day the mode starts; it is switched on for the next midnight. */
    val since: LocalDate?,
    val essentials: Set<String>,
    val decisions: Map<String, Decision>,
    /** Today's grants per package, for [usageDate] only: minutes, or null for the rest of the day. */
    val grants: Map<String, Int?>,
    val usageDate: String,
    /** The child's open asks per package. */
    val asks: Map<String, Ask>,
    val fallback: Fallback,
) {
    data class Decision(val kind: String, val dailyMinutes: Int?)
    data class Ask(val id: String, val createdAtMs: Long)
    data class Fallback(val enabled: Boolean, val cost: Int, val minutes: Int, val afterMinutes: Int)

    /** The mode applies on [today] (family-local). */
    fun active(today: LocalDate): Boolean = since != null && !today.isBefore(since)

    /**
     * Time left today in ms for [pkg], which no parent rule or pool covers, or null when it is open.
     * [usedMs] is what the phone counted for [pkg] today; [today] is the family-local date.
     */
    fun remaining(pkg: String, today: LocalDate, usedMs: Long): Long? {
        if (!active(today) || pkg in essentials) return null
        // Grants are for the snapshot's day only; after midnight they are gone until the next sync.
        val granted = today.toString() == usageDate && grants.containsKey(pkg)
        val allDay = granted && grants[pkg] == null
        val grantMs = if (granted) (grants[pkg] ?: 0)*60_000L else 0L
        val decision = decisions[pkg]
        return when (decision?.kind) {
            ALLOW -> null
            BLOCK -> 0L
            LIMIT -> if (allDay) null
                else ((decision.dailyMinutes ?: 0)*60_000L + grantMs - usedMs).coerceAtLeast(0)
            else -> when {
                allDay -> null
                !granted -> 0L
                else -> (grantMs - usedMs).coerceAtLeast(0)
            }
        }
    }

    /** The parent closed [pkg] outright: the block screen says so and offers no ask. */
    fun blocked(pkg: String): Boolean = decisions[pkg]?.kind == BLOCK

    /** What the block screen offers for a closed [pkg] at [nowMs]. */
    fun ask(pkg: String, nowMs: Long): AskFacts {
        val asked = asks[pkg]
        val ready = asked != null && fallback.enabled &&
            nowMs >= asked.createdAtMs + fallback.afterMinutes*60_000L
        return AskFacts(
            packageName = pkg,
            asked = asked != null,
            fallbackEnabled = fallback.enabled,
            fallbackReady = ready,
            fallbackCost = fallback.cost,
            fallbackMinutes = fallback.minutes,
            minutesToFallback = if (asked == null || !fallback.enabled || ready) null
                else ((asked.createdAtMs + fallback.afterMinutes*60_000L - nowMs + 59_999)/60_000).toInt(),
        )
    }

    companion object {
        const val ALLOW = "allow"
        const val LIMIT = "limit"
        const val BLOCK = "block"

        /** The snapshot's `app_mode`, or null for an open child (the key is absent). */
        fun parse(snapshot: JSONObject): ClosedMode? {
            val mode = snapshot.optJSONObject("app_mode") ?: return null
            if (mode.optString("mode") != "closed") return null
            val since = mode.optString("since").takeIf { it.isNotBlank() && it != "null" }
                ?.let { runCatching { LocalDate.parse(it) }.getOrNull() }
            val essentials = mode.optJSONArray("essentials")?.let { list ->
                (0 until list.length()).map { list.optString(it) }.filter { it.isNotBlank() }.toSet()
            } ?: emptySet()
            val decisions = mode.optJSONArray("decisions")?.let { list ->
                (0 until list.length()).mapNotNull { i ->
                    val d = list.optJSONObject(i) ?: return@mapNotNull null
                    val pkg = d.optString("package_name").takeIf { it.isNotBlank() } ?: return@mapNotNull null
                    pkg to Decision(d.optString("decision"),
                        if (d.isNull("daily_minutes")) null else d.optInt("daily_minutes"))
                }.toMap()
            } ?: emptyMap()
            val grants = mode.optJSONArray("grants")?.let { list ->
                (0 until list.length()).mapNotNull { i ->
                    val g = list.optJSONObject(i) ?: return@mapNotNull null
                    val pkg = g.optString("package_name").takeIf { it.isNotBlank() } ?: return@mapNotNull null
                    pkg to (if (g.isNull("minutes")) null else g.optInt("minutes"))
                }.toMap()
            } ?: emptyMap()
            val asks = mode.optJSONArray("requests")?.let { list ->
                (0 until list.length()).mapNotNull { i ->
                    val r = list.optJSONObject(i) ?: return@mapNotNull null
                    val pkg = r.optString("package_name").takeIf { it.isNotBlank() } ?: return@mapNotNull null
                    val at = runCatching { Instant.parse(r.optString("created_at")).toEpochMilli() }
                        .getOrNull() ?: return@mapNotNull null
                    pkg to Ask(r.optString("id"), at)
                }.toMap()
            } ?: emptyMap()
            val fb = mode.optJSONObject("fallback")
            return ClosedMode(
                since = since,
                essentials = essentials,
                decisions = decisions,
                grants = grants,
                usageDate = snapshot.optString("usage_date"),
                asks = asks,
                fallback = Fallback(
                    enabled = fb?.optBoolean("enabled") ?: false,
                    cost = fb?.optInt("coin_cost") ?: 0,
                    minutes = fb?.optInt("minutes") ?: 0,
                    afterMinutes = fb?.optInt("after_minutes", 10) ?: 10,
                ),
            )
        }
    }
}

/** The ask side of the block screen for an app closed by [ClosedMode]. */
data class AskFacts(
    val packageName: String,
    /** The child already asked; the parents were told. */
    val asked: Boolean,
    /** A parent lets coins open an asked-for app after the wait. */
    val fallbackEnabled: Boolean,
    /** The wait is over: coins may open it now. */
    val fallbackReady: Boolean,
    val fallbackCost: Int,
    val fallbackMinutes: Int,
    /** Whole minutes until coins may open it, while waiting. */
    val minutesToFallback: Int?,
)
