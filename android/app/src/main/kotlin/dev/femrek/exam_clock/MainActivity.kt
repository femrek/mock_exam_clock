package dev.femrek.exam_clock

import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val DND_CHANNEL = "dev.femrek.exam_clock/dnd"
        private const val DND_PREFS_NAME = "exam_clock_dnd_prefs"
        private const val KEY_ACTIVATED_BY_APP = "dnd_activated_by_app"
        private const val KEY_PREVIOUS_FILTER = "dnd_previous_filter"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            DND_CHANNEL,
        ).setMethodCallHandler { call, result ->
            val notificationManager =
                getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            val prefs = getSharedPreferences(DND_PREFS_NAME, Context.MODE_PRIVATE)

            when (call.method) {
                "isSupported" -> result.success(true)

                "hasPermission" -> {
                    result.success(notificationManager.isNotificationPolicyAccessGranted)
                }

                "requestPermission" -> {
                    val intent = Intent(Settings.ACTION_NOTIFICATION_POLICY_ACCESS_SETTINGS)
                    startActivity(intent)
                    result.success(null)
                }

                "setEnabled" -> {
                    val enabled = call.argument<Boolean>("enabled") ?: false
                    if (!notificationManager.isNotificationPolicyAccessGranted) {
                        result.error(
                            "PERMISSION_DENIED",
                            "Notification policy access is not granted.",
                            null,
                        )
                        return@setMethodCallHandler
                    }

                    val activatedByApp = prefs.getBoolean(KEY_ACTIVATED_BY_APP, false)

                    if (enabled) {
                        if (activatedByApp) {
                            notificationManager.setInterruptionFilter(
                                NotificationManager.INTERRUPTION_FILTER_PRIORITY,
                            )
                        } else {
                            val currentFilter = notificationManager.currentInterruptionFilter
                            if (currentFilter == NotificationManager.INTERRUPTION_FILTER_ALL) {
                                prefs.edit()
                                    .putBoolean(KEY_ACTIVATED_BY_APP, true)
                                    .putInt(KEY_PREVIOUS_FILTER, currentFilter)
                                    .apply()
                                notificationManager.setInterruptionFilter(
                                    NotificationManager.INTERRUPTION_FILTER_PRIORITY,
                                )
                            }
                        }
                    } else if (activatedByApp) {
                        val previousFilter = prefs.getInt(
                            KEY_PREVIOUS_FILTER,
                            NotificationManager.INTERRUPTION_FILTER_ALL,
                        )
                        notificationManager.setInterruptionFilter(previousFilter)
                        prefs.edit()
                            .putBoolean(KEY_ACTIVATED_BY_APP, false)
                            .remove(KEY_PREVIOUS_FILTER)
                            .apply()
                    }
                    result.success(null)
                }

                else -> result.notImplemented()
            }
        }
    }
}
