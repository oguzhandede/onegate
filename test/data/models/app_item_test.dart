import 'package:flutter_test/flutter_test.dart';
import 'package:onegate/data/models/app_item.dart';

void main() {
  group('AppItem Model Tests', () {
    test('should create AppItem with all fields', () {
      // Arrange & Act
      final app = AppItem(
        id: 'test-id',
        name: 'Test App',
        url: 'https://example.com',
        icon: '📱',
        order: 0,
        isFavorite: true,
        categories: ['Social', 'Work'],
        colorValue: 0xFF6366F1,
      );

      // Assert
      expect(app.id, 'test-id');
      expect(app.name, 'Test App');
      expect(app.url, 'https://example.com');
      expect(app.icon, '📱');
      expect(app.order, 0);
      expect(app.isFavorite, true);
      expect(app.categories, ['Social', 'Work']);
      expect(app.colorValue, 0xFF6366F1);
    });

    test('should generate UUID if id is not provided', () {
      // Arrange & Act
      final app = AppItem(
        name: 'Test App',
        url: 'https://example.com',
        icon: '📱',
        order: 0,
      );

      // Assert
      expect(app.id, isNotEmpty);
      expect(app.id.length, 36); // UUID format
    });

    test('should have default values for optional fields', () {
      // Arrange & Act
      final app = AppItem(
        name: 'Test App',
        url: 'https://example.com',
        icon: '📱',
        order: 0,
      );

      // Assert
      expect(app.isFavorite, false);
      expect(app.categories, isEmpty);
      expect(app.colorValue, isNull);
    });

    test('should convert to JSON correctly', () {
      // Arrange
      final app = AppItem(
        id: 'test-id',
        name: 'Test App',
        url: 'https://example.com',
        icon: '📱',
        order: 0,
        isFavorite: true,
        categories: ['Social'],
        colorValue: 0xFF6366F1,
      );

      // Act
      final json = app.toJson();

      // Assert
      expect(json['id'], 'test-id');
      expect(json['name'], 'Test App');
      expect(json['url'], 'https://example.com');
      expect(json['icon'], '📱');
      expect(json['order'], 0);
      expect(json['isFavorite'], true);
      expect(json['categories'], ['Social']);
      expect(json['colorValue'], 0xFF6366F1);
      expect(json['createdAt'], isNotNull);
    });

    test('should create from JSON correctly', () {
      // Arrange
      final json = {
        'id': 'test-id',
        'name': 'Test App',
        'url': 'https://example.com',
        'icon': '📱',
        'order': 0,
        'isFavorite': true,
        'categories': ['Social', 'Work'],
        'colorValue': 0xFF6366F1,
        'createdAt': DateTime.now().toIso8601String(),
      };

      // Act
      final app = AppItem.fromJson(json);

      // Assert
      expect(app.id, 'test-id');
      expect(app.name, 'Test App');
      expect(app.url, 'https://example.com');
      expect(app.icon, '📱');
      expect(app.order, 0);
      expect(app.isFavorite, true);
      expect(app.categories, ['Social', 'Work']);
      expect(app.colorValue, 0xFF6366F1);
    });

    test('should copy with new values', () {
      // Arrange
      final original = AppItem(
        id: 'test-id',
        name: 'Test App',
        url: 'https://example.com',
        icon: '📱',
        order: 0,
        isFavorite: false,
      );

      // Act
      final copied = original.copyWith(
        name: 'Updated App',
        isFavorite: true,
      );

      // Assert
      expect(copied.id, original.id); // Same ID
      expect(copied.name, 'Updated App'); // Updated
      expect(copied.isFavorite, true); // Updated
      expect(copied.url, original.url); // Same
      expect(copied.icon, original.icon); // Same
      expect(copied.order, original.order); // Same
    });

    test('should be equal if IDs are same', () {
      // Arrange
      final app1 = AppItem(
        id: 'same-id',
        name: 'App 1',
        url: 'https://example1.com',
        icon: '📱',
        order: 0,
      );
      
      final app2 = AppItem(
        id: 'same-id',
        name: 'App 2',
        url: 'https://example2.com',
        icon: '🌐',
        order: 1,
      );

      // Assert
      expect(app1, equals(app2));
      expect(app1.hashCode, equals(app2.hashCode));
    });

    test('should not be equal if IDs are different', () {
      // Arrange
      final app1 = AppItem(
        id: 'id-1',
        name: 'App',
        url: 'https://example.com',
        icon: '📱',
        order: 0,
      );
      
      final app2 = AppItem(
        id: 'id-2',
        name: 'App',
        url: 'https://example.com',
        icon: '📱',
        order: 0,
      );

      // Assert
      expect(app1, isNot(equals(app2)));
    });

    test('should convert to string with key info', () {
      // Arrange
      final app = AppItem(
        id: 'test-id',
        name: 'Test App',
        url: 'https://example.com',
        icon: '📱',
        order: 0,
        isFavorite: true,
      );

      // Act
      final str = app.toString();

      // Assert
      expect(str, contains('test-id'));
      expect(str, contains('Test App'));
      expect(str, contains('https://example.com'));
    });
  });
}
