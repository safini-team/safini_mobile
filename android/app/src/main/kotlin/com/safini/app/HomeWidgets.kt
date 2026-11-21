package com.safini.app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.res.Configuration
import android.os.Build
import android.util.SizeF
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import java.time.LocalDateTime
import java.util.Locale

/**
 * The child's widget: Fini, today's tasks, the streak, coins and time left.
 * Fed by the child phone's sync every minute (see [HomeWidgets.onSync]).
 */
class ChildWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) =
        ids.forEach { HomeWidgets.drawChild(context, manager, it) }

    override fun onAppWidgetOptionsChanged(context: Context, manager: AppWidgetManager, id: Int, options: android.os.Bundle) =
        HomeWidgets.drawChild(context, manager, id)
}

/** The parent's widget: tasks waiting to be checked, the child's screen time. Fed by the app. */
class ParentWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) =
        ids.forEach { HomeWidgets.drawParent(context, manager, it) }

    override fun onAppWidgetOptionsChanged(context: Context, manager: AppWidgetManager, id: Int, options: android.os.Bundle) =
        HomeWidgets.drawParent(context, manager, id)
}

/**
 * Storage and drawing for both widgets. The data lives in `HomeWidgetPreferences`,
 * the file the Flutter `home_widget` plugin writes, so the app (and its
 * background push handler) and this service share one place:
 * `child_name`, `child_day`, `parent_day` (JSON) and `language`.
 */
object HomeWidgets {
    private const val PREFS = "HomeWidgetPreferences"

    /** Below this width (dp) the small layout is used. */
    private const val MEDIUM_MIN_WIDTH = 220

    private fun prefs(context: Context) = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    /** After each sync on the child's phone: the day as the server sees it, and the time left here. */
    fun onSync(context: Context, snapshot: JSONObject, minutesLeft: Int?) {
        val prefs = prefs(context)
        val day = ChildDay.fromSnapshot(snapshot, prefs.getString("child_name", "") ?: "", minutesLeft)
        val json = day.toJson().toString()
        if (prefs.getString("child_day", null) == json) return
        prefs.edit().putString("child_day", json).apply()
        refresh(context, ChildWidgetProvider::class.java)
    }

