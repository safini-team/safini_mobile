package com.safini.app

import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test
import kotlin.math.abs

class FiniMotionTest {
    private fun at(pose: FiniPose, layer: FiniLayer, t: Float, x: Float, y: Float) =
        FloatArray(2).also { FiniMotion.offset(pose, layer, t, x, y, it) }

    private val pieces = FiniPose.entries.map { it to FiniLayer.BODY } + listOf(
        FiniPose.RELAXED to FiniLayer.MUG, FiniPose.RELAXED to FiniLayer.STEAM,
        FiniPose.STOP to FiniLayer.SIGN, FiniPose.FIRM to FiniLayer.PHONE)

    /** Where the layer's own file has paint, across and down: beyond it nothing is seen to move. */
    private fun painted(layer: FiniLayer) = when (layer) {
        FiniLayer.BODY -> 0..480 to 0..512
        FiniLayer.MUG -> 214..298 to 276..367
        FiniLayer.STEAM -> 243..275 to 236..288
        FiniLayer.SIGN -> 8..165 to 84..270
        FiniLayer.PHONE -> 335..462 to 290..504
    }

    @Test fun `the loop ends where it began, so it never jumps`() {
        for ((pose, layer) in pieces) for (x in 0..480 step 40) for (y in 0..512 step 32) {
            val start = at(pose, layer, 0f, x.toFloat(), y.toFloat())
            val end = at(pose, layer, FiniMotion.LOOP_SECONDS, x.toFloat(), y.toFloat())
            assertEquals("$pose $layer", start[0], end[0], .05f)
            assertEquals("$pose $layer", start[1], end[1], .05f)
        }
    }

    @Test fun `no frame makes a leap`() {
        for ((pose, layer) in pieces) for (x in painted(layer).first step 10) for (y in painted(layer).second step 10) {
            var last = at(pose, layer, 0f, x.toFloat(), y.toFloat())
            for (frame in 1..360) {
                val now = at(pose, layer, frame/60f, x.toFloat(), y.toFloat())
                assertTrue("$pose $layer $frame", abs(now[0]-last[0]) < 6 && abs(now[1]-last[1]) < 6)
                last = now
            }
        }
    }

    @Test fun `the mug reaches the beak and the hands go with it`() {
        val mug = at(FiniPose.RELAXED, FiniLayer.MUG, 2f, 256f, 318f)
        val beak = at(FiniPose.RELAXED, FiniLayer.BODY, 2f, 243f, 236f)
        // The rim is at 278 in the drawing, the tip of the beak at 236.
        assertTrue(278+mug[1] < 236+beak[1]+6)
        for (hand in listOf(222f, 290f)) {
            val moved = at(FiniPose.RELAXED, FiniLayer.BODY, 2f, hand, 318f)
            assertEquals(mug[1], moved[1], 7f)
        }
        assertEquals(0f, FiniMotion.alpha(FiniLayer.STEAM, 2f), .001f)
        assertEquals(1f, FiniMotion.alpha(FiniLayer.STEAM, 0f), .001f)
    }

    @Test fun `standing Fini keeps the feet on the ground`() {
        for (pose in listOf(FiniPose.ENCOURAGING, FiniPose.FIRM, FiniPose.STOP, FiniPose.UNIMPRESSED))
            for (frame in 0..360) {
                val foot = at(pose, FiniLayer.BODY, frame/60f, 180f, 500f)
                assertEquals(0f, foot[0], .01f)
                assertEquals(0f, foot[1], .01f)
            }
    }
}
