package com.momentum.momentum

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var pendingPermission: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Called from lib/core/services/timer_alerts.dart
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "momentum/timer")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "askToNotify" -> askToNotify(result)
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
    }

    override fun onStart() {
        super.onStart()
        TimerAlarm.appVisible = true
        TimerAlarm.dismissNotification(applicationContext)
    }

    override fun onStop() {
        TimerAlarm.appVisible = false
        super.onStop()
    }

    private fun startAlarm(call: MethodCall) {
        val endsAt = call.argument<Number>("endsAt")?.toLong() ?: return
        TimerAlarm.schedule(applicationContext, endsAt, call.argument<String>("taskName") ?: "")
    }

    private fun keepScreenOn(on: Boolean) {
        val flag = WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
        if (on) window.addFlags(flag) else window.clearFlags(flag)
    }

    /** Android 13+ needs permission for notifications. Asks once, and never nags. */
    private fun askToNotify(result: MethodChannel.Result) {
        val prefs = getSharedPreferences("timer_alarm", Context.MODE_PRIVATE)
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU ||
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED ||
            prefs.getBoolean("asked", false) ||
            pendingPermission != null
        ) {
            result.success(null)
            return
        }
        prefs.edit().putBoolean("asked", true).apply()
        pendingPermission = result
        requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), NOTIFICATION_REQUEST)
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == NOTIFICATION_REQUEST) {
            pendingPermission?.success(null)
            pendingPermission = null
        }
    }

    private companion object {
        const val NOTIFICATION_REQUEST = 4201
    }
}
