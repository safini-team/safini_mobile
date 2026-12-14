package com.safini.app

import org.json.JSONArray
import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import java.time.Instant
import java.time.LocalDate

class ClosedModeTest {
    private val today = LocalDate.of(2026, 12, 11)
    private val game = "com.supercell.brawlstars"

    private fun snapshot(
        since: String? = "2026-12-11",
        decisions: JSONArray = JSONArray(),
        grants: JSONArray = JSONArray(),
        requests: JSONArray = JSONArray(),
        usageDate: String = "2026-12-11",
    ) = JSONObject()
        .put("usage_date", usageDate)
        .put("app_mode", JSONObject()
            .put("mode", "closed")
            .put("since", since ?: JSONObject.NULL)
            .put("essentials", JSONArray().put("com.whatsapp"))
            .put("decisions", decisions)
            .put("grants", grants)
            .put("requests", requests)
            .put("fallback", JSONObject().put("enabled", true).put("coin_cost", 50).put("minutes", 15).put("after_minutes", 10)))

    private fun mode(snapshot: JSONObject) = ClosedMode.parse(snapshot)!!

    @Test
    fun anOpenChildHasNoClosedMode() {
        // Today's phones get no `app_mode` key: nothing in this class applies to them.
        assertNull(ClosedMode.parse(JSONObject().put("usage_date", "2026-12-11")))
        assertNull(ClosedMode.parse(JSONObject().put("app_mode", JSONObject().put("mode", "open"))))
    }

    @Test
    fun itStartsOnTheDayItWasSwitchedOnFor() {
        val tomorrow = mode(snapshot(since = "2026-12-12"))
        assertNull(tomorrow.remaining(game, today, 0))
        assertEquals(0L, tomorrow.remaining(game, today.plusDays(1), 0))
        assertNull(mode(snapshot(since = null)).remaining(game, today, 0))
    }

    @Test
    fun anAppNobodyAnsweredForIsClosedAndEssentialsAreOpen() {
        val closed = mode(snapshot())
        assertEquals(0L, closed.remaining(game, today, 0))
        assertNull(closed.remaining("com.whatsapp", today, 0))
    }

    @Test
    fun aParentsAnswerDecides() {
        val decisions = JSONArray()
            .put(JSONObject().put("package_name", "allowed.app").put("decision", "allow").put("daily_minutes", JSONObject.NULL))
            .put(JSONObject().put("package_name", "blocked.app").put("decision", "block").put("daily_minutes", JSONObject.NULL))
            .put(JSONObject().put("package_name", game).put("decision", "limit").put("daily_minutes", 30))
        val m = mode(snapshot(decisions = decisions))
        assertNull(m.remaining("allowed.app", today, 999_999))
        assertEquals(0L, m.remaining("blocked.app", today, 0))
        assertTrue(m.blocked("blocked.app"))
        assertEquals(20*60_000L, m.remaining(game, today, 10*60_000L))
        assertEquals(0L, m.remaining(game, today, 45*60_000L))
    }

    @Test
    fun grantsAddMinutesForTheirDayOnly() {
        val grants = JSONArray()
            .put(JSONObject().put("package_name", game).put("minutes", 15))
            .put(JSONObject().put("package_name", "all.day").put("minutes", JSONObject.NULL))
        val m = mode(snapshot(grants = grants))
        assertEquals(10*60_000L, m.remaining(game, today, 5*60_000L))
        assertNull(m.remaining("all.day", today, 0))
        // After midnight, before the next sync, yesterday's grants are gone.
        assertEquals(0L, m.remaining(game, today.plusDays(1), 0))
        assertEquals(0L, m.remaining("all.day", today.plusDays(1), 0))
    }

