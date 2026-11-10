package com.safini.app

import org.junit.Assert.*
import org.junit.Test

class SpaceGapTest {
    private val t0 = 1_700_000_000_000L
    private fun at(seconds: Int) = t0 + seconds * 1_000L

    @Test fun timeAfterThePauseCountsOnceItIsLongEnough() {
        val gap = SpaceGap()
        gap.left(at(0))
        assertNull(gap.take(at(10), spaceOpen = true))
        assertEquals(at(0) to at(20), gap.take(at(20), spaceOpen = true))
        assertEquals(at(20) to at(30), gap.take(at(30), spaceOpen = true))
        gap.resumed()
        assertNull(gap.take(at(60), spaceOpen = true))
    }

    @Test fun aSlowAppStartIsNotTimeInASpace() {
        val gap = SpaceGap()
        gap.left(at(0))
        assertNull(gap.take(at(14), spaceOpen = true))
        gap.resumed()
        assertNull(gap.take(at(30), spaceOpen = true))
    }

    @Test fun nothingCountsWhileNoSpaceIsOpen() {
        val gap = SpaceGap()
        gap.left(at(0))
        assertNull(gap.take(at(20), spaceOpen = false))
        // Unlocked later in the same stretch: only the time from then on is in it.
        assertEquals(at(20) to at(30), gap.take(at(30), spaceOpen = true))
    }

    @Test fun theLockScreenIsNeverCountedAndTheUnlockPicksTheStretchBackUp() {
        val gap = SpaceGap()
        gap.left(at(0))
        assertEquals(at(0) to at(20), gap.take(at(20), spaceOpen = true))
        gap.screenOff()
        gap.keyguardShown()
        gap.screenOn(at(60))
        assertNull(gap.take(at(80), spaceOpen = true))
        gap.keyguardHidden(at(90))
        assertNull(gap.take(at(100), spaceOpen = true))
        assertEquals(at(90) to at(110), gap.take(at(110), spaceOpen = true))
    }

    @Test fun withoutALockScreenTheScreenComingOnPicksTheStretchBackUp() {
        val gap = SpaceGap()
        gap.left(at(0))
        gap.take(at(20), spaceOpen = true)
        gap.screenOff()
        assertNull(gap.take(at(50), spaceOpen = true))
        gap.screenOn(at(100))
        assertEquals(at(100) to at(120), gap.take(at(120), spaceOpen = true))
    }

    @Test fun anAppOfThisUserAfterTheUnlockEndsTheStretch() {
        val gap = SpaceGap()
        gap.left(at(0))
        gap.take(at(20), spaceOpen = true)
        gap.screenOff()
        gap.keyguardShown()
        gap.keyguardHidden(at(60))
        gap.resumed()
        assertNull(gap.take(at(100), spaceOpen = true))
    }

    @Test fun aStretchTooShortToCountDoesNotComeBackAfterTheScreenTurnsOn() {
        val gap = SpaceGap()
        gap.left(at(0))
        gap.screenOff()
        gap.screenOn(at(60))
        assertNull(gap.take(at(100), spaceOpen = true))
    }

    @Test fun resetForgetsWhereTheChildWas() {
        val gap = SpaceGap()
        gap.left(at(0))
        gap.take(at(20), spaceOpen = true)
        gap.reset()
        assertNull(gap.take(at(40), spaceOpen = true))
        gap.screenOn(at(50))
        assertNull(gap.take(at(80), spaceOpen = true))
    }

    @Test fun theSameMomentIsCountedOnce() {
        val gap = SpaceGap()
        gap.left(at(0))
        assertEquals(at(0) to at(20), gap.take(at(20), spaceOpen = true))
        assertNull(gap.take(at(20), spaceOpen = true))
        assertNull(gap.take(at(19), spaceOpen = true))
    }

    @Test fun aPauseAfterTheScreenGoesOffIsThePhoneSleeping() {
        val gap = SpaceGap()
        gap.screenOff()
        gap.left(at(1))
        assertNull(gap.take(at(600), spaceOpen = true))
        gap.screenOn(at(600))
        assertNull(gap.take(at(700), spaceOpen = true))
    }

    @Test fun aPauseAfterTheLockScreenShowsIsThePhoneSleeping() {
        val gap = SpaceGap()
        gap.screenOff()
        gap.keyguardShown()
        gap.left(at(1))
        gap.screenOn(at(300))
        assertNull(gap.take(at(400), spaceOpen = true))
        gap.keyguardHidden(at(400))
        assertNull(gap.take(at(500), spaceOpen = true))
    }

    @Test fun aPauseWithTheLockScreenUpButTheScreenOnStillDoesNotCount() {
        val gap = SpaceGap()
        gap.keyguardShown()
        gap.left(at(0))
        assertNull(gap.take(at(60), spaceOpen = true))
    }

    @Test fun afterWakingUpAPauseStartsAStretchAgain() {
        val gap = SpaceGap()
        gap.screenOff()
        gap.keyguardShown()
        gap.screenOn(at(10))
        gap.keyguardHidden(at(12))
        gap.left(at(20))
        assertEquals(at(20) to at(40), gap.take(at(40), spaceOpen = true))
    }
}
