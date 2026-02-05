import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../data/models/app_item.dart';
import '../controllers/apps_controller.dart';
import '../../../services/webview/webview_page.dart';
import '../../../services/biometric/biometric_service.dart';
import 'edit_app_dialog.dart';
import '../../favorites/controllers/favorites_controller.dart';

/// App Grid Item Widget - Minimal & Modern Design with Biometric Support
class AppGridItem extends ConsumerStatefulWidget {
  final AppItem app;

  const AppGridItem({
    super.key,
    required this.app,
  });

  @override
  ConsumerState<AppGridItem> createState() => _AppGridItemState();
}

class _AppGridItemState extends ConsumerState<AppGridItem>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: () => _handleAppTap(context),
      onLongPress: () => _showOptionsMenu(context, ref),
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOutCubic,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: isDark ? const Color(0xFF18181B) : Colors.white,
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.06)
                  : Colors.black.withOpacity(0.04),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black.withOpacity(0.3)
                    : Colors.black.withOpacity(0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Main Content
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon Container with Lock Badge
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Theme.of(context)
                                .colorScheme
                                .primary
                                .withOpacity(isDark ? 0.15 : 0.08),
                          ),
                          child: Center(
                            child: Text(
                              widget.app.icon,
                              style: const TextStyle(fontSize: 32),
                            ),
                          ),
                        ),
                        // Lock badge for biometric protected apps
                        if (widget.app.requiresBiometric)
                          Positioned(
                            bottom: -4,
                            right: -4,
                            child: Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF97316),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isDark
                                      ? const Color(0xFF18181B)
                                      : Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.lock_rounded,
                                size: 12,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // App Name
                    Text(
                      widget.app.name,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? const Color(0xFFFAFAFA)
                            : const Color(0xFF18181B),
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // URL hint
                    Text(
                      _getDomainFromUrl(widget.app.url),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF71717A),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // Edit Button (top-left)
              Positioned(
                top: 8,
                left: 8,
                child: GestureDetector(
                  onTap: () => _showEditDialog(context),
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDark
                          ? Colors.white.withOpacity(0.08)
                          : Colors.black.withOpacity(0.04),
                    ),
                    child: Icon(
                      Icons.edit_rounded,
                      size: 14,
                      color: isDark
                          ? const Color(0xFF71717A)
                          : const Color(0xFF71717A),
                    ),
                  ),
                ),
              ),
              // Favorite Star (top-right)
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () async {
                    await ref
                        .read(appsControllerProvider.notifier)
                        .toggleFavorite(widget.app.id);
                    ref.invalidate(favoritesControllerProvider);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.app.isFavorite
                          ? Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(0.15)
                          : (isDark
                              ? Colors.white.withOpacity(0.06)
                              : Colors.black.withOpacity(0.04)),
                    ),
                    child: Icon(
                      widget.app.isFavorite
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      size: 16,
                      color: widget.app.isFavorite
                          ? Theme.of(context).colorScheme.primary
                          : const Color(0xFF71717A),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleAppTap(BuildContext context) async {
    // Check biometric if required
    if (widget.app.requiresBiometric) {
      final authenticated = await BiometricService.authenticate(
        reason: '${widget.app.name} uygulamasını açmak için doğrulayın',
      );
      
      if (!authenticated) {
        return; // Don't open app if not authenticated
      }
    }
    
    // Open the app
    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => WebViewPage(app: widget.app),
        ),
      );
    }
  }

  void _showEditDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => EditAppDialog(app: widget.app),
    );
  }

  String _getDomainFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.host.replaceFirst('www.', '');
    } catch (e) {
      return url;
    }
  }

  void _showOptionsMenu(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final parentContext = context;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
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
                // Handle bar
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
                const SizedBox(height: 16),
                // App info header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(0.1),
                        ),
                        child: Center(
                          child: Text(
                            widget.app.icon,
                            style: const TextStyle(fontSize: 24),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    widget.app.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (widget.app.requiresBiometric) ...[
                                  const SizedBox(width: 6),
                                  Icon(
                                    Icons.lock_rounded,
                                    size: 14,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ],
                              ],
                            ),
                            Text(
                              _getDomainFromUrl(widget.app.url),
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.color
                                    ?.withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(height: 1),
                // Options
                _buildOption(
                  context: sheetContext,
                  icon: Icons.edit_rounded,
                  label: 'edit'.tr(),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    showDialog(
                      context: parentContext,
                      builder: (context) => EditAppDialog(app: widget.app),
                    );
                  },
                ),
                _buildOption(
                  context: sheetContext,
                  icon: widget.app.isFavorite
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                  label: widget.app.isFavorite
                      ? 'remove_from_favorites'.tr()
                      : 'add_to_favorites'.tr(),
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    await ref
                        .read(appsControllerProvider.notifier)
                        .toggleFavorite(widget.app.id);
                    ref.invalidate(favoritesControllerProvider);
                  },
                ),
                _buildOption(
                  context: sheetContext,
                  icon: Icons.delete_outline_rounded,
                  label: 'delete'.tr(),
                  isDestructive: true,
                  onTap: () async {
                    Navigator.pop(sheetContext);
                    final confirm = await showDialog<bool>(
                      context: parentContext,
                      builder: (context) => AlertDialog(
                        title: Text('delete_app'.tr()),
                        content: Text(
                            '${widget.app.name} ${'delete_app_confirm'.tr()}'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text('cancel'.tr()),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.red,
                            ),
                            child: Text('delete'.tr()),
                          ),
                        ],
                      ),
                    );

                    if (confirm == true) {
                      await ref
                          .read(appsControllerProvider.notifier)
                          .deleteApp(widget.app.id);
                      ref.invalidate(favoritesControllerProvider);
                    }
                  },
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOption({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22,
              color: isDestructive
                  ? Colors.red
                  : Theme.of(context).iconTheme.color,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color: isDestructive ? Colors.red : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
