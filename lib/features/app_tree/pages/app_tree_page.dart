import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../core/constants/app_categories.dart';
import '../../../data/models/app_item.dart';
import '../controllers/apps_controller.dart';
import '../widgets/app_grid_item.dart';
import '../widgets/add_app_dialog.dart';

/// App Tree Page - Modern & Minimal Design
class AppTreePage extends ConsumerStatefulWidget {
  const AppTreePage({super.key});

  @override
  ConsumerState<AppTreePage> createState() => _AppTreePageState();
}

class _AppTreePageState extends ConsumerState<AppTreePage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Map<String, List<AppItem>> _groupAppsByCategory(List<AppItem> apps) {
    final Map<String, List<AppItem>> grouped = {};

    for (final app in apps) {
      if (app.categories.isEmpty) {
        grouped.putIfAbsent('uncategorized', () => []).add(app);
      } else {
        for (final category in app.categories) {
          grouped.putIfAbsent(category, () => []).add(app);
        }
      }
    }

    return grouped;
  }

  Map<String, List<AppItem>> _filterBySearch(Map<String, List<AppItem>> grouped) {
    if (_searchQuery.isEmpty) return grouped;

    final filtered = <String, List<AppItem>>{};
    final query = _searchQuery.toLowerCase();

    for (final entry in grouped.entries) {
      final category = entry.key;
      final apps = entry.value;

      final categoryName = category == 'uncategorized'
          ? 'uncategorized'.tr()
          : AppCategories.getCategoryKey(category).tr();
      final categoryMatches = categoryName.toLowerCase().contains(query);

      final matchingApps = apps.where((app) {
        return app.name.toLowerCase().contains(query);
      }).toList();

      if (categoryMatches) {
        filtered[category] = apps;
      } else if (matchingApps.isNotEmpty) {
        filtered[category] = matchingApps;
      }
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final appsState = ref.watch(appsControllerProvider);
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
            toolbarHeight: 140,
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
                      // Title
                      Text(
                        'apps_title'.tr(),
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: isDark 
                              ? const Color(0xFFFAFAFA) 
                              : const Color(0xFF18181B),
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Search Bar
                      Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF27272A)
                              : const Color(0xFFF4F4F5),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextField(
                          controller: _searchController,
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value;
                            });
                          },
                          style: TextStyle(
                            fontSize: 15,
                            color: isDark
                                ? const Color(0xFFFAFAFA)
                                : const Color(0xFF18181B),
                          ),
                          decoration: InputDecoration(
                            hintText: 'search_apps_categories'.tr(),
                            hintStyle: TextStyle(
                              fontSize: 15,
                              color: isDark
                                  ? const Color(0xFF71717A)
                                  : const Color(0xFF71717A),
                            ),
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              color: isDark
                                  ? const Color(0xFF71717A)
                                  : const Color(0xFF71717A),
                              size: 22,
                            ),
                            suffixIcon: _searchQuery.isNotEmpty
                                ? IconButton(
                                    icon: Icon(
                                      Icons.close_rounded,
                                      color: isDark
                                          ? const Color(0xFF71717A)
                                          : const Color(0xFF71717A),
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _searchController.clear();
                                        _searchQuery = '';
                                      });
                                    },
                                  )
                                : null,
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Content
          appsState.when(
            data: (apps) {
              final grouped = _groupAppsByCategory(apps);
              final filtered = _filterBySearch(grouped);
              final categories = filtered.keys.toList();

              if (_searchQuery.isNotEmpty && categories.isEmpty) {
                return SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 56,
                          color: isDark
                              ? const Color(0xFF3F3F46)
                              : const Color(0xFFD4D4D8),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'no_search_results'.tr(),
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? const Color(0xFFA1A1AA)
                                : const Color(0xFF52525B),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'try_different_search'.tr(),
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark
                                ? const Color(0xFF71717A)
                                : const Color(0xFF71717A),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    // Add New App card
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                        child: GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              barrierColor: Colors.black.withOpacity(0.5),
                              builder: (context) => const AddAppDialog(),
                            );
                          },
                          child: Container(
                            height: 72,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withOpacity(0.3),
                                width: 1.5,
                                strokeAlign: BorderSide.strokeAlignInside,
                              ),
                              color: Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withOpacity(isDark ? 0.08 : 0.04),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primary
                                        .withOpacity(0.15),
                                  ),
                                  child: Icon(
                                    Icons.add_rounded,
                                    size: 24,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'new_app'.tr(),
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }

                    // Category sections
                    final categoryIndex = index - 1;
                    if (categoryIndex >= categories.length) {
                      return const SizedBox.shrink();
                    }

                    final category = categories[categoryIndex];
                    final categoryApps = filtered[category]!;
                    final categoryName = category == 'uncategorized'
                        ? 'uncategorized'.tr()
                        : AppCategories.getCategoryKey(category).tr();

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 2, 20, 4),
                          child: Text(
                            categoryName,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: isDark
                                  ? const Color(0xFFFAFAFA)
                                  : const Color(0xFF18181B),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 1.0,
                            ),
                            itemCount: categoryApps.length,
                            itemBuilder: (context, appIndex) {
                              return AppGridItem(
                                key: ValueKey(categoryApps[appIndex].id),
                                app: categoryApps[appIndex],
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    );
                  },
                  childCount: categories.length + 1,
                ),
              );
            },
            loading: () => SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.primary,
                  strokeWidth: 2.5,
                ),
              ),
            ),
            error: (error, stack) => SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 56,
                      color: const Color(0xFFEF4444).withOpacity(0.8),
                    ),
                    const SizedBox(height: 16),
                    Text('error'.tr()),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        ref.read(appsControllerProvider.notifier).loadApps();
                      },
                      child: Text('retry'.tr()),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Bottom padding for floating nav
          const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
        ],
      ),
    );
  }
}
