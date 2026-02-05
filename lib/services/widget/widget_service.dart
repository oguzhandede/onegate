import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';
import '../../data/models/app_item.dart';

/// Widget Service - Manages home screen widget data synchronization
class WidgetService {
  static const String _appGroupId = 'group.com.example.onegate';
  static const String _androidWidgetName = 'FavoritesWidgetProvider';
  static const String _iOSWidgetName = 'FavoritesWidget';
  
  // Keys for widget data
  static const String _favoritesKey = 'widget_favorites';
  static const String _favoriteCountKey = 'widget_favorite_count';

  /// Initialize widget service
  static Future<void> initialize() async {
    try {
      await HomeWidget.setAppGroupId(_appGroupId);
      debugPrint('🔧 WidgetService initialized');
    } catch (e) {
      debugPrint('❌ WidgetService init error: $e');
    }
  }

  /// Update widget with favorite apps
  static Future<void> updateFavorites(List<AppItem> favorites) async {
    try {
      // Limit to 8 favorites for widget display
      final widgetFavorites = favorites.take(8).toList();
      
      // Save favorite count
      await HomeWidget.saveWidgetData<int>(
        _favoriteCountKey,
        widgetFavorites.length,
      );
      
      // Save favorites as JSON
      final favoritesJson = jsonEncode(
        widgetFavorites.map((app) => {
          'id': app.id,
          'name': app.name,
          'icon': app.icon,
          'url': app.url,
        }).toList(),
      );
      
      await HomeWidget.saveWidgetData<String>(_favoritesKey, favoritesJson);
      
      // Trigger widget update
      await _updateWidgets();
      
      debugPrint('📱 Widget updated with ${widgetFavorites.length} favorites');
    } catch (e) {
      debugPrint('❌ Widget update error: $e');
    }
  }

  /// Clear widget data
  static Future<void> clearWidgetData() async {
    try {
      await HomeWidget.saveWidgetData<int>(_favoriteCountKey, 0);
      await HomeWidget.saveWidgetData<String>(_favoritesKey, '[]');
      await _updateWidgets();
      debugPrint('🗑️ Widget data cleared');
    } catch (e) {
      debugPrint('❌ Widget clear error: $e');
    }
  }

  /// Update both Android and iOS widgets
  static Future<void> _updateWidgets() async {
    try {
      await HomeWidget.updateWidget(
        name: _androidWidgetName,
        androidName: _androidWidgetName,
        iOSName: _iOSWidgetName,
      );
    } catch (e) {
      debugPrint('❌ Widget refresh error: $e');
    }
  }

  /// Register widget click callback
  static Future<void> registerClickCallback(
    void Function(Uri?) callback,
  ) async {
    try {
      HomeWidget.widgetClicked.listen(callback);
    } catch (e) {
      debugPrint('❌ Widget callback error: $e');
    }
  }

  /// Handle widget click - returns app URL if valid
  static String? parseWidgetClick(Uri? uri) {
    if (uri == null) return null;
    
    // Expected format: onegate://open?url=https://example.com
    if (uri.scheme == 'onegate' && uri.host == 'open') {
      return uri.queryParameters['url'];
    }
    return null;
  }
}