    fun refresh(context: Context, provider: Class<out AppWidgetProvider>) {
        val manager = AppWidgetManager.getInstance(context) ?: return
        val ids = manager.getAppWidgetIds(ComponentName(context, provider))
        if (ids.isEmpty()) return
        context.sendBroadcast(
            Intent(context, provider)
                .setAction(AppWidgetManager.ACTION_APPWIDGET_UPDATE)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids)
        )
    }

    fun drawChild(context: Context, manager: AppWidgetManager, id: Int) {
        val prefs = prefs(context)
        val progress = runCatching { prefs.getString("child_progress", null)?.let(::JSONObject) }.getOrNull()
        val synced = runCatching { ChildDay.fromJson(prefs.getString("child_day", null)?.let(::JSONObject)) }.getOrNull()
        // Before the first sync, the app's own view of the day is enough to draw.
        val day = (synced ?: progress?.let { ChildDay(name = prefs.getString("child_name", "") ?: "") })
            ?.withAppProgress(progress)
        manager.updateAppWidget(id, views(context, manager, id) { layout, small -> child(context, layout, small, day) })
    }

    fun drawParent(context: Context, manager: AppWidgetManager, id: Int) {
        val day = runCatching { ParentDay.fromJson(prefs(context).getString("parent_day", null)?.let(::JSONObject)) }.getOrNull()
        manager.updateAppWidget(id, views(context, manager, id) { layout, small -> parent(context, layout, small, day) })
    }

    /** Both layouts on Android 12+, where the launcher picks by size; one before that, by the widget's width. */
    private fun views(context: Context, manager: AppWidgetManager, id: Int, build: (Int, Boolean) -> RemoteViews): RemoteViews {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            return RemoteViews(
                mapOf(
                    SizeF(100f, 100f) to build(R.layout.widget_small, true),
                    SizeF(MEDIUM_MIN_WIDTH.toFloat(), 100f) to build(R.layout.widget_medium, false),
                )
            )
        }
        val width = manager.getAppWidgetOptions(id).getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH)
        val small = width in 1 until MEDIUM_MIN_WIDTH
        return build(if (small) R.layout.widget_small else R.layout.widget_medium, small)
    }

    /** Strings in the language the person reads Safini in, not the phone's. */
    private fun localized(context: Context): Context {
        val language = prefs(context).getString("language", null) ?: EnforcementStore(context).language
        val config = Configuration(context.resources.configuration)
        config.setLocale(Locale.forLanguageTag(language))
        return context.createConfigurationContext(config)
    }

    private fun openApp(context: Context): PendingIntent = PendingIntent.getActivity(
        context, 0,
        Intent(context, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP),
        PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
    )

    private fun drawable(pose: Pose): Int = when (pose) {
        Pose.WAVE -> R.drawable.widget_fini_wave
        Pose.WAIT -> R.drawable.widget_fini_wait
        Pose.POINT -> R.drawable.widget_fini_point
        Pose.CHEER -> R.drawable.widget_fini_cheer
        Pose.SLEEP -> R.drawable.widget_fini_sleep
        Pose.SLEEP_ZZZ -> R.drawable.widget_fini_sleep_zzz
        Pose.RELAX -> R.drawable.widget_fini_relax
        Pose.GIFT -> R.drawable.widget_fini_gift
    }

    private fun minutes(res: Context, minutes: Int): String {
        val (h, m) = HomeWidgetMood.hoursAndMinutes(minutes)
        return if (h == 0) res.getString(R.string.w_minutes, m) else res.getString(R.string.w_hours, h, m)
    }

    private fun shell(context: Context, layout: Int, pose: Pose, night: Boolean): RemoteViews {
        val views = RemoteViews(context.packageName, layout)
        views.setOnClickPendingIntent(R.id.widget_root, openApp(context))
        views.setImageViewResource(R.id.widget_fini, drawable(pose))
        if (night) {
            views.setInt(R.id.widget_root, "setBackgroundResource", R.drawable.widget_bg_night)
            views.setTextColor(R.id.widget_title, 0xFFFFFFFF.toInt())
            views.setTextColor(R.id.widget_note, 0xFFA8C9BB.toInt())
            if (layout == R.layout.widget_medium) views.setTextColor(R.id.widget_progress_label, 0xFFFFFFFF.toInt())
            else views.setTextColor(R.id.widget_chip1, 0xFFFFFFFF.toInt())
        }
        return views
    }

    private fun child(context: Context, layout: Int, small: Boolean, day: ChildDay?): RemoteViews {
        val res = localized(context)
        val now = LocalDateTime.now()
        if (day == null) {
            return shell(context, layout, Pose.WAVE, false).apply {
                setTextViewText(R.id.widget_title, res.getString(R.string.w_empty_title))
                setTextViewText(R.id.widget_note, res.getString(R.string.w_empty_note))
                hideDetails(this, layout)
            }
        }
        val mood = HomeWidgetMood.child(day, now.hour)
        val pose = if (mood == ChildMood.NIGHT) HomeWidgetMood.nightPose(now.dayOfYear) else mood.pose
        val views = shell(context, layout, pose, mood.night)
        val left = day.tasksTotal - day.tasksDone
        val time = day.minutesLeft?.let { minutes(res, it) }
        val (title, note) = when (mood) {
            ChildMood.MORNING -> (if (day.name.isBlank()) res.getString(R.string.w_morning_title_plain)
                else res.getString(R.string.w_morning_title, day.name)) to res.getString(R.string.w_morning_note, day.tasksTotal)
            ChildMood.PROGRESS -> res.getString(R.string.w_progress_title, left) to res.getString(R.string.w_progress_note)
            ChildMood.LOW_TIME -> res.getString(R.string.w_low_title) to res.getString(R.string.w_low_note, time ?: "")
            ChildMood.DONE -> res.getString(R.string.w_done_title) to res.getString(R.string.w_done_note)
            ChildMood.NO_TASKS -> res.getString(R.string.w_none_title) to res.getString(R.string.w_none_note)
            ChildMood.NIGHT -> res.getString(R.string.w_night_title) to res.getString(R.string.w_night_note)
        }
        if (small) {
            views.setTextViewText(R.id.widget_title,
                if (left > 0) res.getString(R.string.w_small_left, left) else res.getString(R.string.w_small_done))
            views.setTextViewText(R.id.widget_note, time?.let { "⏳ $it" } ?: res.getString(R.string.w_night_note).takeIf { mood.night } ?: "")
            views.setTextViewText(R.id.widget_chip1, "🔥 ${day.streak}")
            views.setTextViewText(R.id.widget_chip2, "💰 ${day.coins}")
            if (mood.alert) views.setTextColor(R.id.widget_note, 0xFFC2452D.toInt())
            return views
        }
        views.setTextViewText(R.id.widget_title, title)
        views.setTextViewText(R.id.widget_note, note)
        views.setTextViewText(R.id.widget_progress_label, res.getString(R.string.w_tasks_progress, day.tasksDone, day.tasksTotal))
        views.setProgressBar(R.id.widget_progress, 100, if (day.tasksTotal == 0) 0 else day.tasksDone * 100 / day.tasksTotal, false)
        views.setTextViewText(R.id.widget_chip1, res.getString(R.string.w_streak, day.streak))
        views.setTextViewText(R.id.widget_chip2, "💰 ${day.coins}")
        if (time == null) views.setViewVisibility(R.id.widget_chip3, View.GONE)
        else {
            views.setTextViewText(R.id.widget_chip3, "⏳ $time")
            if (mood.alert) {
                views.setInt(R.id.widget_chip3, "setBackgroundResource", R.drawable.widget_chip_alert)
                views.setTextColor(R.id.widget_chip3, 0xFFC2452D.toInt())
            }
        }
        return views
    }

    private fun parent(context: Context, layout: Int, small: Boolean, day: ParentDay?): RemoteViews {
        val res = localized(context)
        val now = LocalDateTime.now()
        if (day == null) {
            return shell(context, layout, Pose.GIFT, false).apply {
                setTextViewText(R.id.widget_title, res.getString(R.string.w_empty_title))
                setTextViewText(R.id.widget_note, res.getString(R.string.widget_parent_description))
                hideDetails(this, layout)
            }
        }
        val mood = HomeWidgetMood.parent(day, now.hour)
        val pose = if (mood == ParentMood.NIGHT) HomeWidgetMood.nightPose(now.dayOfYear) else mood.pose
        val views = shell(context, layout, pose, mood.night)
        val screen = day.limitMinutes?.let { "📱 ${minutes(res, day.usedMinutes)} / ${minutes(res, it)}" }
            ?: "📱 ${minutes(res, day.usedMinutes)}"
        if (small) {
            views.setTextViewText(R.id.widget_chip1, day.name)
            views.setViewVisibility(R.id.widget_chip2, View.GONE)
            views.setTextViewText(R.id.widget_title,
                if (day.pending > 0) res.getString(R.string.p_small_pending, day.pending) else res.getString(R.string.p_small_calm))
            views.setTextViewText(R.id.widget_note, screen)
            return views
        }
        val (title, note) = when (mood) {
            ParentMood.PENDING -> res.getString(R.string.p_pending_title, day.name) to res.getString(R.string.p_pending_note, day.pending)
            ParentMood.CALM -> res.getString(R.string.p_calm_title, day.name) to res.getString(R.string.p_calm_note)
            ParentMood.NIGHT -> res.getString(R.string.w_night_title) to res.getString(R.string.p_night_note)
        }
        views.setTextViewText(R.id.widget_title, title)
        views.setTextViewText(R.id.widget_note, note)
        views.setTextViewText(R.id.widget_progress_label, screen)
        if (day.limitMinutes == null || day.limitMinutes == 0) views.setViewVisibility(R.id.widget_progress, View.GONE)
        else views.setProgressBar(R.id.widget_progress, 100, (day.usedMinutes * 100 / day.limitMinutes).coerceIn(0, 100), false)
        views.setTextViewText(R.id.widget_chip1, res.getString(R.string.w_streak, day.streak))
        views.setViewVisibility(R.id.widget_chip2, View.GONE)
        if (day.pending > 0) {
            views.setTextViewText(R.id.widget_chip3, res.getString(R.string.p_check))
            views.setInt(R.id.widget_chip3, "setBackgroundResource", R.drawable.widget_chip_button)
            views.setTextColor(R.id.widget_chip3, 0xFFFFFFFF.toInt())
        } else views.setViewVisibility(R.id.widget_chip3, View.GONE)
        return views
    }

    private fun hideDetails(views: RemoteViews, layout: Int) {
        if (layout == R.layout.widget_medium) {
            views.setViewVisibility(R.id.widget_progress_row, View.GONE)
            views.setViewVisibility(R.id.widget_chip3, View.GONE)
        }
        views.setViewVisibility(R.id.widget_chip1, View.GONE)
        views.setViewVisibility(R.id.widget_chip2, View.GONE)
    }
}
