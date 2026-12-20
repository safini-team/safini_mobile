package com.safini.app

/**
 * UsageStats can file an activity event a moment after the time it carries. A
 * read that already moved past that time never sees it, so the home screen
 * opening after "Close" was missed and the block screen came back over it.
 * Each read therefore looks back [LAG] ms, and this remembers what it already
 * handled in that stretch so nothing runs twice.
 */
class LateEvents {
    private val seen = HashMap<String, Long>()

    /** Where a read that ends where the last one did should start. */
    fun readFrom(cursor: Long) = maxOf(0L, cursor - LAG)

    /** True the first time an event is offered, false for a repeat or one too old to matter. */
    fun first(cursor: Long, time: Long, type: Int, pkg: String?, activity: String?): Boolean {
        val oldest = cursor - LAG
        if (time < oldest) return false
        seen.values.removeAll { it < oldest }
        return seen.put("$time|$type|$pkg|$activity", time) == null
    }

    fun clear() = seen.clear()

    companion object { const val LAG = 2_000L }
}
