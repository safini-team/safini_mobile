package com.safini.app

import org.junit.Assert.*
import org.junit.Test

class LateEventsTest {
    private val t0 = 1_700_000_000_000L
    private val resumed = 1

    @Test fun aReadLooksBackForEventsFiledLate() {
        assertEquals(t0 - LateEvents.LAG, LateEvents().readFrom(t0))
        assertEquals(0L, LateEvents().readFrom(500))
    }

    @Test fun theHomeScreenFiledAfterTheReadIsStillSeenOnce() {
        val late = LateEvents()
        // First read ends at t0+500 and the game is in front.
        assertTrue(late.first(t0, t0 + 100, resumed, "game", "Main"))
        // The home screen resumed at t0+400 but only shows up in the next read.
        assertFalse(late.first(t0 + 500, t0 + 100, resumed, "game", "Main"))
        assertTrue(late.first(t0 + 500, t0 + 400, resumed, "launcher", "Home"))
        // And the read after that does not handle it again.
        assertFalse(late.first(t0 + 1_000, t0 + 400, resumed, "launcher", "Home"))
    }

    @Test fun eventsOlderThanTheLookBackAreLeftAlone() {
        val late = LateEvents()
        assertFalse(late.first(t0, t0 - LateEvents.LAG - 1, resumed, "game", "Main"))
        assertTrue(late.first(t0, t0 - LateEvents.LAG, resumed, "game", "Main"))
    }

    @Test fun theSameMomentInTwoAppsCountsAsTwoEvents() {
        val late = LateEvents()
        assertTrue(late.first(t0, t0, 2, "game", "Main"))
        assertTrue(late.first(t0, t0, resumed, "launcher", "Home"))
    }
}
