package com.safini.app

import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.cos
import kotlin.math.sin
import kotlin.math.sqrt

/** What Fini does on the block screen, one pose per drawing. */
enum class FiniPose { RELAXED, ENCOURAGING, FIRM, STOP, SUPERHERO, UNIMPRESSED }

/** A piece of the drawing with its own file: things held in a hand must not stretch with the body. */
enum class FiniLayer { BODY, MUG, STEAM, SIGN, PHONE }

/**
 * How each drawing moves: where a point of the 512 px tall picture goes at a moment of the loop.
 * Only arithmetic, so it is cheap to run for a small grid on every frame and easy to test.
 * At the start and the end of the loop every pose is back at its drawing.
 */
object FiniMotion {
    const val LOOP_SECONDS = 6f

    private class Move {
        var x = 0f
        var y = 0f
        var dx = 0f
        var dy = 0f
        fun shift(weight: Float, byX: Float, byY: Float) { dx += weight*byX; dy += weight*byY }
        fun turn(weight: Float, pivotX: Float, pivotY: Float, degrees: Float) {
            if (weight == 0f || degrees == 0f) return
            val angle = degrees*PI.toFloat()/180
            val u = x-pivotX
            val v = y-pivotY
            shift(weight, cos(angle)*u-sin(angle)*v-u, sin(angle)*u+cos(angle)*v-v)
        }
        fun grow(radius: Float, centerX: Float, centerY: Float, by: Float) =
            shift(near(centerX, centerY, radius, radius, .3f), (x-centerX)*by, (y-centerY)*by)
        /** 1 inside the ellipse, easing to 0 at its edge. */
        fun near(centerX: Float, centerY: Float, radiusX: Float, radiusY: Float, soft: Float) =
            ((x-centerX)/radiusX).let { u ->
            val v = (y-centerY)/radiusY
            val square = u*u+v*v
            if (square >= 1) 0f else 1-ease(1-soft, 1f, sqrt(square))
        }
        /** 1 on the head, 0 on the body. */
        fun head(from: Float = 232f, to: Float = 292f) = 1-ease(from, to, y)
    }

    /** One for all points: a new one for each would keep the garbage collector busy on every frame. */
    private val move = Move()

    /** Writes the offset of the point ([x], [y]) at [t] seconds into [out]. Main thread only. */
    fun offset(pose: FiniPose, layer: FiniLayer, t: Float, x: Float, y: Float, out: FloatArray) {
        val m = move
        m.x = x
        m.y = y
        m.dx = 0f
        m.dy = 0f
        when (layer) {
            FiniLayer.BODY -> body(m, pose, t)
            FiniLayer.MUG -> { m.turn(1f, 255f, 320f, -7*sip(t)); mug(m, 1f, t, breath = true) }
            FiniLayer.STEAM -> {
                mug(m, 1f, t, breath = true)
                m.shift(1-ease(236f, 290f, y), 5*sin(t*TURN/2+y/14), 0f)
            }
            FiniLayer.SIGN -> m.turn(1f, 105f, 305f, 3.4f*hold(t, .4f, .9f, 2.5f, 3f)*(1-cos((t-.4f)*TURN*1.4f)))
            FiniLayer.PHONE -> m.turn(1f, 395f, 505f, 3.5f*shake(t, 3.2f, 4.4f, 3f))
        }
        out[0] = m.dx
        out[1] = m.dy
    }

    /** Grid cells a side: what moves as one piece needs only its corners. */
    fun cells(layer: FiniLayer) = when (layer) {
        FiniLayer.BODY -> 24
        FiniLayer.STEAM -> 12
        else -> 1
    }

    /** The steam is gone while the mug is at the beak. */
    fun alpha(layer: FiniLayer, t: Float) = if (layer == FiniLayer.STEAM) 1-sip(t) else 1f

