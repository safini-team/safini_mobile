package com.safini.app

import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class HomeWidgetDayTest {
    private val day = ChildDay(name = "Umar", tasksDone = 1, tasksTotal = 4, coins = 340, streak = 5, minutesLeft = 45)

    @Test
    fun nightWinsOverEverything() {
        assertEquals(ChildMood.NIGHT, HomeWidgetMood.child(day.copy(minutesLeft = 2), 22))
        assertEquals(ChildMood.NIGHT, HomeWidgetMood.child(day, 5))
        assertEquals(ChildMood.PROGRESS, HomeWidgetMood.child(day, 6))
    }

    @Test
    fun lowTimeWarnsBeforeTasks() {
        assertEquals(ChildMood.LOW_TIME, HomeWidgetMood.child(day.copy(minutesLeft = 10), 15))
        assertEquals(ChildMood.LOW_TIME, HomeWidgetMood.child(day.copy(minutesLeft = 0, tasksDone = 4), 15))
        assertEquals(ChildMood.PROGRESS, HomeWidgetMood.child(day.copy(minutesLeft = 11), 15))
        // No daily cap: never a time warning.
        assertEquals(ChildMood.PROGRESS, HomeWidgetMood.child(day.copy(minutesLeft = null), 15))
    }

    @Test
    fun tasksDecideTheDay() {
        assertEquals(ChildMood.NO_TASKS, HomeWidgetMood.child(day.copy(tasksDone = 0, tasksTotal = 0), 15))
        assertEquals(ChildMood.DONE, HomeWidgetMood.child(day.copy(tasksDone = 4), 15))
        assertEquals(ChildMood.MORNING, HomeWidgetMood.child(day.copy(tasksDone = 0), 9))
        assertEquals(ChildMood.PROGRESS, HomeWidgetMood.child(day.copy(tasksDone = 0), 13))
    }

    @Test
    fun parentSeesWaitingTasksEvenAtNight() {
        val parent = ParentDay(name = "Umar", pending = 2)
        assertEquals(ParentMood.PENDING, HomeWidgetMood.parent(parent, 23))
        assertEquals(ParentMood.CALM, HomeWidgetMood.parent(parent.copy(pending = 0), 15))
        assertEquals(ParentMood.NIGHT, HomeWidgetMood.parent(parent.copy(pending = 0), 23))
    }

    @Test
    fun theDayComesFromTheSyncAndKeepsTheName() {
        val snapshot = JSONObject()
            .put("balance", 340)
            .put("today", JSONObject().put("tasks_done", 2).put("tasks_total", 4).put("streak_days", 5))
        assertEquals(
            ChildDay("Umar", 2, 4, 340, 5, 45, serverToday = true),
            ChildDay.fromSnapshot(snapshot, "Umar", 45),
        )
        // A server from before `today` reads as an empty day, not a crash.
        assertEquals(ChildDay("Umar", 0, 0, 7, 0, null), ChildDay.fromSnapshot(JSONObject().put("balance", 7), "Umar", null))
    }

    @Test
    fun daysSurviveTheirJson() {
        assertEquals(day, ChildDay.fromJson(day.toJson()))
        assertEquals(day.copy(minutesLeft = null), ChildDay.fromJson(day.copy(minutesLeft = null).toJson()))
        val parent = ParentDay("Umar", 2, 80, 120, 5, todayDone = true)
        assertEquals(parent, ParentDay.fromJson(parent.toJson()))
        assertEquals(parent.copy(limitMinutes = null), ParentDay.fromJson(parent.copy(limitMinutes = null).toJson()))
        assertNull(ChildDay.fromJson(null))
    }

    @Test
    fun theAppsCountFillsInForAnOlderServerOnly() {
        val progress = JSONObject().put("tasks_done", 3).put("tasks_total", 5).put("streak", 6).put("coins", 400)
        val older = ChildDay.fromSnapshot(JSONObject().put("balance", 340), "Umar", 45)
        assertEquals(ChildDay("Umar", 3, 5, 340, 6, 45), older.withAppProgress(progress))
        val newer = ChildDay.fromSnapshot(
            JSONObject().put("balance", 340).put("today", JSONObject().put("tasks_done", 1).put("tasks_total", 2).put("streak_days", 4)),
            "Umar", 45,
        )
        assertEquals(newer, newer.withAppProgress(progress))
        // Before any sync: the app's coins too.
        assertEquals(ChildDay("Umar", 3, 5, 400, 6, null), ChildDay(name = "Umar").withAppProgress(progress))
        assertEquals(older, older.withAppProgress(null))
    }

    @Test
    fun finiSleepsTwoWaysOnAlternateNights() {
        assertEquals(Pose.SLEEP, HomeWidgetMood.nightPose(324))
        assertEquals(Pose.SLEEP_ZZZ, HomeWidgetMood.nightPose(325))
    }

    @Test
    fun hoursAndMinutes() {
        assertEquals(0 to 45, HomeWidgetMood.hoursAndMinutes(45))
        assertEquals(2 to 10, HomeWidgetMood.hoursAndMinutes(130))
        assertEquals(0 to 0, HomeWidgetMood.hoursAndMinutes(-3))
    }

    @Test
    fun theWeekTicksTheStreakEndingToday() {
        assertEquals(listOf(false, false, true, true, false), HomeWidgetMood.week(2, todayDone = false))
        assertEquals(listOf(false, false, false, true, true), HomeWidgetMood.week(2, todayDone = true))
        assertEquals(listOf(true, true, true, true, true), HomeWidgetMood.week(30, todayDone = true))
        assertEquals(listOf(false, false, false, false, false), HomeWidgetMood.week(0, todayDone = false))
    }

    @Test
    fun theSceneChangesWithTheClockAndTheDate() {
        val at = { d: Int, h: Int -> java.time.LocalDateTime.of(2026, 11, d, h, 30) }
        assertEquals("2026-11-24-night", HomeWidgetMood.scene(at(24, 22)))
        assertEquals("2026-11-25-night", HomeWidgetMood.scene(at(25, 3)))
        assertEquals("2026-11-25-morning", HomeWidgetMood.scene(at(25, 9)))
        assertEquals("2026-11-25-day", HomeWidgetMood.scene(at(25, 15)))
    }
}
