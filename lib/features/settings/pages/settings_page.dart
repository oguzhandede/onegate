import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/storage/storage_service.dart';
import '../../../core/constants/route_constants.dart';
import '../../../data/datasources/local_datasource.dart';
import '../../app_tree/controllers/apps_controller.dart';
import '../../favorites/controllers/favorites_controller.dart';

/// Settings Page - Modern & Minimal Design
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  String _getCurrentLanguageName(BuildContext context) {
    final locale = context.locale;
    switch (locale.languageCode) {
      case 'tr':
        return 'language_turkish'.tr();
      case 'en':
        return 'language_english'.tr();
      case 'de':
        return 'language_german'.tr();
      default:
        return 'language_turkish'.tr();
    }
  }

  void _showLanguageDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF18181B) : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.2)
                      : Colors.black.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'select_language'.tr(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildLanguageOption(
                context: context,
                flag: '🇹🇷',
                name: 'Türkçe',
                locale: const Locale('tr', 'TR'),
              ),
              _buildLanguageOption(
                context: context,
                flag: '🇬🇧',
                name: 'English',
                locale: const Locale('en', 'US'),
              ),
              _buildLanguageOption(
                context: context,
                flag: '🇩🇪',
                name: 'Deutsch',
                locale: const Locale('de', 'DE'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required String flag,
    required String name,
    required Locale locale,
  }) {
    final isSelected = context.locale == locale;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListTile(
      leading: Text(flag, style: const TextStyle(fontSize: 28)),
      title: Text(
        name,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : (isDark ? const Color(0xFFFAFAFA) : const Color(0xFF18181B)),
        ),
      ),
      trailing: isSelected
          ? Icon(
              Icons.check_rounded,
              color: Theme.of(context).colorScheme.primary,
            )
          : null,
      onTap: () {
        context.setLocale(locale);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark 
          ? const Color(0xFF09090B) 
          : const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          // Clean Header
          SliverAppBar(
            pinned: true,
            floating: false,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            expandedHeight: 0,
            toolbarHeight: 80,
            flexibleSpace: Container(
              color: isDark 
                  ? const Color(0xFF09090B) 
                  : const Color(0xFFFAFAFA),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'settings'.tr(),
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: isDark 
                              ? const Color(0xFFFAFAFA) 
                              : const Color(0xFF18181B),
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),

                  // Appearance Section
                  _buildSectionTitle(context, 'appearance'.tr(), isDark),
                  const SizedBox(height: 12),
                  _buildCard(
                    context,
                    isDark,
                    child: const ThemeSettingTile(),
                  ),
                  const SizedBox(height: 24),

                  // Language Section
                  _buildSectionTitle(context, 'language_section'.tr(), isDark),
                  const SizedBox(height: 12),
                  _buildCard(
                    context,
                    isDark,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.translate_rounded,
                          color: Theme.of(context).colorScheme.primary,
                          size: 22,
                        ),
                      ),
                      title: Text(
                        'language'.tr(),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: isDark
                              ? const Color(0xFFFAFAFA)
                              : const Color(0xFF18181B),
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          _getCurrentLanguageName(context),
                          style: TextStyle(
                            fontSize: 13,
                            color: const Color(0xFF71717A),
                          ),
                        ),
                      ),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        color: const Color(0xFF71717A),
                      ),
                      onTap: () => _showLanguageDialog(context),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // About Section
                  _buildSectionTitle(context, 'about'.tr(), isDark),
                  const SizedBox(height: 12),
                  _buildCard(
                    context,
                    isDark,
                    child: Column(
                      children: [
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFF6366F1).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.info_outline_rounded,
                              color: Color(0xFF6366F1),
                              size: 22,
                            ),
                          ),
                          title: Text(
                            'version'.tr(),
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: isDark
                                  ? const Color(0xFFFAFAFA)
                                  : const Color(0xFF18181B),
                            ),
                          ),
                          subtitle: const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Text(
                              '1.0.0',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF71717A),
                              ),
                            ),
                          ),
                        ),
                        Divider(
                          height: 1,
                          indent: 76,
                          color: isDark
                              ? Colors.white.withOpacity(0.06)
                              : Colors.black.withOpacity(0.04),
                        ),
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFFA855F7).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.description_outlined,
                              color: Color(0xFFA855F7),
                              size: 22,
                            ),
                          ),
                          title: Text(
                            'license'.tr(),
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: isDark
                                  ? const Color(0xFFFAFAFA)
                                  : const Color(0xFF18181B),
                            ),
                          ),
                          trailing: Icon(
                            Icons.chevron_right_rounded,
                            color: const Color(0xFF71717A),
                          ),
                          onTap: () => showLicensePage(context: context),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Data Section
                  _buildSectionTitle(context, 'data'.tr(), isDark),
                  const SizedBox(height: 12),
                  _buildCard(
                    context,
                    isDark,
                    child: Column(
                      children: [
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.restart_alt_rounded,
                              color: Theme.of(context).colorScheme.primary,
                              size: 22,
                            ),
                          ),
                          title: Text(
                            'show_onboarding'.tr(),
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              'show_onboarding_desc'.tr(),
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF71717A),
                              ),
                            ),
                          ),
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              RouteConstants.onboarding,
                            );
                          },
                        ),
                        Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: isDark
                              ? Colors.white.withOpacity(0.06)
                              : Colors.black.withOpacity(0.04),
                        ),
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.delete_sweep_outlined,
                              color: Color(0xFFEF4444),
                              size: 22,
                            ),
                          ),
                          title: Text(
                            'clear_all_data'.tr(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: Color(0xFFEF4444),
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              'clear_all_data_confirm'.tr(),
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF71717A),
                              ),
                            ),
                          ),
                          onTap: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text('clear_all_data'.tr()),
                                content: Text('clear_all_data_confirm'.tr()),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: Text('cancel'.tr()),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    child: Text(
                                      'delete'.tr(),
                                      style: const TextStyle(
                                        color: Color(0xFFEF4444),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );

                            if (confirm == true) {
                              try {
                                final storageService = StorageService();
                                await storageService.clearAll();

                                final localDataSource = LocalDataSource();
                                await localDataSource.clearAll();

                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('data_cleared'.tr()),
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  );

                                  ref.invalidate(appsControllerProvider);
                                  ref.invalidate(favoritesControllerProvider);
                                }
                              } catch (e) {
                                debugPrint('Veri temizleme hatası: $e');
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('error'.tr())),
                                  );
                                }
                              }
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 120), // Bottom padding for navbar
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: const Color(0xFF71717A),
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildCard(BuildContext context, bool isDark, {required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF18181B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.black.withOpacity(0.04),
          width: 1,
        ),
      ),
      child: child,
    );
  }
}