    private fun body(m: Move, pose: FiniPose, t: Float) {
        when (pose) {
            FiniPose.RELAXED -> {
                // Lifts the mug, bends to it, drinks, then a quiet laugh that shakes the feet.
                val laugh = laugh(t)
                val head = m.head(215f, 290f)
                m.turn(head, 215f, 265f, 4*sip(t)+2.2f*laugh-3*hold(t, 3.3f, 3.7f, 4.8f, 5.4f))
                m.shift(head, 0f, 6*sip(t)-3*abs(laugh))
                mug(m, m.near(256f, 320f, 185f, 125f, .8f)*ease(205f, 290f, m.y), t, breath = false)
                m.turn(m.near(213f, 412f, 62f, 60f, .7f), 213f, 450f, 5*laugh)
                m.turn(m.near(356f, 412f, 62f, 60f, .7f), 356f, 450f, -5*laugh)
            }
            FiniPose.ENCOURAGING -> {
                val nod = hold(t, .4f, .9f, 2.2f, 2.8f)
                m.turn(m.head()*(1-ease(330f, 375f, m.x)), 206f, 275f, -3.5f*nod+1.5f*breath(t))
                val arm = m.near(395f, 250f, 95f, 120f, .5f)*ease(168f, 182f, m.y)*ease(338f, 372f, m.x)
                m.turn(arm, 345f, 330f, 9*shake(t, .5f, 2.3f, 1.8f))
                m.shift(arm, 0f, -7*nod)
                m.grow(34f, 384f, 115f, .22f*sin(t*TURN/1.5f))
                m.grow(34f, 416f, 157f, .22f*sin(t*TURN/1.5f+1.3f))
            }
            FiniPose.FIRM -> {
                val no = shake(t, .6f, 2.6f, 1.1f)
                m.shift(m.head(), 11*no, 0f)
                m.turn(m.head(), 206f, 275f, 2.5f*no)
            }
            FiniPose.STOP -> {
                val no = shake(t, 3.1f, 4.9f, 1.1f)
                m.shift(m.head(), 8*no, 0f)
                m.turn(m.head(), 275f, 275f, 3*no)
            }
            FiniPose.SUPERHERO -> {
                val flame = m.near(140f, 440f, 95f, 95f, .6f)
                val push = sin(t*TURN*3)
                val flicker = 3*sin(t*TURN*4)
                m.shift(flame, -5-6*push+flicker, 5+6*push+flicker)
                val cape = (1-ease(60f, 215f, m.x))*(1-ease(300f, 330f, m.y))*ease(150f, 185f, m.y)
                m.shift(cape, 0f, 8*sin(t*TURN/1.5f-m.x/40))
                m.turn(m.near(395f, 135f, 62f, 75f, .6f), 350f, 215f, 12*shake(t, .6f, 3f, 1.7f))
                m.grow(38f, 450f, 184f, .16f*sin(t*TURN/1.5f))
                m.grow(38f, 106f, 335f, .16f*sin(t*TURN/1.5f+1.5f))
                m.shift(1f, 3*sin(t*TURN/3), -4*sin(t*TURN/1.5f))
                return
            }
            FiniPose.UNIMPRESSED -> {
                val tilt = hold(t, .5f, 1.1f, 2.4f, 3f)-.7f*hold(t, 3.2f, 3.8f, 5f, 5.6f)
                val head = m.head(240f, 330f)
                m.turn(head, 195f, 300f, 6*tilt)
                m.shift(head, 0f, 3*abs(tilt))
            }
        }
        // Breathing: the chest rises, the feet stay on the ground.
        m.shift(1-ease(200f, 500f, m.y), 0f, -2.5f*breath(t))
    }

    private fun mug(m: Move, weight: Float, t: Float, breath: Boolean) =
        m.shift(weight, -7*sip(t), -39*sip(t)-3*abs(laugh(t))-if (breath) 1.5f*breath(t) else 0f)

    private const val TURN = 2*PI.toFloat()
    private fun breath(t: Float) = sin(t*TURN/3)
    private fun sip(t: Float) = hold(t, .6f, 1.5f, 2.5f, 3.2f)
    private fun laugh(t: Float) = shake(t, 3.5f, 5.1f, 3.2f)

    private fun ease(from: Float, to: Float, value: Float): Float {
        val part = ((value-from)/(to-from)).coerceIn(0f, 1f)
        return part*part*(3-2*part)
    }

    /** Up between [a] and [b], down between [c] and [d]. */
    private fun hold(t: Float, a: Float, b: Float, c: Float, d: Float) = ease(a, b, t)*(1-ease(c, d, t))

    /** Back and forth [hertz] times a second between [from] and [to], soft at both ends. */
    private fun shake(t: Float, from: Float, to: Float, hertz: Float) =
        if (t <= from || t >= to) 0f else sin((t-from)*hertz*TURN)*sin(PI.toFloat()*(t-from)/(to-from))
}
