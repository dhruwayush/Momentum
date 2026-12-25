package com.momentum.momentum

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.os.Build

object Alarms {
    fun set(context: Context, at: Long, intent: PendingIntent) {
        val alarms = manager(context)
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S || alarms.canScheduleExactAlarms()) {
            alarms.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, intent)
        } else {
            // May be a few minutes late, which is better than nothing.
            alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, intent)
        }
    }

    fun cancel(context: Context, intent: PendingIntent) = manager(context).cancel(intent)

    private fun manager(context: Context) =
        context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
}
