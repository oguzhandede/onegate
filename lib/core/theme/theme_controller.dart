import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';

/// Theme Controller Provider
final themeControllerProvider =
    StateNotifierProvider<ThemeController, ThemeMode>((ref) {
  return ThemeController();
});

/// Theme Controller using Riverpod
class ThemeController extends StateNotifier<ThemeMode> {
  ThemeController() : super(ThemeMode.system) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    try {
      final box = await Hive.openBox(AppConstants.themeBox);
      final savedTheme = box.get(AppConstants.themeKey, defaultValue: 'system');

      switch (savedTheme) {
        case 'light':
          state = ThemeMode.light;
          break;
        case 'dark':
          state = ThemeMode.dark;
          break;
        default:
          state = ThemeMode.system;
      }
    } catch (e) {
      debugPrint('Error loading theme: $e');
      state = ThemeMode.system;
    }
  }

  Future<void> setTheme(ThemeMode mode) async {
    try {
      state = mode;
      final box = await Hive.openBox(AppConstants.themeBox);

      String themeString;
      switch (mode) {
        case ThemeMode.light:
          themeString = 'light';
          break;
        case ThemeMode.dark:
          themeString = 'dark';
          break;
        default:
          themeString = 'system';
      }

      await box.put(AppConstants.themeKey, themeString);
    } catch (e) {
      debugPrint('Error setting theme: $e');
    }
  }
}
