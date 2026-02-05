import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/models/app_item.dart';
import '../../../data/repositories/apps_repository.dart';
import '../../../data/datasources/local_datasource.dart';
import '../../../core/services/logger_service.dart';
import '../../../core/error/exceptions.dart';
import '../../../services/widget/widget_service.dart';

/// Favorites Controller Provider
final favoritesControllerProvider = StateNotifierProvider<FavoritesController, AsyncValue<List<AppItem>>>((ref) {
  final repository = AppsRepository(LocalDataSource());
  return FavoritesController(repository);
});

/// Favorites Controller
class FavoritesController extends StateNotifier<AsyncValue<List<AppItem>>> {
  final AppsRepository _repository;
  final _logger = LoggerService();
  
  FavoritesController(this._repository) : super(const AsyncValue.loading()) {
    _logger.info('FavoritesController initialized', tag: 'CONTROLLER');
    loadFavorites();
  }
  
  /// Load favorite apps
  Future<void> loadFavorites() async {
    _logger.debug('Loading favorite apps', tag: 'FAVORITES');
    state = const AsyncValue.loading();
    try {
      final favorites = await _repository.getFavoriteApps();
      state = AsyncValue.data(favorites);
      _logger.info('Loaded ${favorites.length} favorite apps', tag: 'FAVORITES');
      
      // Update home screen widget
      await WidgetService.updateFavorites(favorites);
    } catch (e, stack) {
      _logger.error('Failed to load favorites', error: e, stackTrace: stack, tag: 'FAVORITES');
      state = AsyncValue.error(e, stack);
    }
  }
  
  /// Reorder favorites
  Future<void> reorderFavorites(int oldIndex, int newIndex) async {
    final currentState = state;
    if (!currentState.hasValue) return;
    
    _logger.debug('Reordering favorites from $oldIndex to $newIndex', tag: 'FAVORITES');
    try {
      final favorites = List<AppItem>.from(currentState.value!);
      if (newIndex > oldIndex) {
        newIndex -= 1;
      }
      
      final item = favorites.removeAt(oldIndex);
      favorites.insert(newIndex, item);
      
      // Update order for all favorites
      final reorderedFavorites = favorites.asMap().entries.map((entry) {
        return entry.value.copyWith(order: entry.key);
      }).toList();
      
      await _repository.reorderApps(reorderedFavorites);
      await loadFavorites();
      _logger.info('Favorites reordered successfully', tag: 'FAVORITES');
    } catch (e, stack) {
      _logger.error('Error reordering favorites', error: e, stackTrace: stack, tag: 'FAVORITES');
      throw StorageException('Favori sıralaması değiştirilirken hata oluştu', originalError: e);
    }
  }
  
  /// Remove from favorites
  Future<void> removeFavorite(String id) async {
    _logger.debug('Removing favorite: $id', tag: 'FAVORITES');
    try {
      await _repository.toggleFavorite(id);
      await loadFavorites();
      _logger.info('Favorite removed successfully: $id', tag: 'FAVORITES');
    } catch (e, stack) {
      _logger.error('Error removing favorite: $id', error: e, stackTrace: stack, tag: 'FAVORITES');
      throw StorageException('Favorilerden kaldırılırken hata oluştu', originalError: e);
    }
  }
}
