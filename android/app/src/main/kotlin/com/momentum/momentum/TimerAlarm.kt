package com.momentum.momentum

import android.app.AlarmManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.media.RingtoneManager
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator

/**
 * Tells the user when the timer ends, once: with a sound if the app is open, or
 * a notification if the phone is locked, another app is open, or Android has
 * closed this one.
 */
object TimerAlarm {
    private const val CHANNEL = "timer"
    private const val NOTIFICATION_ID = 1
    private const val EXTRA_TASK = "taskName"
    private val PATTERN = longArrayOf(0, 250, 150, 250)

    @Volatile
    var appVisible = false

    /** The alarm and the app can both report the end. Only the first one counts. */
    private var alerted = false

    fun schedule(context: Context, endsAt: Long, taskName: String) {
        alerted = false
        dismissNotification(context)
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val intent = alarmIntent(context, taskName)
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S || alarms.canScheduleExactAlarms()) {
            alarms.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, endsAt, intent)
        } else {
            // May be a few minutes late, which is better than nothing.
            alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, endsAt, intent)
        }
    }

    fun cancel(context: Context) {
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarms.cancel(alarmIntent(context, ""))
    }

    fun dismissNotification(context: Context) = notifications(context).cancel(NOTIFICATION_ID)

    fun timeUp(context: Context, taskName: String) {
        if (alerted) return
        alerted = true
        if (!appVisible && notifications(context).areNotificationsEnabled()) {
            notify(context, taskName)
        } else {
            playNotificationSound(context)
            vibrate(context)
        }
    }

    private fun alarmIntent(context: Context, taskName: String) = PendingIntent.getBroadcast(
        context,
        0,
        Intent(context, TimerAlarmReceiver::class.java).putExtra(EXTRA_TASK, taskName),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    fun taskName(intent: Intent) = intent.getStringExtra(EXTRA_TASK) ?: ""

    private fun notifications(context: Context) =
        context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

    @Suppress("DEPRECATION")
    private fun notify(context: Context, taskName: String) {
        val manager = notifications(context)
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL,
                context.getString(R.string.timer_channel),
                NotificationManager.IMPORTANCE_HIGH,
            )
            channel.enableVibration(true)
            channel.vibrationPattern = PATTERN
            manager.createNotificationChannel(channel)
            Notification.Builder(context, CHANNEL)
        } else {
            Notification.Builder(context)
                .setPriority(Notification.PRIORITY_HIGH)
                .setDefaults(Notification.DEFAULT_SOUND)
                .setVibrate(PATTERN)
        }

        val open = context.packageManager.getLaunchIntentForPackage(context.packageName)
        builder
            .setSmallIcon(R.drawable.ic_notification)
            .setColor(0xFFF97316.toInt())
            .setContentTitle(context.getString(R.string.timer_done_title))
            .setContentText(
                if (taskName.isEmpty()) {
                    context.getString(R.string.timer_done_text)
                } else {
                    context.getString(R.string.timer_done_task, taskName)
                },
            )
            .setCategory(Notification.CATEGORY_ALARM)
            .setAutoCancel(true)
        if (open != null) {
            builder.setContentIntent(
                PendingIntent.getActivity(context, 0, open, PendingIntent.FLAG_IMMUTABLE),
            )
        }
        manager.notify(NOTIFICATION_ID, builder.build())
    }

    /** Uses the notification volume, so it stays quiet in silent mode. */
    private fun playNotificationSound(context: Context) {
        val sound = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION) ?: return
        RingtoneManager.getRingtone(context, sound)?.play()
    }

    @Suppress("DEPRECATION")
    private fun vibrate(context: Context) {
        val vibrator = context.getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator ?: return
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            vibrator.vibrate(VibrationEffect.createWaveform(PATTERN, -1))
        } else {
            vibrator.vibrate(PATTERN, -1)
        }
    }
}

/** Runs when the timer ends, even if Android has closed the app. */
class TimerAlarmReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        TimerAlarm.timeUp(context.applicationContext, TimerAlarm.taskName(intent))
    }
}
