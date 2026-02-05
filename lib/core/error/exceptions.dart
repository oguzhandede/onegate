/// Custom Exceptions for OneGate App
library;

/// Base exception class
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  AppException(this.message, {this.code, this.originalError});

  @override
  String toString() {
    if (code != null) {
      return 'AppException [$code]: $message';
    }
    return 'AppException: $message';
  }
}

/// App not found exception
class AppNotFoundException extends AppException {
  AppNotFoundException(String appId)
      : super('App with ID $appId not found', code: 'APP_NOT_FOUND');
}

/// Storage exception
class StorageException extends AppException {
  StorageException(String message, {dynamic originalError})
      : super(message, code: 'STORAGE_ERROR', originalError: originalError);
}

/// Validation exception  
class ValidationException extends AppException {
  final Map<String, String>? fieldErrors;

  ValidationException(String message, {this.fieldErrors})
      : super(message, code: 'VALIDATION_ERROR');
}

/// Network exception
class NetworkException extends AppException {
  NetworkException(String message, {dynamic originalError})
      : super(message, code: 'NETWORK_ERROR', originalError: originalError);
}

/// Import/Export exception
class ImportExportException extends AppException {
  ImportExportException(String message, {dynamic originalError})
      : super(message, code: 'IMPORT_EXPORT_ERROR', originalError: originalError);
}

/// Duplicate app exception
class DuplicateAppException extends AppException {
  final String duplicateField;

  DuplicateAppException(this.duplicateField)
      : super('App with same $duplicateField already exists',
            code: 'DUPLICATE_APP');
}
