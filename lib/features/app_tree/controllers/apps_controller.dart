import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/app_item.dart';
import '../../../data/repositories/apps_repository.dart';
import '../../../data/datasources/local_datasource.dart';
import '../../../core/services/logger_service.dart';
import '../../../core/error/exceptions.dart';

/// Apps Controller Provider
final appsControllerProvider = StateNotifierProvider<AppsController, AsyncValue<List<AppItem>>>((ref) {
  final repository = AppsRepository(LocalDataSource());
  return AppsController(repository);
});

/// Apps Controller
class AppsController extends StateNotifier<AsyncValue<List<AppItem>>> {
  final AppsRepository _repository;
  final _logger = LoggerService();
  
  AppsController(this._repository) : super(const AsyncValue.loading()) {
    _logger.info('AppsController initialized', tag: 'CONTROLLER');
    loadApps();
  }
  
  /// Load all apps
  Future<void> loadApps() async {
    _logger.debug('Loading all apps', tag: 'APPS');
    state = const AsyncValue.loading();
    try {
      final apps = await _repository.getAllApps();
      state = AsyncValue.data(apps);
      _logger.info('Loaded ${apps.length} apps successfully', tag: 'APPS');
    } catch (e, stack) {
      _logger.error('Failed to load apps', error: e, stackTrace: stack, tag: 'APPS');
      state = AsyncValue.error(e, stack);
    }
  }
  
  /// Add new app
  Future<void> addApp(AppItem app) async {
    _logger.debug('Adding new app: ${app.name}', tag: 'APPS');
    try {
      await _repository.addApp(app);
      final currentApps = state.value ?? [];
      final updatedApps = List<AppItem>.from(currentApps)..add(app);
      updatedApps.sort((a, b) => a.order.compareTo(b.order));
      state = AsyncValue.data(updatedApps);
      _logger.info('App added successfully: ${app.name}', tag: 'APPS');
    } on DuplicateAppException catch (e) {
      _logger.warning('Duplicate app detected: ${app.url}', tag: 'APPS');
      rethrow;
    } catch (e, stack) {
      _logger.error('Error adding app: ${app.name}', error: e, stackTrace: stack, tag: 'APPS');
      throw StorageException('Uygulama eklenirken hata oluştu', originalError: e);
    }
  }
  
  /// Update app
  Future<void> updateApp(AppItem app) async {
    _logger.debug('Updating app: ${app.name} (ID: ${app.id})', tag: 'APPS');
    try {
      await _repository.updateApp(app);
      final currentApps = state.value ?? [];
      final updatedApps = List<AppItem>.from(currentApps);
      final index = updatedApps.indexWhere((existingApp) => existingApp.id == app.id);
      if (index == -1) {
        updatedApps.add(app);
      } else {
        updatedApps[index] = app;
      }
      updatedApps.sort((a, b) => a.order.compareTo(b.order));
      state = AsyncValue.data(updatedApps);
      _logger.info('App updated successfully: ${app.name}', tag: 'APPS');
    } catch (e, stack) {
      _logger.error('Error updating app: ${app.name}', error: e, stackTrace: stack, tag: 'APPS');
      throw StorageException('Uygulama güncellenirken hata oluştu', originalError: e);
    }
  }
  
  /// Delete app
  Future<void> deleteApp(String id) async {
    _logger.debug('Deleting app with ID: $id', tag: 'APPS');
    try {
      await _repository.deleteApp(id);
      final currentApps = state.value ?? [];
      final updatedApps = currentApps.where((app) => app.id != id).toList();
      updatedApps.sort((a, b) => a.order.compareTo(b.order));
      state = AsyncValue.data(updatedApps);
      _logger.info('App deleted successfully: $id', tag: 'APPS');
    } catch (e, stack) {
      _logger.error('Error deleting app: $id', error: e, stackTrace: stack, tag: 'APPS');
      throw StorageException('Uygulama silinirken hata oluştu', originalError: e);
    }
  }
  
  /// Reorder apps
  Future<void> reorderApps(int oldIndex, int newIndex) async {
    final currentState = state;
    if (!currentState.hasValue) return;
    
    _logger.debug('Reordering apps from $oldIndex to $newIndex', tag: 'APPS');
    try {
      final apps = List<AppItem>.from(currentState.value!);
      if (newIndex > oldIndex) {
        newIndex -= 1;
      }
      
      final item = apps.removeAt(oldIndex);
      apps.insert(newIndex, item);
      
      // Update order for all apps
      final reorderedApps = apps.asMap().entries.map((entry) {
        return entry.value.copyWith(order: entry.key);
      }).toList();
      
      await _repository.reorderApps(reorderedApps);
      state = AsyncValue.data(reorderedApps);
      _logger.info('Apps reordered successfully', tag: 'APPS');
    } catch (e, stack) {
      _logger.error('Error reordering apps', error: e, stackTrace: stack, tag: 'APPS');
      throw StorageException('Sıralama değiştirilirken hata oluştu', originalError: e);
    }
  }
  
  /// Toggle favorite
  Future<void> toggleFavorite(String id) async {
    _logger.debug('Toggling favorite for app: $id', tag: 'APPS');
    try {
      await _repository.toggleFavorite(id);
      final currentApps = state.value ?? [];
      final updatedApps = List<AppItem>.from(currentApps);
      final index = updatedApps.indexWhere((app) => app.id == id);
      if (index != -1) {
        final currentApp = updatedApps[index];
        updatedApps[index] = currentApp.copyWith(isFavorite: !currentApp.isFavorite);
        state = AsyncValue.data(updatedApps);
      }
      _logger.info('Favorite toggled successfully: $id', tag: 'APPS');
    } catch (e, stack) {
      _logger.error('Error toggling favorite: $id', error: e, stackTrace: stack, tag: 'APPS');
      throw StorageException('Favori değiştirilirken hata oluştu', originalError: e);
    }
  }
}
