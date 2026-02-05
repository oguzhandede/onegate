/// App Categories Constants
class AppCategories {
  AppCategories._();

  /// Default app categories
  static const List<String> defaults = [
    'social',
    'productivity',
    'entertainment',
    'business',
    'education',
    'health',
  ];

  /// Get localized category name keys
  static String getCategoryKey(String category) {
    return 'category_$category';
  }
}
