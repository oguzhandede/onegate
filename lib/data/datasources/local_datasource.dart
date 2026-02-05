import 'package:hive_flutter/hive_flutter.dart';
import '../models/app_item.dart';
import '../../core/constants/app_constants.dart';

/// Local Data Source using Hive
class LocalDataSource {
  Box get _appsBox => Hive.box(AppConstants.appsBox);
  Box get _favoritesBox => Hive.box(AppConstants.favoritesBox);
  
  /// Get all apps ordered by order field
  Future<List<AppItem>> getAllApps() async {
    final appsData = _appsBox.values.toList();
    final apps = appsData
        .map((data) => AppItem.fromJson(Map<String, dynamic>.from(data as Map)))
        .toList();
    
    apps.sort((a, b) => a.order.compareTo(b.order));
    return apps;
  }
  
  /// Get app by id
  Future<AppItem?> getAppById(String id) async {
    final data = _appsBox.get(id);
    if (data == null) return null;
    
    return AppItem.fromJson(Map<String, dynamic>.from(data as Map));
  }
  
  /// Save app
  Future<void> saveApp(AppItem app) async {
    await _appsBox.put(app.id, app.toJson());
    
    if (app.isFavorite) {
      await _favoritesBox.put(app.id, app.toJson());
    }
  }
  
  /// Update app
  Future<void> updateApp(AppItem app) async {
    await _appsBox.put(app.id, app.toJson());
    
    if (app.isFavorite) {
      await _favoritesBox.put(app.id, app.toJson());
    } else {
      await _favoritesBox.delete(app.id);
    }
  }
  
  /// Delete app
  Future<void> deleteApp(String id) async {
    await _appsBox.delete(id);
    await _favoritesBox.delete(id);
  }
  
  /// Reorder apps
  Future<void> reorderApps(List<AppItem> apps) async {
    for (int i = 0; i < apps.length; i++) {
      final app = apps[i].copyWith(order: i);
      await _appsBox.put(app.id, app.toJson());
    }
  }
  
  /// Get favorite apps
  Future<List<AppItem>> getFavoriteApps() async {
    final favoritesData = _favoritesBox.values.toList();
    final favorites = favoritesData
        .map((data) => AppItem.fromJson(Map<String, dynamic>.from(data as Map)))
        .toList();
    
    favorites.sort((a, b) => a.order.compareTo(b.order));
    return favorites;
  }
  
  /// Clear all apps
  Future<void> clearAll() async {
    await _appsBox.clear();
    await _favoritesBox.clear();
  }
}
