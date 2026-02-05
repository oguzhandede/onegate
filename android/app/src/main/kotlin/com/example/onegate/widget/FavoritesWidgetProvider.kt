package com.example.onegate.widget

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.app.PendingIntent
import android.content.Intent
import android.widget.RemoteViews
import com.example.onegate.R
import com.example.onegate.MainActivity
import org.json.JSONArray

/**
 * Favorites Widget Provider - Displays favorite apps in a grid
 */
class FavoritesWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(context, appWidgetManager, appWidgetId)
        }
    }

    override fun onEnabled(context: Context) {
        // Widget first created
    }

    override fun onDisabled(context: Context) {
        // Last widget removed
    }

    companion object {
        private const val PREFS_NAME = "HomeWidgetPreferences"
        
        fun updateAppWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int
        ) {
            val prefs: SharedPreferences = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val favoritesJson = prefs.getString("widget_favorites", "[]") ?: "[]"
            
            val views = RemoteViews(context.packageName, R.layout.widget_favorites)
            
            try {
                val favorites = JSONArray(favoritesJson)
                val count = minOf(favorites.length(), 4)
                
                // Update widget slots
                for (i in 0 until 4) {
                    val slotId = getSlotViewId(i)
                    val iconId = getIconViewId(i)
                    val nameId = getNameViewId(i)
                    
                    if (i < count) {
                        val app = favorites.getJSONObject(i)
                        val name = app.getString("name")
                        val icon = app.getString("icon")
                        val url = app.getString("url")
                        
                        views.setTextViewText(iconId, icon)
                        views.setTextViewText(nameId, name)
                        views.setViewVisibility(slotId, android.view.View.VISIBLE)
                        
                        // Set click intent
                        val intent = Intent(context, MainActivity::class.java).apply {
                            action = "WIDGET_CLICK"
                            data = Uri.parse("onegate://open?url=$url")
                            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
                        }
                        val pendingIntent = PendingIntent.getActivity(
                            context, i, intent,
                            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                        )
                        views.setOnClickPendingIntent(slotId, pendingIntent)
                    } else {
                        views.setViewVisibility(slotId, android.view.View.INVISIBLE)
                    }
                }
                
                // Set header click to open app
                val openAppIntent = Intent(context, MainActivity::class.java)
                val openAppPendingIntent = PendingIntent.getActivity(
                    context, 100, openAppIntent,
                    PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                )
                views.setOnClickPendingIntent(R.id.widget_header, openAppPendingIntent)
                
            } catch (e: Exception) {
                e.printStackTrace()
            }
            
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
        
        private fun getSlotViewId(index: Int): Int {
            return when (index) {
                0 -> R.id.app_slot_1
                1 -> R.id.app_slot_2
                2 -> R.id.app_slot_3
                3 -> R.id.app_slot_4
                else -> R.id.app_slot_1
            }
        }
        
        private fun getIconViewId(index: Int): Int {
            return when (index) {
                0 -> R.id.app_icon_1
                1 -> R.id.app_icon_2
                2 -> R.id.app_icon_3
                3 -> R.id.app_icon_4
                else -> R.id.app_icon_1
            }
        }
        
        private fun getNameViewId(index: Int): Int {
            return when (index) {
                0 -> R.id.app_name_1
                1 -> R.id.app_name_2
                2 -> R.id.app_name_3
                3 -> R.id.app_name_4
                else -> R.id.app_name_1
            }
        }
    }
}
