package com.momentum.momentum

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import java.util.Calendar

/** One optional reminder a day. It is skipped on days with a start. */
object DailyReminder {
    private const val PREFS = "daily_reminder"
    private const val MINUTES = "minutes"
    private const val LAST_START = "lastStart"
    private const val CHANNEL = "reminder"
    private const val NOTIFICATION_ID = 2

    /** Turns the reminder on for [minutes] after midnight, or off if null. */
    fun set(context: Context, minutes: Int?) {
        val edit = prefs(context).edit()
        if (minutes == null) edit.remove(MINUTES) else edit.putInt(MINUTES, minutes)
        edit.apply()
        Alarms.cancel(context, alarmIntent(context))
        schedule(context)
    }

    /** Sets the next alarm. Safe to call at any time. */
    fun schedule(context: Context) {
        val minutes = prefs(context).getInt(MINUTES, -1)
        if (minutes < 0) return
        val next = Calendar.getInstance().apply {
            set(Calendar.HOUR_OF_DAY, minutes / 60)
            set(Calendar.MINUTE, minutes % 60)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
            if (timeInMillis <= System.currentTimeMillis()) add(Calendar.DAY_OF_YEAR, 1)
        }
        Alarms.set(context, next.timeInMillis, alarmIntent(context))
    }

    fun startedToday(context: Context) =
        prefs(context).edit().putString(LAST_START, today()).apply()

    fun dismissNotification(context: Context) = notifications(context).cancel(NOTIFICATION_ID)

    fun remind(context: Context) {
        val prefs = prefs(context)
        if (prefs.getInt(MINUTES, -1) < 0 || prefs.getString(LAST_START, null) == today()) return
        notify(context)
    }

    private fun prefs(context: Context) = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    private fun today(): String = Calendar.getInstance().let {
        "${it.get(Calendar.YEAR)}-${it.get(Calendar.DAY_OF_YEAR)}"
    }

    private fun alarmIntent(context: Context) = PendingIntent.getBroadcast(
        context,
        0,
        Intent(context, DailyReminderReceiver::class.java)
            .setAction(DailyReminderReceiver.ACTION_REMIND),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    private fun notifications(context: Context) =
        context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

    @Suppress("DEPRECATION")
    private fun notify(context: Context) {
        val manager = notifications(context)
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            manager.createNotificationChannel(
                NotificationChannel(
                    CHANNEL,
                    context.getString(R.string.reminder_channel),
                    NotificationManager.IMPORTANCE_DEFAULT,
                ),
            )
            Notification.Builder(context, CHANNEL)
        } else {
            Notification.Builder(context).setDefaults(Notification.DEFAULT_SOUND)
        }
        context.packageManager.getLaunchIntentForPackage(context.packageName)?.let {
            builder.setContentIntent(
                PendingIntent.getActivity(context, 0, it, PendingIntent.FLAG_IMMUTABLE),
            )
        }
        manager.notify(
            NOTIFICATION_ID,
            builder
                .setSmallIcon(R.drawable.ic_notification)
                .setColor(0xFFF97316.toInt())
                .setContentTitle(context.getString(R.string.reminder_title))
                .setContentText(context.getString(R.string.reminder_text))
                .setAutoCancel(true)
                .build(),
        )
    }
}

/** Shows the reminder. Also sets the alarm again after a restart, an app update
 *  or a clock change, because Android forgets or misplaces it. */
class DailyReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val app = context.applicationContext
        if (intent.action == ACTION_REMIND) DailyReminder.remind(app)
        DailyReminder.schedule(app)
    }

    companion object {
        const val ACTION_REMIND = "com.momentum.momentum.REMIND"
    }
}
