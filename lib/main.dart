import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'core/storage/storage_service.dart';
import 'core/theme/app_light_theme.dart';
import 'core/theme/app_dark_theme.dart';
import 'core/theme/theme_controller.dart';
import 'core/router/app_router.dart';
import 'core/constants/route_constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Easy Localization
  await EasyLocalization.ensureInitialized();

  // Initialize Storage (Hive)
  final storageService = StorageService();
  await storageService.init();
  await storageService.openBoxes();

  // Initialize WebView (only for mobile platforms)
  if (!const bool.fromEnvironment('dart.library.js_util')) {
    await InAppWebViewController.setWebContentsDebuggingEnabled(true);
  }

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('tr', 'TR'),
        Locale('en', 'US'),
        Locale('de', 'DE'),
      ],
      path: 'assets/lang',
      fallbackLocale: const Locale('tr', 'TR'),
      child: const ProviderScope(
        child: MyApp(),
      ),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeControllerProvider);

    return MaterialApp(
      title: 'OneGate',
      debugShowCheckedModeBanner: false,

      // Localization
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      // Theme
      theme: AppLightTheme.theme,
      darkTheme: AppDarkTheme.theme,
      themeMode: themeMode,

      // Routing
      initialRoute: RouteConstants.splash,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
