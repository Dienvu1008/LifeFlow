package app.lifeflow.lifeflow_app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews

/**
 * UX3 (ADR-0110): the home-screen clock widget. The layout's AnalogClock and
 * TextClock follow the device time on their own; this only sets the layout
 * and makes a tap open the app.
 */
class ClockWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        val open = PendingIntent.getActivity(
            context,
            0,
            Intent(context, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val views = RemoteViews(context.packageName, R.layout.clock_widget)
        views.setOnClickPendingIntent(R.id.clock_widget_root, open)
        manager.updateAppWidget(ids, views)
    }
}
