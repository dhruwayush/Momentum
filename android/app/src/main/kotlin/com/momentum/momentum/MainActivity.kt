package com.momentum.momentum

import android.Manifest
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var onPermissionAnswer: (() -> Unit)? = null
    private var widgetChannel: MethodChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger

        // Called from lib/core/services/timer_alerts.dart
        MethodChannel(messenger, "momentum/timer").setMethodCallHandler { call, result ->
            when (call.method) {
                "askToNotify" -> askToNotifyOnce { result.success(null) }
                "started" -> {
                    keepScreenOn(true)
                    startAlarm(call)
                    result.success(null)
                }
                "stopped" -> {
                    keepScreenOn(false)
                    TimerAlarm.cancel(applicationContext)
                    result.success(null)
                }
                "finished" -> {
                    TimerAlarm.timeUp(applicationContext, call.argument<String>("taskName") ?: "")
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        // Called from lib/core/services/daily_reminder.dart
        MethodChannel(messenger, "momentum/reminder").setMethodCallHandler { call, result ->
            when (call.method) {
                "turnOn" -> askToNotify {
                    val allowed = notificationsAllowed()
                    if (allowed) DailyReminder.set(applicationContext, call.argument<Int>("minutes"))
                    result.success(allowed)
                }
                "turnOff" -> {
                    DailyReminder.set(applicationContext, null)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        // Called from lib/core/services/home_widget.dart
        widgetChannel = MethodChannel(messenger, "momentum/widget").apply {
            setMethodCallHandler { call, result ->
                when (call.method) {
                    "show" -> {
                        RecentTasksWidget.show(
                            applicationContext,
                            call.argument<List<String>>("tasks") ?: emptyList(),
                        )
                        result.success(null)
                    }
                    "launchTask" -> result.success(takeTask(intent))
                    else -> result.notImplemented()
                }
            }
        }

        // In case Android dropped the alarm, for example after a force stop.
        DailyReminder.schedule(applicationContext)
    }

    /** The app was already open when a task on the widget was tapped. */
    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        takeTask(intent)?.let { widgetChannel?.invokeMethod("openTask", it) }
    }

    override fun onStart() {
        super.onStart()
        TimerAlarm.appVisible = true
        TimerAlarm.dismissNotification(applicationContext)
        DailyReminder.dismissNotification(applicationContext)
    }

    override fun onStop() {
        TimerAlarm.appVisible = false
        super.onStop()
    }

    /** The widget task in [intent], once. Reopening the app from the list of
     *  recent apps sends the old intent again, which should not count. */
    private fun takeTask(intent: Intent): String? {
        if (intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) return null
        val task = intent.getStringExtra(RecentTasksWidget.EXTRA_TASK)
        intent.removeExtra(RecentTasksWidget.EXTRA_TASK)
        return task
    }

    private fun startAlarm(call: MethodCall) {
        val endsAt = call.argument<Number>("endsAt")?.toLong() ?: return
        TimerAlarm.schedule(applicationContext, endsAt, call.argument<String>("taskName") ?: "")
    }

    private fun keepScreenOn(on: Boolean) {
        val flag = WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
        if (on) window.addFlags(flag) else window.clearFlags(flag)
    }

    /** For the timer, which works without notifications: asks once, never nags. */
    private fun askToNotifyOnce(done: () -> Unit) {
        val prefs = getSharedPreferences("timer_alarm", Context.MODE_PRIVATE)
        if (prefs.getBoolean("asked", false)) return done()
        prefs.edit().putBoolean("asked", true).apply()
        askToNotify(done)
    }

    /** Android 13+ needs permission for notifications. Calls [done] once answered. */
    private fun askToNotify(done: () -> Unit) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU ||
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED ||
            onPermissionAnswer != null
        ) {
            return done()
        }
        onPermissionAnswer = done
        requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), NOTIFICATION_REQUEST)
    }

    private fun notificationsAllowed() =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.N ||
            (getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager).areNotificationsEnabled()

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == NOTIFICATION_REQUEST) {
            onPermissionAnswer?.invoke()
            onPermissionAnswer = null
        }
    }

    private companion object {
        const val NOTIFICATION_REQUEST = 4201
    }
}
