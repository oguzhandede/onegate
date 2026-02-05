import '../models/app_item.dart';
import '../datasources/local_datasource.dart';
import '../../core/error/exceptions.dart';

/// Apps Repository
class AppsRepository {
  final LocalDataSource _localDataSource;
  
  AppsRepository(this._localDataSource);
  
  /// Get all apps
  Future<List<AppItem>> getAllApps() async {
    return await _localDataSource.getAllApps();
  }
  
  /// Get app by id
  Future<AppItem?> getAppById(String id) async {
    return await _localDataSource.getAppById(id);
  }
  
  /// Add new app
  Future<void> addApp(AppItem app) async {
    final existingApps = await _localDataSource.getAllApps();
    final duplicateUrl = existingApps.any((existingApp) => existingApp.url == app.url);
    if (duplicateUrl) {
      throw DuplicateAppException('URL');
    }
    await _localDataSource.saveApp(app);
  }
  
  /// Update app
  Future<void> updateApp(AppItem app) async {
    await _localDataSource.updateApp(app);
  }
  
  /// Delete app
  Future<void> deleteApp(String id) async {
    await _localDataSource.deleteApp(id);
  }
  
  /// Reorder apps
  Future<void> reorderApps(List<AppItem> apps) async {
    await _localDataSource.reorderApps(apps);
  }
  
  /// Get favorite apps
  Future<List<AppItem>> getFavoriteApps() async {
    return await _localDataSource.getFavoriteApps();
  }
  
  /// Toggle favorite
  Future<void> toggleFavorite(String id) async {
    final app = await getAppById(id);
    if (app != null) {
      final updatedApp = app.copyWith(isFavorite: !app.isFavorite);
      await updateApp(updatedApp);
    }
  }
}
