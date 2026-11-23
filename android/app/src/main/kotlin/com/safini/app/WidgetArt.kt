package com.safini.app

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RadialGradient
import android.graphics.RectF
import android.graphics.Shader
import android.graphics.Typeface
import android.text.Layout
import android.text.StaticLayout
import android.text.TextPaint
import android.text.TextUtils
import kotlin.math.min
import kotlin.math.sqrt

/**
 * One home-screen widget drawn as a picture: a coloured card, Fini large and
 * off the edge, the big outlined number, a line about the day, the week and a
 * chip. Launchers such as HyperOS swap a widget's fonts for their own, so the
 * card is painted here, in Nunito, and shown in a single ImageView.
 */
data class WidgetArt(
    val top: Int,
    val bottom: Int,
    val icon: String,
    val headline: String,
    val line: String,
    val pose: Pose,
    /** Short day names oldest first, each with whether it counts; the last is today. */
    val week: List<Pair<String, Boolean>>? = null,
    val chip: String? = null,
) {
    companion object {
        val PINE = 0xFF1F7058.toInt() to 0xFF0C3429.toInt()
        val GOLD = 0xFFD68426.toInt() to 0xFF964812.toInt()
        val NIGHT = 0xFF1E345C.toInt() to 0xFF0C142C.toInt()
        val ALERT = 0xFFD2553C.toInt() to 0xFF8E2A1E.toInt()

        /** Below this width (dp) the card drops the week and the chip. */
        const val SMALL_WIDTH = 220f

        /** Keeps the bitmap well under the binder limit a widget update goes through. */
        private const val MAX_BYTES = 3_000_000
    }

    fun render(context: Context, widthDp: Float, heightDp: Float): Bitmap {
        val density = context.resources.displayMetrics.density
        val scale = min(density, sqrt(MAX_BYTES / 4f / (widthDp * heightDp)))
        val w = (widthDp * scale).toInt().coerceAtLeast(1)
        val h = (heightDp * scale).toInt().coerceAtLeast(1)
        val bitmap = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        val dp = { v: Float -> v * scale }
        val small = widthDp < SMALL_WIDTH

        val card = RectF(0f, 0f, w.toFloat(), h.toFloat())
        val clip = Path().apply { addRoundRect(card, dp(24f), dp(24f), Path.Direction.CW) }
        canvas.clipPath(clip)
        canvas.drawRect(card, Paint().apply {
            shader = LinearGradient(0f, 0f, 0f, h.toFloat(), top, bottom, Shader.TileMode.CLAMP)
        })

        // Fini, large, past the bottom-right corner, on a soft glow.
        val fini = fini(context)
        var textRight = w - dp(16f)
        if (fini != null) {
            val fh = if (small) h * 0.62f else h * 1.0f
            val fw = min(fh * fini.width / fini.height, w * (if (small) 0.62f else 0.44f))
            val realH = fw * fini.height / fini.width
            val left = w - fw + fw * 0.06f
            val topY = h - realH + realH * (if (small) 0.08f else 0.14f)
            val cx = left + fw / 2
            val cy = topY + realH / 2
            canvas.drawCircle(cx, cy, fw * 0.62f, Paint().apply {
                shader = RadialGradient(cx, cy, fw * 0.62f, 0x30FFFFFF, 0x00FFFFFF, Shader.TileMode.CLAMP)
            })
            canvas.drawBitmap(fini, null, RectF(left, topY, left + fw, topY + realH),
                Paint(Paint.FILTER_BITMAP_FLAG or Paint.ANTI_ALIAS_FLAG))
            if (!small) textRight = left + fw * 0.12f
        }

        val pad = dp(14f)
        var y = pad

        // The big number: an emoji, then the outlined headline, shrunk to fit.
        val heavy = font(context, R.font.nunito_extrabold)
        var size = dp(if (small) 26f else 33f)
        val iconPaint = TextPaint(Paint.ANTI_ALIAS_FLAG)
        val fill = TextPaint(Paint.ANTI_ALIAS_FLAG).apply { typeface = heavy; color = 0xFFFFFFFF.toInt() }
        val room = (if (small) w - 2 * pad else textRight - pad)
        while (size > dp(14f)) {
            iconPaint.textSize = size * 0.9f
            fill.textSize = size
            if (iconPaint.measureText(icon) + dp(6f) + fill.measureText(headline) <= room) break
            size -= dp(1f)
        }
        val stroke = TextPaint(fill).apply {
            style = Paint.Style.STROKE
            strokeWidth = size * 0.16f
            strokeJoin = Paint.Join.ROUND
            color = 0xFF0C231C.toInt()
        }
        val baseline = y - fill.fontMetrics.ascent * 0.92f
        canvas.drawText(icon, pad, baseline - size * 0.04f, iconPaint)
        val hx = pad + iconPaint.measureText(icon) + dp(6f)
        val shown = TextUtils.ellipsize(headline, fill, room - (hx - pad), TextUtils.TruncateAt.END).toString()
        canvas.drawText(shown, hx, baseline, stroke)
        canvas.drawText(shown, hx, baseline, fill)
        y = baseline + fill.fontMetrics.descent + dp(2f)

        // The line about the day.
        val linePaint = TextPaint(Paint.ANTI_ALIAS_FLAG).apply {
            typeface = font(context, R.font.nunito_bold)
            textSize = dp(if (small) 13f else 15.5f)
            color = 0xFFEAF4F0.toInt()
        }
        val lineLayout = StaticLayout.Builder
            .obtain(line, 0, line.length, linePaint, room.toInt().coerceAtLeast(1))
            .setMaxLines(if (small) 2 else 1)
            .setEllipsize(TextUtils.TruncateAt.END)
            .setAlignment(Layout.Alignment.ALIGN_NORMAL)
            .setIncludePad(false)
            .build()
        canvas.save()
        canvas.translate(pad, y)
        lineLayout.draw(canvas)
        canvas.restore()
        y += lineLayout.height + dp(4f)

        if (small) return bitmap

        // The week sits on the bottom edge, like a streak calendar. With room
        // for it, the chip's text becomes a quieter line under the first one;
        // without, the chip takes the bottom edge instead.
        val week = week
        val labelSize = dp(11.5f)
        val r = dp(11f)
        val weekH = labelSize + dp(4f) + 2 * r
        val weekTop = h - pad - weekH
        val chipLine = chip?.let {
            TextPaint(Paint.ANTI_ALIAS_FLAG).apply {
                typeface = font(context, R.font.nunito_extrabold)
                textSize = dp(13.5f)
                color = 0xD9FFFFFF.toInt()
            }
        }
        val chipLineH = chipLine?.let { it.fontMetrics.descent - it.fontMetrics.ascent } ?: 0f
        if (week != null && y + chipLineH + dp(2f) <= weekTop) {
            if (chip != null && chipLine != null) {
                val shown = TextUtils.ellipsize(chip, chipLine, room, TextUtils.TruncateAt.END).toString()
                canvas.drawText(shown, pad, y - chipLine.fontMetrics.ascent, chipLine)
            }
            val label = TextPaint(Paint.ANTI_ALIAS_FLAG).apply {
                typeface = font(context, R.font.nunito_bold)
                textSize = labelSize
                color = 0xFFD3E6DE.toInt()
                textAlign = Paint.Align.CENTER
            }
            val step = min(dp(33f), (room - 2 * r) / (week.size - 1).coerceAtLeast(1))
            week.forEachIndexed { i, (name, done) ->
                val cx = pad + r + i * step
                canvas.drawText(name, cx, weekTop + labelSize, label)
                day(canvas, cx, weekTop + labelSize + dp(4f) + r, r, done, today = i == week.lastIndex, dp)
            }
        } else if (chip != null) {
            val chipH = dp(28f)
            chip(context, canvas, chip, pad, h - pad - chipH, chipH, room, dp)
        }
        return bitmap
    }

    private fun day(canvas: Canvas, cx: Float, cy: Float, r: Float, done: Boolean, today: Boolean, dp: (Float) -> Float) {
        val paint = Paint(Paint.ANTI_ALIAS_FLAG)
        when {
            done -> {
                paint.color = 0xFFE8A33D.toInt()
                canvas.drawCircle(cx, cy, r, paint)
                paint.style = Paint.Style.STROKE
                paint.strokeWidth = dp(1.6f)
                paint.color = 0xFFFFD27A.toInt()
                canvas.drawCircle(cx, cy, r, paint)
                paint.color = 0xFFFFFFFF.toInt()
                paint.strokeWidth = dp(3f)
                paint.strokeCap = Paint.Cap.ROUND
                paint.strokeJoin = Paint.Join.ROUND
                canvas.drawPath(Path().apply {
                    moveTo(cx - r * 0.42f, cy + r * 0.02f)
                    lineTo(cx - r * 0.1f, cy + r * 0.34f)
                    lineTo(cx + r * 0.46f, cy - r * 0.32f)
                }, paint)
            }
            today -> {
                paint.style = Paint.Style.STROKE
                paint.strokeWidth = dp(2f)
                paint.color = 0xFFFFD27A.toInt()
                canvas.drawCircle(cx, cy, r - dp(1f), paint)
                paint.style = Paint.Style.FILL
                canvas.drawCircle(cx, cy, r * 0.26f, paint)
            }
            else -> {
                paint.color = 0x26FFFFFF
                canvas.drawCircle(cx, cy, r, paint)
                paint.style = Paint.Style.STROKE
                paint.strokeWidth = dp(1.5f)
                paint.color = 0x66FFFFFF
                canvas.drawCircle(cx, cy, r - dp(0.75f), paint)
            }
        }
    }

    private fun chip(context: Context, canvas: Canvas, text: String, x: Float, top: Float, h: Float, room: Float, dp: (Float) -> Float) {
        val paint = TextPaint(Paint.ANTI_ALIAS_FLAG).apply {
            typeface = font(context, R.font.nunito_extrabold)
            textSize = dp(13.5f)
            color = 0xFFFFFFFF.toInt()
        }
        val shown = TextUtils.ellipsize(text, paint, room - dp(24f), TextUtils.TruncateAt.END).toString()
        val width = paint.measureText(shown) + dp(24f)
        canvas.drawRoundRect(RectF(x, top, x + width, top + h), h / 2, h / 2,
            Paint(Paint.ANTI_ALIAS_FLAG).apply { color = 0x40000000 })
        val baseline = top + h / 2 - (paint.fontMetrics.ascent + paint.fontMetrics.descent) / 2
        canvas.drawText(shown, x + dp(12f), baseline, paint)
    }

    private fun font(context: Context, id: Int): Typeface =
        runCatching { context.resources.getFont(id) }.getOrDefault(Typeface.DEFAULT_BOLD)

    /** The 600px poses the app ships for Flutter, sharper than the drawables. */
    private fun fini(context: Context): Bitmap? = runCatching {
        context.assets.open("flutter_assets/assets/mascot/fini-${pose.asset}.png").use(BitmapFactory::decodeStream)
    }.getOrNull()
}
