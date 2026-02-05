import 'package:flutter/material.dart';
import '../services/logger_service.dart';
import 'exceptions.dart';

/// Global Error Handler
class ErrorHandler {
  static final ErrorHandler _instance = ErrorHandler._internal();
  static final _logger = LoggerService();

  factory ErrorHandler() {
    return _instance;
  }

  ErrorHandler._internal();

  /// Handle an error and return user-friendly message
  String handleError(dynamic error, {StackTrace? stackTrace}) {
    _logger.error('Error occurred', error: error, stackTrace: stackTrace);

    if (error is AppException) {
      return _handleAppException(error);
    } else if (error is Exception) {
      return _handleGenericException(error);
    } else {
      return 'Beklenmeyen bir hata oluştu';
    }
  }

  /// Handle app-specific exceptions
  String _handleAppException(AppException error) {
    switch (error.runtimeType) {
      case AppNotFoundException:
        return 'Uygulama bulunamadı';
      case StorageException:
        return 'Veri kaydedilirken hata oluştu';
      case ValidationException:
        return error.message;
      case NetworkException:
        return 'İnternet bağlantısı hatası';
      case ImportExportException:
        return 'Veri aktarım hatası';
      case DuplicateAppException:
        return 'Bu uygulama zaten mevcut';
      default:
        return error.message;
    }
  }

  /// Handle generic exceptions
  String _handleGenericException(Exception error) {
    return 'Bir hata oluştu: ${error.toString()}';
  }

  /// Show error dialog
  void showErrorDialog(BuildContext context, dynamic error, {StackTrace? stackTrace}) {
    final message = handleError(error, stackTrace: stackTrace);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red),
            SizedBox(width: 8),
            Text('Hata'),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }

  /// Show error snackbar
  void showErrorSnackBar(BuildContext context, dynamic error, {StackTrace? stackTrace}) {
    final message = handleError(error, stackTrace: stackTrace);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }
}
