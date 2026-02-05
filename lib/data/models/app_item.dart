import 'package:uuid/uuid.dart';

/// App Item Model
class AppItem {
  final String id;
  final String name;
  final String url;
  final String icon;
  final int order;
  final bool isFavorite;
  final List<String> categories;
  final int? colorValue;
  final bool requiresBiometric;
  final DateTime createdAt;
  final DateTime? updatedAt;

  AppItem({
    String? id,
    required this.name,
    required this.url,
    required this.icon,
    required this.order,
    this.isFavorite = false,
    List<String>? categories,
    this.colorValue,
    this.requiresBiometric = false,
    DateTime? createdAt,
    this.updatedAt,
  })  : id = id ?? const Uuid().v4(),
        categories = categories ?? [],
        createdAt = createdAt ?? DateTime.now();

  /// Create from JSON
  factory AppItem.fromJson(Map<String, dynamic> json) {
    return AppItem(
      id: json['id'] as String,
      name: json['name'] as String,
      url: json['url'] as String,
      icon: json['icon'] as String,
      order: json['order'] as int,
      isFavorite: json['isFavorite'] as bool? ?? false,
      categories: json['categories'] != null
          ? List<String>.from(json['categories'] as List)
          : [],
      colorValue: json['colorValue'] as int?,
      requiresBiometric: json['requiresBiometric'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'icon': icon,
      'order': order,
      'isFavorite': isFavorite,
      'categories': categories,
      'colorValue': colorValue,
      'requiresBiometric': requiresBiometric,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  /// Copy with
  AppItem copyWith({
    String? name,
    String? url,
    String? icon,
    int? order,
    bool? isFavorite,
    List<String>? categories,
    int? colorValue,
    bool? requiresBiometric,
    DateTime? updatedAt,
  }) {
    return AppItem(
      id: id,
      name: name ?? this.name,
      url: url ?? this.url,
      icon: icon ?? this.icon,
      order: order ?? this.order,
      isFavorite: isFavorite ?? this.isFavorite,
      categories: categories ?? this.categories,
      colorValue: colorValue ?? this.colorValue,
      requiresBiometric: requiresBiometric ?? this.requiresBiometric,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  @override
  String toString() {
    return 'AppItem(id: $id, name: $name, url: $url, order: $order, isFavorite: $isFavorite, requiresBiometric: $requiresBiometric)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AppItem && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
