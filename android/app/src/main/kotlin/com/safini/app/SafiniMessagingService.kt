package com.safini.app

import android.content.Context
import android.content.Intent
import com.google.firebase.messaging.RemoteMessage
import io.flutter.plugins.firebase.messaging.FlutterFirebaseMessagingService

/**
 * Firebase messages for the app. A silent `enforcement_sync` from the API
 * (a parent changed this child's rules) syncs the rules now instead of at
 * the next minute poll, and never reaches Flutter. Everything else is the
 * plugin's, unchanged.
 */
class SafiniMessagingService : FlutterFirebaseMessagingService() {
    override fun onMessageReceived(remoteMessage: RemoteMessage) {
        if (remoteMessage.data["kind"] == ENFORCEMENT_SYNC) {
            syncEnforcement(this)
            return
        }
        super.onMessageReceived(remoteMessage)
    }

    companion object {
        const val ENFORCEMENT_SYNC = "enforcement_sync"

        /** True when a sync was asked for: only on a phone that enforces. */
        fun syncEnforcement(context: Context): Boolean {
            if (!EnforcementStore(context).enabled) return false
            val intent = Intent(context, AppBlockForegroundService::class.java)
                .setAction(AppBlockForegroundService.ACTION_SYNC)
            return runCatching {
                // A running foreground service takes a plain start; a stopped
                // one must start in the foreground, which a high-priority
                // message allows.
                if (AppBlockForegroundService.instance != null) context.startService(intent)
                else context.startForegroundService(intent)
            }.isSuccess
        }
    }
}