    @Test
    fun coinsOpenAnAskedAppOnlyAfterTheWait() {
        val asked = Instant.parse("2026-12-11T10:00:00Z").toEpochMilli()
        val requests = JSONArray().put(JSONObject().put("id", "r1").put("package_name", game).put("created_at", "2026-12-11T10:00:00Z"))
        val m = mode(snapshot(requests = requests))

        val notAsked = m.ask("other.app", asked)
        assertFalse(notAsked.asked)
        assertNull(notAsked.minutesToFallback)

        val waiting = m.ask(game, asked + 3*60_000)
        assertTrue(waiting.asked)
        assertFalse(waiting.fallbackReady)
        assertEquals(7, waiting.minutesToFallback)

        val ready = m.ask(game, asked + 10*60_000)
        assertTrue(ready.fallbackReady)
        assertEquals(50, ready.fallbackCost)
        assertEquals(15, ready.fallbackMinutes)
        assertNull(ready.minutesToFallback)
    }

    @Test
    fun theBlockScreenAsksForAnAppClosedByTheMode() {
        val ask = AskFacts(game, asked = false, fallbackEnabled = true, fallbackReady = false,
            fallbackCost = 50, fallbackMinutes = 15, minutesToFallback = null)
        val facts = BlockFacts(slug = "", appName = "Brawl Stars", paused = false, dayCap = false, canUnlock = false,
            cost = 0, minutes = 0, balance = 0, allowanceMinutes = 0, resetInMinutes = 60, remainingSeconds = 0, ask = ask)
        assertEquals(BlockScreen.ASK, facts.screen)
        // A parent's "closed" is a pause, not an ask.
        assertEquals(BlockScreen.PAUSED, facts.copy(paused = true, ask = null).screen)
        // Without an ask, the screens are exactly what they were.
        assertEquals(BlockScreen.OUT_OF_TIME, facts.copy(ask = null).screen)
    }

    @Test
    fun asksReadTheTimestampTheApiWrites() {
        // FastAPI writes UTC as `+00:00` with microseconds; older Android rejects that in Instant.parse.
        val written = "2026-12-12T11:37:49.277794+00:00"
        val ms = Instant.parse("2026-12-12T11:37:49.277Z").toEpochMilli()
        assertEquals(ms, ClosedMode.serverTime(written))
        assertEquals(ms, ClosedMode.serverTime("2026-12-12T11:37:49.277Z"))
        assertNull(ClosedMode.serverTime(""))
        assertNull(ClosedMode.serverTime("not a time"))

        val requests = JSONArray().put(JSONObject().put("id", "r1").put("package_name", game).put("created_at", written))
        val asked = mode(snapshot(requests = requests)).ask(game, ms + 60_000)
        assertTrue(asked.asked)
        assertEquals(9, asked.minutesToFallback)
    }

    @Test
    fun aNoIsForTodayAndThreeAsksCloseTheDay() {
        fun withAsks(count: Int, last: String?, requests: JSONArray = JSONArray()): ClosedMode {
            val snap = snapshot(requests = requests)
            snap.getJSONObject("app_mode")
                .put("max_asks_per_day", 3)
                .put("asks_today", JSONArray().put(JSONObject().put("package_name", game)
                    .put("count", count).put("last_answer", last ?: JSONObject.NULL)))
            return mode(snap)
        }
        val now = Instant.parse("2026-12-11T12:00:00Z").toEpochMilli()

        // One "no": turned down, two asks left, no coins.
        val once = withAsks(1, "no").ask(game, now)
        assertTrue(once.declined)
        assertFalse(once.closedToday)
        assertEquals(2, once.asksLeft)
        assertEquals(3, once.asksMax)
        assertFalse(once.fallbackReady)

        // The third "no": closed until tomorrow.
        val spent = withAsks(3, "no").ask(game, now)
        assertTrue(spent.closedToday)
        assertEquals(0, spent.asksLeft)

        // The third ask still waiting: not closed, the wait and coins still apply.
        val waiting = JSONArray().put(JSONObject().put("id", "r3").put("package_name", game)
            .put("created_at", "2026-12-11T11:00:00+00:00"))
        val third = withAsks(3, null, waiting).ask(game, now)
        assertFalse(third.closedToday)
        assertTrue(third.asked)
        assertTrue(third.fallbackReady)

        // An older server sends no cap: nothing changes.
        val old = mode(snapshot()).ask(game, now)
        assertNull(old.asksLeft)
        assertFalse(old.declined)
        assertFalse(old.closedToday)
    }
}
