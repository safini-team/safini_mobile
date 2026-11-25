package com.safini.app

import org.json.JSONObject

/**
 * What the home-screen widgets show, and how Fini feels about it. Pure, so the
 * rules are unit-tested without a launcher.
 *
 * The child's day comes from the sync the child's phone makes every minute
 * (`today`, `balance`, the daily cap) plus the name the app saved. The
 * parent's comes from the app whenever Today loads, and a task push bumps the
 * waiting count in between.
 */
data class ChildDay(
    val name: String = "",
    val tasksDone: Int = 0,
    val tasksTotal: Int = 0,
    val coins: Int = 0,
    val streak: Int = 0,
    /** Minutes of screen time left today; null when the parent set no daily cap. */
    val minutesLeft: Int? = null,
    /** Whether tasks and streak came from the server's `today`; if not, the app's own count wins. */
    val serverToday: Boolean = false,
) {
    fun toJson(): JSONObject = JSONObject()
        .put("name", name).put("tasks_done", tasksDone).put("tasks_total", tasksTotal)
        .put("coins", coins).put("streak", streak)
        .put("minutes_left", minutesLeft ?: JSONObject.NULL).put("server_today", serverToday)

    /**
     * Tasks, streak and coins from what the child's app saw last (`child_progress`),
     * for a server from before `today`. A server count is never overridden.
     */
    fun withAppProgress(progress: JSONObject?): ChildDay {
        if (progress == null) return this
        val coins = if (progress.has("coins")) progress.optInt("coins") else coins
        if (serverToday) return this
        return copy(
            tasksDone = progress.optInt("tasks_done", tasksDone),
            tasksTotal = progress.optInt("tasks_total", tasksTotal),
            streak = progress.optInt("streak", streak),
            coins = if (this.coins == 0) coins else this.coins,
        )
    }

    companion object {
        fun fromJson(json: JSONObject?): ChildDay? = json?.let {
            ChildDay(
                name = it.optString("name"),
                tasksDone = it.optInt("tasks_done"),
                tasksTotal = it.optInt("tasks_total"),
                coins = it.optInt("coins"),
                streak = it.optInt("streak"),
                minutesLeft = if (it.isNull("minutes_left")) null else it.optInt("minutes_left"),
                serverToday = it.optBoolean("server_today"),
            )
        }

        /** The day from a sync snapshot, keeping the name the app saved. */
        fun fromSnapshot(snapshot: JSONObject, name: String, minutesLeft: Int?): ChildDay {
            val today = snapshot.optJSONObject("today")
            return ChildDay(
                name = name,
                tasksDone = today?.optInt("tasks_done") ?: 0,
                tasksTotal = today?.optInt("tasks_total") ?: 0,
                coins = snapshot.optInt("balance"),
                streak = today?.optInt("streak_days") ?: 0,
                minutesLeft = minutesLeft,
                serverToday = today != null,
            )
        }
    }
}

data class ParentDay(
    val name: String = "",
    val pending: Int = 0,
    val usedMinutes: Int = 0,
    /** The child's daily cap in minutes; null when there is none. */
    val limitMinutes: Int? = null,
    val streak: Int = 0,
    /** Whether a task of the child's was approved today, so today counts toward the streak. */
    val todayDone: Boolean = false,
) {
    fun toJson(): JSONObject = JSONObject()
        .put("name", name).put("pending", pending).put("used_minutes", usedMinutes)
        .put("limit_minutes", limitMinutes ?: JSONObject.NULL).put("streak", streak)
        .put("today_done", todayDone)

    companion object {
        fun fromJson(json: JSONObject?): ParentDay? = json?.let {
            ParentDay(
                name = it.optString("name"),
                pending = it.optInt("pending"),
                usedMinutes = it.optInt("used_minutes"),
                limitMinutes = if (it.isNull("limit_minutes")) null else it.optInt("limit_minutes"),
                streak = it.optInt("streak"),
                todayDone = it.optBoolean("today_done"),
            )
        }
    }
}

/** Fini's poses; [asset] names `assets/mascot/fini-<asset>.png`. */
enum class Pose(val asset: String) {
    WAVE("wave"), WAIT("wait"), POINT("point"), CHEER("cheer"),
    SLEEP("sleep"), SLEEP_ZZZ("sleep-zzz"), RELAX("relax"), GIFT("gift"),
}

enum class ChildMood(val pose: Pose, val night: Boolean = false, val alert: Boolean = false) {
    MORNING(Pose.WAVE),
    PROGRESS(Pose.WAIT),
    LOW_TIME(Pose.POINT, alert = true),
    DONE(Pose.CHEER),
    NO_TASKS(Pose.RELAX),
    NIGHT(Pose.SLEEP, night = true),
}

enum class ParentMood(val pose: Pose, val night: Boolean = false) {
    PENDING(Pose.GIFT),
    CALM(Pose.RELAX),
    NIGHT(Pose.SLEEP, night = true),
}

/** At or under this many minutes left, the child's widget warns. */
const val LOW_MINUTES = 10

object HomeWidgetMood {
    /** Night is from 21:00 to 6:00 on the phone's clock. */
    fun isNight(hour: Int): Boolean = hour >= 21 || hour < 6

    /**
     * Which picture the clock calls for: the date (the week row ends today)
     * and night, morning or day. The widget is redrawn when this changes even
     * if the day's numbers did not.
     */
    fun scene(now: java.time.LocalDateTime): String {
        val part = when {
            isNight(now.hour) -> "night"
            now.hour < 12 -> "morning"
            else -> "day"
        }
        return "${now.toLocalDate()}-$part"
    }

    /** Fini sleeps two ways, one night each: in a nightcap, or in his cap with "Zzz". */
    fun nightPose(dayOfYear: Int): Pose = if (dayOfYear % 2 == 0) Pose.SLEEP else Pose.SLEEP_ZZZ

    fun child(day: ChildDay, hour: Int): ChildMood = when {
        isNight(hour) -> ChildMood.NIGHT
        day.minutesLeft != null && day.minutesLeft <= LOW_MINUTES -> ChildMood.LOW_TIME
        day.tasksTotal == 0 -> ChildMood.NO_TASKS
        day.tasksDone >= day.tasksTotal -> ChildMood.DONE
        day.tasksDone == 0 && hour < 12 -> ChildMood.MORNING
        else -> ChildMood.PROGRESS
    }

    /** A task waiting is news even at night: the parent may still be up. */
    fun parent(day: ParentDay, hour: Int): ParentMood = when {
        day.pending > 0 -> ParentMood.PENDING
        isNight(hour) -> ParentMood.NIGHT
        else -> ParentMood.CALM
    }

    /**
     * The week row: [days] circles ending today, oldest first. A day counts when
     * a task was approved on it (the server's streak), so with a streak of 3 and
     * nothing yet today, the three days before today are ticked.
     */
    fun week(streak: Int, todayDone: Boolean, days: Int = 5): List<Boolean> {
        val past = (streak - if (todayDone) 1 else 0).coerceAtLeast(0)
        return (days - 1 downTo 0).map { ago -> if (ago == 0) todayDone else ago <= past }
    }

    /** "45", or hours and minutes as the caller's units read: (2, 10). */
    fun hoursAndMinutes(minutes: Int): Pair<Int, Int> = (minutes.coerceAtLeast(0) / 60) to (minutes.coerceAtLeast(0) % 60)
}
