package com.momentum.momentum

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.view.View
import android.widget.RemoteViews
import org.json.JSONArray

/** Home screen widget: opens the app, or a recent task on its first step. */
class RecentTasksWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        manager.updateAppWidget(ids, views(context))
    }

    companion object {
        const val EXTRA_TASK = "com.momentum.momentum.TASK"
        private const val PREFS = "recent_tasks_widget"
        private const val TASKS = "tasks"
        private val ROWS = intArrayOf(R.id.widget_task_1, R.id.widget_task_2, R.id.widget_task_3)

        /** Saves [tasks], newest first, and shows them on every widget. */
        fun show(context: Context, tasks: List<String>) {
            prefs(context).edit().putString(TASKS, JSONArray(tasks).toString()).apply()
            AppWidgetManager.getInstance(context)
                ?.updateAppWidget(ComponentName(context, RecentTasksWidget::class.java), views(context))
        }

        private fun views(context: Context): RemoteViews {
            val saved = JSONArray(prefs(context).getString(TASKS, null) ?: "[]")
            val views = RemoteViews(context.packageName, R.layout.recent_tasks_widget)
            views.setOnClickPendingIntent(R.id.widget_root, openApp(context, 0, null))
            ROWS.forEachIndexed { index, row ->
                val task = if (index < saved.length()) saved.getString(index) else null
                views.setViewVisibility(row, if (task == null) View.GONE else View.VISIBLE)
                if (task != null) {
                    views.setTextViewText(row, task)
                    views.setOnClickPendingIntent(row, openApp(context, index + 1, task))
                }
            }
            views.setViewVisibility(
                R.id.widget_empty,
                if (saved.length() == 0) View.VISIBLE else View.GONE,
            )
            return views
        }

        private fun openApp(context: Context, requestCode: Int, task: String?): PendingIntent {
            val intent = Intent(context, MainActivity::class.java)
                .setAction(Intent.ACTION_MAIN)
                .addCategory(Intent.CATEGORY_LAUNCHER)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
            if (task != null) intent.putExtra(EXTRA_TASK, task)
            return PendingIntent.getActivity(
                context,
                requestCode,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
        }

        private fun prefs(context: Context) =
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
    }
}
