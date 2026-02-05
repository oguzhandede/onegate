import 'package:flutter/material.dart';
import '../constants/route_constants.dart';
import '../../features/splash/splash_page.dart';
import '../../features/onboarding/onboarding_page.dart';
import '../../features/home/home_page.dart';
import '../../features/app_tree/pages/app_tree_page.dart';
import '../../features/favorites/pages/favorites_page.dart';
import '../../features/settings/pages/settings_page.dart';
import '../../services/webview/webview_page.dart';
import '../../data/models/app_item.dart';

/// App Router Configuration
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteConstants.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashPage(),
        );

      case RouteConstants.onboarding:
        return MaterialPageRoute(
          builder: (_) => const OnboardingPage(),
        );

      case RouteConstants.languageSelect:
        // Language selection is handled in Settings page
        return MaterialPageRoute(
          builder: (_) => const SettingsPage(),
        );

      case RouteConstants.home:
        return MaterialPageRoute(
          builder: (_) => const HomePage(),
        );

      case RouteConstants.appTree:
        return MaterialPageRoute(
          builder: (_) => const AppTreePage(),
        );

      case RouteConstants.favorites:
        return MaterialPageRoute(
          builder: (_) => const FavoritesPage(),
        );

      case RouteConstants.settings:
        return MaterialPageRoute(
          builder: (_) => const SettingsPage(),
        );

      case RouteConstants.webview:
        final args = settings.arguments as Map<String, dynamic>?;
        final app = args?['app'] as AppItem?;
        if (app == null) {
          return MaterialPageRoute(
            builder: (_) => const Scaffold(
              body: Center(child: Text('App not found')),
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => WebViewPage(app: app),
        );

      case RouteConstants.editApp:
        // TODO: Edit functionality is implemented via EditAppDialog widget
        // This route is not currently used, keeping for future implementation
        return MaterialPageRoute(
          builder: (_) => const AppTreePage(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
