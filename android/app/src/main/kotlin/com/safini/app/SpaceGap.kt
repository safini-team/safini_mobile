package com.safini.app

/**
 * Time the child spends in another [Space]. Its apps never show up in UsageStats
 * here, so all this user sees is its front app pausing and nothing of its own
 * resuming, with the screen on and unlocked.
 *
 * Only that pause starts a stretch, never a front app that is merely unknown
 * (service start, boot, Usage Access granted again), and a stretch counts only
 * once it has lasted [THRESHOLD_MS], so a slow app start is not time in a space.
 * A child who was in a space when the screen went off is back in it after the
 * unlock, unless something of this user resumes.
 *
 * Pure so the event orders can be unit tested.
 */
class SpaceGap {
    private var since: Long? = null
    private var counted = 0L
    private var away = false
    private var locked = false
    private var dark = false

    /**
     * This user's front activity paused and nothing took its place. Going to sleep
     * pauses the top app after the screen-off and lock screen events, so a pause
     * while dark or locked is the phone sleeping, never the child opening a space.
     */
    fun left(at: Long) { if (!dark && !locked) start(at) }
    /** Something of this user's is in front again. */
    fun resumed() { since = null; away = false }
    fun screenOff() { dark = true; since = null }
    fun keyguardShown() { locked = true; since = null }
    fun screenOn(at: Long) { dark = false; if (!locked && away) start(at) }
    fun keyguardHidden(at: Long) { locked = false; dark = false; if (away) start(at) }
    /** Boot, a clock change or Usage Access coming back: what came before is unknown. */
    fun reset() { since = null; away = false }

    /** The stretch up to [now] not counted yet, once it is long enough and a space is open to be in. */
    fun take(now: Long, spaceOpen: Boolean): Pair<Long, Long>? {
        val start = since ?: return null
        if (now - start < THRESHOLD_MS) return null
        val from = counted
        counted = maxOf(counted, now)
        if (!spaceOpen || now <= from) return null
        away = true
        return from to now
    }

    private fun start(at: Long) { if (since == null) { since = at; counted = at } }

    companion object { const val THRESHOLD_MS = 15_000L }
}
