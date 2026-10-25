package com.safini.app

import android.content.Context
import android.content.pm.LauncherApps
import android.os.Build
import android.os.Process
import android.os.UserManager
import org.json.JSONArray
import org.json.JSONObject

/**
 * Another Android user tied to the child's: Secure Folder, Private space, a work
 * profile, Dual Messenger or cloned apps. Apps in it run as that user, so neither
 * UsageStats nor the block screen here ever sees them. [open] is false while the
 * space is locked or paused, when nothing in it can run.
 */
data class Space(val kind: String, val open: Boolean)

object Spaces {
    fun read(context: Context): List<Space> {
        val users = context.getSystemService(UserManager::class.java)
        val launcher = context.getSystemService(LauncherApps::class.java)
        val me = Process.myUserHandle()
        // From Android 15 LauncherApps leaves hidden profiles out for anything but the
        // home app, and so tells it nothing about them; UserManager still lists them.
        val shown = runCatching { launcher.profiles }.getOrNull()
        val others = (runCatching { users.userProfiles }.getOrDefault(emptyList()) + shown.orEmpty()).distinct().filter { it != me }
        return others.map { user ->
            val type = if (Build.VERSION.SDK_INT >= 35) runCatching { launcher.getLauncherUserInfo(user)?.userType }.getOrNull() else null
            val hidden = Build.VERSION.SDK_INT >= 35 && shown != null && user !in shown
            // A space whose state cannot be read still counts as open, so its time is not dropped.
            val open = runCatching { users.isUserUnlocked(user) && !users.isQuietModeEnabled(user) }.getOrDefault(true)
            Space(kind(type, hidden, userId(user.toString()), Build.MANUFACTURER), open)
        }
    }

    /** `UserHandle{150}` -> 150; the id getter is not public API. */
    fun userId(handle: String): Int? = Regex("""\{(\d+)\}""").find(handle)?.groupValues?.get(1)?.toIntOrNull()

    /**
     * The fixed ids phone makers give their own spaces, else the Android 15 user type.
     * A hidden profile has no type to read; Private space is the only one there is.
     */
    fun kind(type: String?, hidden: Boolean, id: Int?, manufacturer: String): String {
        val maker = manufacturer.lowercase()
        return when {
            maker == "samsung" && id != null && id in 150..160 -> "secure_folder"
            maker == "samsung" && id == 95 -> "clone" // Dual Messenger
            maker in setOf("xiaomi", "redmi", "poco") && id == 999 -> "clone" // Dual apps
            hidden || type == "android.os.usertype.profile.PRIVATE" -> "private"
            type == "android.os.usertype.profile.CLONE" -> "clone"
            type == "android.os.usertype.profile.MANAGED" -> "work"
            else -> "other"
        }
    }

    /** `spaces` on /sync. Servers that predate it ignore the field. */
    fun report(spaces: List<Space>, usage: JSONArray): JSONObject = JSONObject()
        .put("count", spaces.size)
        .put("open", spaces.count { it.open })
        .put("kinds", JSONArray(spaces.map { it.kind }))
        .put("usage", usage)
}
