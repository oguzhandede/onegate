import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../data/models/app_item.dart';
import '../../../core/utils/extensions.dart';
import '../../../core/utils/validators.dart';
import '../../../core/error/error_handler.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/services/logger_service.dart';
import '../controllers/apps_controller.dart';

/// Edit App Dialog
class EditAppDialog extends ConsumerStatefulWidget {
  final AppItem app;

  const EditAppDialog({
    super.key,
    required this.app,
  });

  @override
  ConsumerState<EditAppDialog> createState() => _EditAppDialogState();
}

class _EditAppDialogState extends ConsumerState<EditAppDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _urlController;
  late String _selectedIcon;
  late bool _requiresBiometric;
  bool _isLoading = false;

  final List<String> _iconOptions = [
    '📱', '💻', '🌐', '📧', '📊', '🎵', '🎥', '📷',
    '🎮', '📚', '🛒', '💰', '🏃', '🍔', '✈️', '🏠',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.app.name);
    _urlController = TextEditingController(text: widget.app.url);
    _selectedIcon = widget.app.icon;
    _requiresBiometric = widget.app.requiresBiometric;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF18181B) : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 12, 0),
              child: Row(
                children: [
                  Text(
                    'edit_app'.tr(),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            // Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name Field
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: 'app_name_hint'.tr(),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) => Validators.validateAppName(value),
                      ),
                      const SizedBox(height: 16),

                      // URL Field
                      TextFormField(
                        controller: _urlController,
                        decoration: InputDecoration(
                          labelText: 'app_url_hint'.tr(),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        keyboardType: TextInputType.url,
                        validator: (value) => Validators.validateAppUrl(value),
                      ),
                      const SizedBox(height: 20),

                      // Icon Selector
                      Text(
                        'select_icon'.tr(),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _iconOptions.map((icon) {
                          final isSelected = icon == _selectedIcon;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedIcon = icon),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: isSelected
                                      ? Theme.of(context).colorScheme.primary
                                      : Theme.of(context).dividerColor,
                                  width: isSelected ? 2 : 1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                color: isSelected
                                    ? Theme.of(context)
                                        .colorScheme
                                        .primary
                                        .withOpacity(0.1)
                                    : null,
                              ),
                              child: Center(
                                child: Text(icon, style: const TextStyle(fontSize: 22)),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),

                      // Biometric Lock Toggle
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: isDark
                              ? Colors.white.withOpacity(0.05)
                              : Colors.black.withOpacity(0.03),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: _requiresBiometric
                                    ? const Color(0xFFF97316).withOpacity(0.15)
                                    : Theme.of(context).colorScheme.surface,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.fingerprint_rounded,
                                size: 20,
                                color: _requiresBiometric
                                    ? const Color(0xFFF97316)
                                    : Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withOpacity(0.4),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'biometric_lock'.tr(),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    'biometric_lock_desc'.tr(),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withOpacity(0.5),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: _requiresBiometric,
                              onChanged: (value) {
                                setState(() => _requiresBiometric = value);
                              },
                              activeColor: const Color(0xFFF97316),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Actions
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isLoading ? null : () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('cancel'.tr()),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _saveApp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text('save'.tr()),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveApp() async {
    final logger = LoggerService();

    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      logger.debug('Updating app: ${widget.app.name}', tag: 'EDIT_APP');

      final rawUrl = _urlController.text.trim();
      final sanitizedUrl = Validators.sanitizeInput(rawUrl);
      final normalizedUrl = sanitizedUrl.ensureHttps();

      if (!Validators.isValidUrl(normalizedUrl)) {
        throw ValidationException('Geçerli bir URL girin');
      }

      final updatedApp = widget.app.copyWith(
        name: Validators.sanitizeInput(_nameController.text.trim()),
        url: normalizedUrl,
        icon: _selectedIcon,
        requiresBiometric: _requiresBiometric,
        updatedAt: DateTime.now(),
      );

      await ref.read(appsControllerProvider.notifier).updateApp(updatedApp);

      if (context.mounted) {
        logger.info('App updated: ${updatedApp.name}', tag: 'EDIT_APP');
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                Text('app_updated'.tr()),
              ],
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } on ValidationException catch (e) {
      logger.warning('Validation error: ${e.message}', tag: 'EDIT_APP');
      if (context.mounted) {
        setState(() => _isLoading = false);
        ErrorHandler().showErrorSnackBar(context, e);
      }
    } catch (e, stack) {
      logger.error('Error updating app', error: e, stackTrace: stack, tag: 'EDIT_APP');
      if (context.mounted) {
        setState(() => _isLoading = false);
        ErrorHandler().showErrorSnackBar(context, e, stackTrace: stack);
      }
    }
  }
}
