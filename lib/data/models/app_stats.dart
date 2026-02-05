import 'package:flutter/material.dart';

/// App Statistics Model
class AppStats {
  final String appId;
  final DateTime? lastOpened;
  final int openCount;
  final Duration totalTimeSpent;
  final DateTime createdAt;

  AppStats({
    required this.appId,
    this.lastOpened,
    this.openCount = 0,
    this.totalTimeSpent = Duration.zero,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  /// Create from JSON
  factory AppStats.fromJson(Map<String, dynamic> json) {
    return AppStats(
      appId: json['appId'] as String,
      lastOpened: json['lastOpened'] != null
          ? DateTime.parse(json['lastOpened'] as String)
          : null,
      openCount: json['openCount'] as int? ?? 0,
      totalTimeSpent: Duration(seconds: json['totalTimeSpentSeconds'] as int? ?? 0),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'appId': appId,
      'lastOpened': lastOpened?.toIso8601String(),
      'openCount': openCount,
      'totalTimeSpentSeconds': totalTimeSpent.inSeconds,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Copy with
  AppStats copyWith({
    DateTime? lastOpened,
    int? openCount,
    Duration? totalTimeSpent,
  }) {
    return AppStats(
      appId: appId,
      lastOpened: lastOpened ?? this.lastOpened,
      openCount: openCount ?? this.openCount,
      totalTimeSpent: totalTimeSpent ?? this.totalTimeSpent,
      createdAt: createdAt,
    );
  }

  /// Record app open
  AppStats recordOpen() {
    return copyWith(
      lastOpened: DateTime.now(),
      openCount: openCount + 1,
    );
  }

  /// Add time spent
  AppStats addTimeSpent(Duration duration) {
    return copyWith(
      totalTimeSpent: totalTimeSpent + duration,
    );
  }

  @override
  String toString() {
    return 'AppStats(appId: $appId, openCount: $openCount, lastOpened: $lastOpened)';
  }
}
