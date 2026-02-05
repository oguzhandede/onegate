import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';

/// Storage Service for Hive operations
class StorageService {
  static final StorageService _instance = StorageService._internal();
  
  factory StorageService() {
    return _instance;
  }
  
  StorageService._internal();
  
  /// Initialize Hive
  Future<void> init() async {
    await Hive.initFlutter();
  }
  
  /// Open all required boxes
  Future<void> openBoxes() async {
    await Future.wait([
      Hive.openBox(AppConstants.settingsBox),
      Hive.openBox(AppConstants.favoritesBox),
      Hive.openBox(AppConstants.appsBox),
      Hive.openBox(AppConstants.languageBox),
      Hive.openBox(AppConstants.themeBox),
    ]);
  }
  
  /// Get Settings Box
  Box get settingsBox => Hive.box(AppConstants.settingsBox);
  
  /// Get Favorites Box
  Box get favoritesBox => Hive.box(AppConstants.favoritesBox);
  
  /// Get Apps Box
  Box get appsBox => Hive.box(AppConstants.appsBox);
  
  /// Get Language Box
  Box get languageBox => Hive.box(AppConstants.languageBox);
  
  /// Get Theme Box
  Box get themeBox => Hive.box(AppConstants.themeBox);
  
  /// Check if first launch
  bool get isFirstLaunch {
    return settingsBox.get(AppConstants.firstLaunchKey, defaultValue: true);
  }
  
  /// Set first launch as complete
  Future<void> setFirstLaunchComplete() async {
    await settingsBox.put(AppConstants.firstLaunchKey, false);
  }
  
  /// Clear all data (for testing or reset)
  Future<void> clearAll() async {
    await settingsBox.clear();
    await favoritesBox.clear();
    await appsBox.clear();
    await languageBox.clear();
    await themeBox.clear();
  }
}