/// Theme Setting Tile - Modern Design
class ThemeSettingTile extends ConsumerWidget {
  const ThemeSettingTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTheme = ref.watch(themeControllerProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFF97316).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.palette_outlined,
                  color: Color(0xFFF97316),
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'theme'.tr(),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  color: isDark
                      ? const Color(0xFFFAFAFA)
                      : const Color(0xFF18181B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Theme Options
          Row(
            children: [
              Expanded(
                child: _buildThemeOption(
                  context: context,
                  ref: ref,
                  mode: ThemeMode.system,
                  icon: Icons.brightness_auto_rounded,
                  label: 'theme_system'.tr(),
                  isSelected: currentTheme == ThemeMode.system,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildThemeOption(
                  context: context,
                  ref: ref,
                  mode: ThemeMode.light,
                  icon: Icons.light_mode_rounded,
                  label: 'theme_light'.tr(),
                  isSelected: currentTheme == ThemeMode.light,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildThemeOption(
                  context: context,
                  ref: ref,
                  mode: ThemeMode.dark,
                  icon: Icons.dark_mode_rounded,
                  label: 'theme_dark'.tr(),
                  isSelected: currentTheme == ThemeMode.dark,
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption({
    required BuildContext context,
    required WidgetRef ref,
    required ThemeMode mode,
    required IconData icon,
    required String label,
    required bool isSelected,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: () {
        ref.read(themeControllerProvider.notifier).setTheme(mode);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
              : (isDark
                  ? const Color(0xFF27272A)
                  : const Color(0xFFF4F4F5)),
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(
                  color: Theme.of(context).colorScheme.primary,
                  width: 1.5,
                )
              : null,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected
                  ? Theme.of(context).colorScheme.primary
                  : const Color(0xFF71717A),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : const Color(0xFF71717A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
