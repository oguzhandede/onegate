/// String Extension Utilities
extension StringExtension on String {
  /// Capitalize first letter
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  /// Check if string is a valid URL
  bool isValidUrl() {
    try {
      final uri = Uri.parse(this);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }
  
  /// Add https if missing
  String ensureHttps() {
    if (startsWith('http://') || startsWith('https://')) {
      return this;
    }
    return 'https://$this';
  }
}

/// List Extension Utilities
extension ListExtension<T> on List<T> {
  /// Reorder list items
  List<T> reorder(int oldIndex, int newIndex) {
    final list = List<T>.from(this);
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final item = list.removeAt(oldIndex);
    list.insert(newIndex, item);
    return list;
  }
}
