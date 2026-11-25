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
import android.widget.RemoteViews
import org.json.JSONObject
import java.time.LocalDate
import java.time.LocalDateTime
import java.time.format.TextStyle
import java.util.Locale

/**
 * The child's widget: Fini, the streak, today's tasks, coins and time left.
 * Fed by the child phone's sync every minute (see [HomeWidgets.onSync]).
 */
class ChildWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) =
        ids.forEach { HomeWidgets.drawChild(context, manager, it) }

    override fun onAppWidgetOptionsChanged(context: Context, manager: AppWidgetManager, id: Int, options: android.os.Bundle) =
        HomeWidgets.drawChild(context, manager, id)
}

/** The parent's widget: tasks waiting to be checked, the streak, the child's screen time. Fed by the app. */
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

    private fun prefs(context: Context) = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    /**
     * After each sync on the child's phone: the day as the server sees it, and
     * the time left here. Redraws when either changes, or the clock moves the
     * widget into night, morning or a new date.
     */
    fun onSync(context: Context, snapshot: JSONObject, minutesLeft: Int?) {
        val prefs = prefs(context)
        val day = ChildDay.fromSnapshot(snapshot, prefs.getString("child_name", "") ?: "", minutesLeft)
        val json = day.toJson().toString()
        val scene = HomeWidgetMood.scene(LocalDateTime.now())
        if (prefs.getString("child_day", null) == json && prefs.getString("child_scene", null) == scene) return
        prefs.edit().putString("child_day", json).putString("child_scene", scene).apply()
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
        show(context, manager, id, child(localized(context), day))
    }

    fun drawParent(context: Context, manager: AppWidgetManager, id: Int) {
        val day = runCatching { ParentDay.fromJson(prefs(context).getString("parent_day", null)?.let(::JSONObject)) }.getOrNull()
        show(context, manager, id, parent(localized(context), day))
    }

    /** Paints the card at the widget's size and puts it on the home screen. */
    private fun show(context: Context, manager: AppWidgetManager, id: Int, art: WidgetArt) {
        val (width, height) = size(manager, id)
        val views = RemoteViews(context.packageName, R.layout.widget_art)
        views.setOnClickPendingIntent(R.id.widget_root, openApp(context))
        runCatching { art.render(context, width, height) }.onSuccess { views.setImageViewBitmap(R.id.widget_art, it) }
        views.setContentDescription(R.id.widget_art, "${art.headline}. ${art.line}")
        manager.updateAppWidget(id, views)
    }

    /**
     * The widget's size in dp. On Android 12+ the launcher's first reported
     * size is the one on screen (HyperOS also lists a taller one it never
     * uses); before that, portrait min width by max height.
     */
    private fun size(manager: AppWidgetManager, id: Int): Pair<Float, Float> {
        val options = manager.getAppWidgetOptions(id)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            @Suppress("DEPRECATION")
            val sizes = options.getParcelableArrayList<SizeF>(AppWidgetManager.OPTION_APPWIDGET_SIZES)
            sizes?.firstOrNull()?.let { if (it.width > 0 && it.height > 0) return it.width to it.height }
        }
        val width = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH)
        val height = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT)
        return (if (width > 0) width.toFloat() else 320f) to (if (height > 0) height.toFloat() else 170f)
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

    private fun minutes(res: Context, minutes: Int): String {
        val (h, m) = HomeWidgetMood.hoursAndMinutes(minutes)
        return if (h == 0) res.getString(R.string.w_minutes, m) else res.getString(R.string.w_hours, h, m)
    }

    private fun days(res: Context, n: Int) = res.resources.getQuantityString(R.plurals.w_days, n, n)

    /** The last five days with short names in the reader's language, today last. */
    private fun week(res: Context, streak: Int, todayDone: Boolean): List<Pair<String, Boolean>> {
        val locale = res.resources.configuration.locales[0]
        val today = LocalDate.now()
        return HomeWidgetMood.week(streak, todayDone).mapIndexed { i, done ->
            val name = today.minusDays((4 - i).toLong()).dayOfWeek
                .getDisplayName(TextStyle.SHORT_STANDALONE, locale)
                .trimEnd('.')
                .replaceFirstChar { it.titlecase(locale) }
            name to done
        }
    }

    private fun child(res: Context, day: ChildDay?): WidgetArt {
        val now = LocalDateTime.now()
        if (day == null) {
            return WidgetArt(WidgetArt.PINE.first, WidgetArt.PINE.second, "👋", "Safini",
                res.getString(R.string.w_empty_note), Pose.WAVE)
        }
        val mood = HomeWidgetMood.child(day, now.hour)
        val pose = if (mood == ChildMood.NIGHT) HomeWidgetMood.nightPose(now.dayOfYear) else mood.pose
        val left = day.tasksTotal - day.tasksDone
        val time = day.minutesLeft?.let { minutes(res, it) }
        val line = when (mood) {
            ChildMood.MORNING -> if (day.name.isBlank()) res.getString(R.string.w_morning_title_plain)
                else res.getString(R.string.w_morning_title, day.name)
            ChildMood.PROGRESS -> res.getString(R.string.w_progress_title, left)
            ChildMood.LOW_TIME -> res.getString(R.string.w_low_note, time ?: "")
            ChildMood.DONE -> res.getString(R.string.w_done_title)
            ChildMood.NO_TASKS -> res.getString(R.string.w_none_title)
            ChildMood.NIGHT -> res.getString(R.string.w_night_title)
        }
        val colors = when {
            mood.alert -> WidgetArt.ALERT
            mood.night -> WidgetArt.NIGHT
            else -> WidgetArt.PINE
        }
        val (icon, headline) = if (mood.alert && time != null) "⏳" to time else "🔥" to days(res, day.streak)
        val chip = listOfNotNull("💰 ${day.coins}", time?.takeUnless { mood.alert }?.let { "⏳ $it" })
            .joinToString("   ")
        return WidgetArt(colors.first, colors.second, icon, headline, line, pose,
            week(res, day.streak, day.tasksDone > 0), chip)
    }

    private fun parent(res: Context, day: ParentDay?): WidgetArt {
        val now = LocalDateTime.now()
        if (day == null) {
            return WidgetArt(WidgetArt.PINE.first, WidgetArt.PINE.second, "👋", "Safini",
                res.getString(R.string.widget_parent_description), Pose.GIFT)
        }
        val mood = HomeWidgetMood.parent(day, now.hour)
        val pose = if (mood == ParentMood.NIGHT) HomeWidgetMood.nightPose(now.dayOfYear) else mood.pose
        val screen = day.limitMinutes?.let { "📱 ${minutes(res, day.usedMinutes)} / ${minutes(res, it)}" }
            ?: "📱 ${minutes(res, day.usedMinutes)}"
        val week = week(res, day.streak, day.todayDone)
        return when (mood) {
            ParentMood.PENDING -> WidgetArt(WidgetArt.GOLD.first, WidgetArt.GOLD.second, "🎁",
                res.resources.getQuantityString(R.plurals.w_tasks, day.pending, day.pending),
                res.getString(R.string.p_pending_title, day.name), pose, week, screen)
            ParentMood.CALM -> WidgetArt(WidgetArt.PINE.first, WidgetArt.PINE.second, "🔥",
                days(res, day.streak), res.getString(R.string.p_calm_title, day.name), pose, week, screen)
            ParentMood.NIGHT -> WidgetArt(WidgetArt.NIGHT.first, WidgetArt.NIGHT.second, "🔥",
                days(res, day.streak), res.getString(R.string.p_night_note), pose, week, screen)
        }
    }
}
