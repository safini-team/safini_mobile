package com.safini.app

import android.animation.ValueAnimator
import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Paint
import android.view.View
import android.view.animation.LinearInterpolator
import kotlin.math.roundToInt

/**
 * Fini on the block screen, alive: drinks tea, laughs, waves. It bends the ready drawing on a
 * small grid (see [FiniMotion]), so there is no video and no frame set to load.
 * Stands still when the phone has animations off.
 */
class FiniView(context: Context, private val pose: FiniPose, private val artSize: Int) : View(context) {
    private class Piece(val layer: FiniLayer, val bitmap: Bitmap) {
        val cells = FiniMotion.cells(layer)
        val grid = FloatArray((cells+1)*(cells+1)*2)
    }

    private val pieces = files(pose).mapNotNull { (layer, file) ->
        BitmapFactory.decodeResource(resources, file)?.let { Piece(layer, it) }
    }
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
    private val moved = FloatArray(2)
    private var seconds = 0f
    private var loop: ValueAnimator? = null

    fun play() {
        if (loop != null || !isAttachedToWindow || !ValueAnimator.areAnimatorsEnabled()) return
        loop = ValueAnimator.ofFloat(0f, FiniMotion.LOOP_SECONDS).apply {
            duration = (FiniMotion.LOOP_SECONDS*1000).toLong()
            repeatCount = ValueAnimator.INFINITE
            interpolator = LinearInterpolator()
            addUpdateListener {
                // 30 drawings a second: these slow moves look the same at 60 and cost twice the work.
                val now = it.animatedValue as Float
                if (now < seconds || now-seconds >= FRAME) { seconds = now; invalidate() }
            }
            start()
        }
    }

    override fun onDetachedFromWindow() {
        loop?.cancel()
        loop = null
        super.onDetachedFromWindow()
    }

    override fun onDraw(canvas: Canvas) {
        val body = pieces.firstOrNull()?.bitmap ?: return
        val scale = artSize.toFloat()/maxOf(body.width, body.height)
        canvas.translate((width-body.width*scale)/2, (height-body.height*scale)/2)
        canvas.scale(scale, scale)
        for (piece in pieces) {
            val bitmap = piece.bitmap
            val cells = piece.cells
            val grid = piece.grid
            var i = 0
            for (row in 0..cells) for (column in 0..cells) {
                val x = bitmap.width*column/cells.toFloat()
                val y = bitmap.height*row/cells.toFloat()
                FiniMotion.offset(pose, piece.layer, seconds, x, y, moved)
                grid[i++] = x+moved[0]
                grid[i++] = y+moved[1]
            }
            paint.alpha = (255*FiniMotion.alpha(piece.layer, seconds)).roundToInt()
            canvas.drawBitmapMesh(bitmap, cells, cells, grid, 0, null, 0, paint)
        }
    }

    private companion object {
        /** A little under 1/30 s, so a frame that comes slightly early still counts. */
        const val FRAME = .03f

        fun files(pose: FiniPose) = when (pose) {
            FiniPose.RELAXED -> listOf(FiniLayer.BODY to R.drawable.mascot_relaxed,
                FiniLayer.STEAM to R.drawable.mascot_relaxed_steam, FiniLayer.MUG to R.drawable.mascot_relaxed_mug)
            FiniPose.ENCOURAGING -> listOf(FiniLayer.BODY to R.drawable.mascot_encouraging)
            FiniPose.FIRM -> listOf(FiniLayer.BODY to R.drawable.mascot_firm, FiniLayer.PHONE to R.drawable.mascot_firm_phone)
            FiniPose.STOP -> listOf(FiniLayer.BODY to R.drawable.mascot_stop, FiniLayer.SIGN to R.drawable.mascot_stop_sign)
            FiniPose.SUPERHERO -> listOf(FiniLayer.BODY to R.drawable.mascot_superhero)
            FiniPose.UNIMPRESSED -> listOf(FiniLayer.BODY to R.drawable.mascot_unimpressed)
        }
    }
}
