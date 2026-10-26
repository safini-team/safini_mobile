package com.safini.app

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings

/**
 * OEM "autostart" / "app launch" switches. Off by default on Xiaomi, HONOR and
 * friends, and while off the OS kills Safini and blocks every restart, battery
 * exemption or not. Android has no API to read the switch, so kid setup opens
 * the screen and the child confirms it (SAF-331).
 */
object Autostart {
    private val screens = listOf(
        ComponentName("com.miui.securitycenter", "com.miui.permcenter.autostart.AutoStartManagementActivity"),
        ComponentName("com.hihonor.systemmanager", "com.hihonor.systemmanager.startupmgr.ui.StartupNormalAppListActivity"),
        ComponentName("com.huawei.systemmanager", "com.huawei.systemmanager.startupmgr.ui.StartupNormalAppListActivity"),
        ComponentName("com.huawei.systemmanager", "com.huawei.systemmanager.optimize.process.ProtectActivity"),
        ComponentName("com.coloros.safecenter", "com.coloros.safecenter.permission.startup.StartupAppListActivity"),
        ComponentName("com.oplus.safecenter", "com.oplus.safecenter.permission.startup.StartupAppListActivity"),
        ComponentName("com.vivo.permissionmanager", "com.vivo.permissionmanager.activity.BgStartUpManagerActivity"),
        ComponentName("com.iqoo.secure", "com.iqoo.secure.ui.phoneoptimize.BgStartUpManager"),
    )

    /** Brands whose cleaners ignore START_STICKY and alarms until autostart is on. */
    private val brands = setOf("xiaomi", "redmi", "poco", "honor", "huawei", "oppo", "realme", "oneplus", "vivo", "iqoo")

    fun applies(): Boolean =
        Build.MANUFACTURER.lowercase() in brands || Build.BRAND.lowercase() in brands

    private fun prefs(context: Context) = context.getSharedPreferences("safini_setup", Context.MODE_PRIVATE)

    fun confirmed(context: Context): Boolean = !applies() || prefs(context).getBoolean("autostart_confirmed", false)

    fun confirm(context: Context) { prefs(context).edit().putBoolean("autostart_confirmed", true).apply() }

    /** The brand's autostart list, else Safini's App info page (MIUI keeps an Autostart toggle there). */
    fun open(context: Context) {
        for (component in screens) {
            val intent = Intent().setComponent(component).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            if (runCatching { context.startActivity(intent) }.isSuccess) return
        }
        context.startActivity(
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:${context.packageName}"))
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
        )
    }
}
