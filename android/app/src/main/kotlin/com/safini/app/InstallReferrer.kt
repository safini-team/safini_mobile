package com.safini.app

import android.content.Context
import com.android.installreferrer.api.InstallReferrerClient
import com.android.installreferrer.api.InstallReferrerStateListener
import io.flutter.plugin.common.MethodChannel

/** Google Play's install referrer, read once so a creator's link names the
 * creator after install (SAF-143). Answers null when Play has none or the
 * service is missing; never errors to Dart. */
object InstallReferrer {
    fun read(context: Context, result: MethodChannel.Result) {
        val client = InstallReferrerClient.newBuilder(context).build()
        var answered = false
        fun answer(value: String?) {
            if (answered) return
            answered = true
            runCatching { client.endConnection() }
            result.success(value)
        }
        try {
            client.startConnection(object : InstallReferrerStateListener {
                override fun onInstallReferrerSetupFinished(code: Int) {
                    answer(
                        if (code == InstallReferrerClient.InstallReferrerResponse.OK)
                            runCatching { client.installReferrer.installReferrer }.getOrNull()
                        else null
                    )
                }

                override fun onInstallReferrerServiceDisconnected() = answer(null)
            })
        } catch (e: Exception) {
            answer(null)
        }
    }
}
