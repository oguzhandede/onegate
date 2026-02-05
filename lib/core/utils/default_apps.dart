import 'package:flutter/material.dart';
import '../../data/models/app_item.dart';

/// Default apps to be added on first launch
class DefaultApps {
  static List<AppItem> get apps => [
        // Social
        AppItem(
          name: 'Instagram',
          url: 'https://www.instagram.com',
          icon: '📷',
          order: 0,
          categories: ['social'],
          colorValue: Colors.pink.value,
        ),
        AppItem(
          name: 'Twitter',
          url: 'https://twitter.com',
          icon: '🐦',
          order: 1,
          categories: ['social'],
          colorValue: Colors.blue.value,
        ),
        AppItem(
          name: 'Facebook',
          url: 'https://www.facebook.com',
          icon: '📱',
          order: 2,
          categories: ['social'],
          colorValue: const Color(0xFF1877F2).value,
        ),
        AppItem(
          name: 'WhatsApp Web',
          url: 'https://web.whatsapp.com',
          icon: '💬',
          order: 3,
          categories: ['social'],
          colorValue: Colors.green.value,
        ),
        AppItem(
          name: 'Reddit',
          url: 'https://www.reddit.com',
          icon: '🔥',
          order: 4,
          categories: ['social'],
          colorValue: Colors.orange.value,
        ),

        // Entertainment
        AppItem(
          name: 'YouTube',
          url: 'https://www.youtube.com',
          icon: '🎥',
          order: 5,
          categories: ['entertainment'],
          colorValue: Colors.red.value,
        ),
        AppItem(
          name: 'Netflix',
          url: 'https://www.netflix.com',
          icon: '🎬',
          order: 6,
          categories: ['entertainment'],
          colorValue: const Color(0xFFE50914).value,
        ),
        AppItem(
          name: 'Spotify',
          url: 'https://open.spotify.com',
          icon: '🎵',
          order: 7,
          categories: ['entertainment'],
          colorValue: const Color(0xFF1DB954).value,
        ),

        // Productivity
        AppItem(
          name: 'Gmail',
          url: 'https://mail.google.com',
          icon: '📧',
          order: 8,
          categories: ['productivity'],
          colorValue: const Color(0xFFEA4335).value,
        ),
        AppItem(
          name: 'GitHub',
          url: 'https://github.com',
          icon: '💻',
          order: 9,
          categories: ['productivity'],
          colorValue: Colors.grey.shade800.value,
        ),

        // Business
        AppItem(
          name: 'LinkedIn',
          url: 'https://www.linkedin.com',
          icon: '💼',
          order: 10,
          categories: ['business'],
          colorValue: const Color(0xFF0A66C2).value,
        ),
        AppItem(
          name: 'Amazon',
          url: 'https://www.amazon.com',
          icon: '🛒',
          order: 11,
          categories: ['business'],
          colorValue: const Color(0xFFFF9900).value,
        ),
      ];
}
