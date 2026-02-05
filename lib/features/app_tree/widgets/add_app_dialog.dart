import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../data/models/app_item.dart';
import '../../../core/utils/extensions.dart';
import '../../../core/utils/validators.dart';
import '../../../core/constants/app_categories.dart';
import '../../../core/error/error_handler.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/services/logger_service.dart';
import '../controllers/apps_controller.dart';

/// Add App Dialog
class AddAppDialog extends ConsumerStatefulWidget {
  const AddAppDialog({super.key});

  @override
  ConsumerState<AddAppDialog> createState() => _AddAppDialogState();
}

class _AddAppDialogState extends ConsumerState<AddAppDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _urlController = TextEditingController();
  final _categorySearchController = TextEditingController();
  String _selectedIcon = '📱';
  Color _selectedColor = const Color(0xFF9234EA);
  final List<String> _selectedCategories = [];
  bool _isLoading = false;
  bool _showCategoryDropdown = false;
  bool _requiresBiometric = false;

  final List<String> _iconOptions = [
    '📱',
    '💻',
    '🌐',
    '📧',
    '📊',
    '🎵',
    '🎥',
    '📷',
    '🎮',
    '📚',
    '🛒',
    '💰',
    '🏃',
    '🍔',
    '✈️',
    '🏠',
  ];

  final List<Color> _colorOptions = [
    const Color(0xFF9234EA), // Primary purple
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.red,
    Colors.pink,
    Colors.grey,
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    _categorySearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      alignment: Alignment.bottomCenter,
      child: Container(
        constraints: const BoxConstraints(maxHeight: 720),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag Handle
            Container(
              height: 28,
              alignment: Alignment.center,
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).dividerColor.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
              child: Row(
                children: [
                  const SizedBox(width: 48),
                  Expanded(
                    child: Text(
                      'new_app'.tr(),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            // Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // App Name
                      Text(
                        'app_name'.tr(),
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          hintText: 'app_name_hint'.tr(),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) => Validators.validateAppName(value),
                      ),
                      const SizedBox(height: 24),

                      // App URL
                      Text(
                        'app_url'.tr(),
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _urlController,
                        decoration: InputDecoration(
                          hintText: 'https://example.com',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        keyboardType: TextInputType.url,
                        validator: (value) => Validators.validateAppUrl(value),
                      ),
                      const SizedBox(height: 24),

                      // Categories
                      Text(
                        'categories'.tr(),
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const SizedBox(height: 8),
                      if (_selectedCategories.isNotEmpty)
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _selectedCategories.map((category) {
                            final isFirst =
                                _selectedCategories.first == category;
                            return Chip(
                              label: Text(
                                AppCategories.getCategoryKey(category).tr(),
                                style: TextStyle(
                                  color: isFirst ? Colors.white : null,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              backgroundColor: isFirst
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context)
                                      .colorScheme
                                      .surfaceContainerHighest,
                              deleteIcon: Icon(
                                Icons.close,
                                size: 18,
                                color: isFirst ? Colors.white : null,
                              ),
                              onDeleted: () {
                                setState(() {
                                  _selectedCategories.remove(category);
                                });
                              },
                            );
                          }).toList(),
                        ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _categorySearchController,
                        decoration: InputDecoration(
                          hintText: 'add_category_hint'.tr(),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onTap: () {
                          setState(() {
                            _showCategoryDropdown = true;
                          });
                        },
                        onChanged: (value) {
                          setState(() {
                            _showCategoryDropdown = value.isNotEmpty;
                          });
                        },
                      ),
                      if (_showCategoryDropdown)
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Theme.of(context).dividerColor,
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: AppCategories.defaults
                                .where((cat) =>
                                    !_selectedCategories.contains(cat) &&
                                    (AppCategories.getCategoryKey(cat)
                                            .tr()
                                            .toLowerCase()
                                            .contains(_categorySearchController
                                                .text
                                                .toLowerCase()) ||
                                        _categorySearchController.text.isEmpty))
                                .map((category) {
                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    _selectedCategories.add(category);
                                    _categorySearchController.clear();
                                    _showCategoryDropdown = false;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  width: double.infinity,
                                  child: Text(
                                    AppCategories.getCategoryKey(category).tr(),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      const SizedBox(height: 24),

                      // Icon Selection
                      Text(
                        'icon'.tr(),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Theme.of(context).dividerColor,
                              ),
                            ),
                            child: Center(
                              child: Text(_selectedIcon,
                                  style: const TextStyle(fontSize: 32)),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              'select_icon_hint'.tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withOpacity(0.6),
                                  ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _iconOptions.map((icon) {
                          final isSelected = icon == _selectedIcon;
                          return InkWell(
                            onTap: () {
                              setState(() {
                                _selectedIcon = icon;
                              });
                            },
                            child: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Theme.of(context)
                                        .colorScheme
                                        .primary
                                        .withOpacity(0.2)
                                    : Theme.of(context)
                                        .colorScheme
                                        .surfaceContainerHighest,
                                border: Border.all(
                                  color: isSelected
                                      ? Theme.of(context).colorScheme.primary
                                      : Theme.of(context).dividerColor,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(icon,
                                    style: const TextStyle(fontSize: 24)),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),

                      // Color Selection
                      Text(
                        'color'.tr(),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: _colorOptions.map((color) {
                          final isSelected = color == _selectedColor;
                          return InkWell(
                            onTap: () {
                              setState(() {
                                _selectedColor = color;
                              });
                            },
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                                border: isSelected
                                    ? Border.all(
                                        color: color,
                                        width: 3,
                                      )
                                    : null,
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: color.withOpacity(0.4),
                                          blurRadius: 8,
                                          spreadRadius: 2,
                                        ),
                                      ]
                                    : null,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),

                      // Biometric Lock Toggle
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: _requiresBiometric
                                    ? const Color(0xFFF97316).withOpacity(0.15)
                                    : Theme.of(context).colorScheme.surface,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.fingerprint_rounded,
                                color: _requiresBiometric
                                    ? const Color(0xFFF97316)
                                    : Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'biometric_lock'.tr(),
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                  Text(
                                    'biometric_lock_desc'.tr(),
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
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
            // Save Button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                border: Border(
                  top: BorderSide(
                    color: Theme.of(context).dividerColor.withOpacity(0.2),
                  ),
                ),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveApp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text(
                          'save'.tr(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveApp() async {
    final logger = LoggerService();
    
    if (!_formKey.currentState!.validate()) {
      logger.warning('Form validation failed', tag: 'ADD_APP');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final appsState = ref.read(appsControllerProvider);
      final currentApps = appsState.value ?? [];
      
      // Sanitize and normalize URL
      final rawUrl = _urlController.text.trim();
      final sanitizedUrl = Validators.sanitizeInput(rawUrl);
      final normalizedUrl = sanitizedUrl.ensureHttps();
      
      // Enhanced URL validation
      if (!Validators.isValidUrl(normalizedUrl)) {
        throw ValidationException('Geçerli bir URL girin (örn: https://example.com)');
      }

      logger.debug('Adding app: ${_nameController.text}', tag: 'ADD_APP');

      final nextOrder = currentApps.length;

      final app = AppItem(
        name: Validators.sanitizeInput(_nameController.text.trim()),
        url: normalizedUrl,
        icon: _selectedIcon,
        order: nextOrder,
        categories: _selectedCategories,
        colorValue: _selectedColor.value,
        requiresBiometric: _requiresBiometric,
      );

      await ref.read(appsControllerProvider.notifier).addApp(app);

      if (mounted) {
        logger.info('App added successfully: ${app.name}', tag: 'ADD_APP');
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                Text('${app.name} eklendi'),
              ],
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } on DuplicateAppException catch (e) {
      logger.warning('Duplicate app detected', tag: 'ADD_APP');
      if (mounted) {
        setState(() => _isLoading = false);
        ErrorHandler().showErrorSnackBar(context, e);
      }
    } on ValidationException catch (e) {
      logger.warning('Validation error: ${e.message}', tag: 'ADD_APP');
      if (mounted) {
        setState(() => _isLoading = false);
        ErrorHandler().showErrorSnackBar(context, e);
      }
    } catch (e, stack) {
      logger.error('Error adding app', error: e, stackTrace: stack, tag: 'ADD_APP');
      if (mounted) {
        setState(() => _isLoading = false);
        ErrorHandler().showErrorSnackBar(context, e, stackTrace: stack);
      }
    }
  }
}
