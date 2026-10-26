package com.safini.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.SystemClock

/**
 * Brings enforcement back after the OS kills it. Xiaomi, HONOR and other OEM
 * cleaners kill the whole process (recents swipe, battery saver) and do not honour
 * START_STICKY, so without this the service only returned when the child opened
 * Safini (SAF-331). An inexact while-idle alarm checks every [PERIOD_MS] and
 * starts the service when enforcement is on but nothing is running.
 *
 * Android 12+ only lets a background app start a foreground service with an
 * exemption. Up to Android 14 the overlay permission is one; from Android 15
 * it needs a visible overlay, so kid setup asks for the battery exemption
 * there (see [batteryMatters]).
 */
object Watchdog {
    const val PERIOD_MS = 15 * 60_000L
    private const val REQUEST = 4712

    fun schedule(context: Context, delayMs: Long = PERIOD_MS) {
        val alarms = context.getSystemService(AlarmManager::class.java) ?: return
        runCatching {
            alarms.setAndAllowWhileIdle(AlarmManager.ELAPSED_REALTIME_WAKEUP, SystemClock.elapsedRealtime()+delayMs, pending(context))
        }
    }

    fun cancel(context: Context) {
        context.getSystemService(AlarmManager::class.java)?.cancel(pending(context))
    }

    private fun pending(context: Context): PendingIntent =
        PendingIntent.getBroadcast(context, REQUEST, Intent(context, WatchdogReceiver::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)

    /** True when the service is (re)started or already up. */
    fun ensureRunning(context: Context): Boolean {
        if (!EnforcementStore(context).enabled) return false
        if (AppBlockForegroundService.instance != null) return true
        return runCatching {
            context.startForegroundService(Intent(context, AppBlockForegroundService::class.java))
        }.isSuccess
    }
}

class WatchdogReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        // Signed out or never paired: let the chain end here.
        if (!EnforcementStore(context).enabled) return
        // A refused start (no exemption) waits for the next check too: retrying
        // sooner only spawns the process to be refused again. Opening Safini
        // starts the service directly anyway.
        Watchdog.ensureRunning(context)
        Watchdog.schedule(context)
    }
}
