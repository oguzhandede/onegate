import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../services/logger_service.dart';

/// Secure Storage Service for sensitive data
/// Uses flutter_secure_storage for encrypted storage
class SecureStorage {
  static final SecureStorage _instance = SecureStorage._internal();
  final _logger = LoggerService();
  
  // Configure secure storage
  late final FlutterSecureStorage _storage;

  factory SecureStorage() {
    return _instance;
  }

  SecureStorage._internal() {
    const androidOptions = AndroidOptions(
      encryptedSharedPreferences: true,
    );
    const iosOptions = IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    );
    
    _storage = const FlutterSecureStorage(
      aOptions: androidOptions,
      iOptions: iosOptions,
    );
  }

  /// Write secure data
  Future<void> write({required String key, required String value}) async {
    try {
      await _storage.write(key: key, value: value);
      _logger.debug('Secure data written: $key', tag: 'SECURE_STORAGE');
    } catch (e, stack) {
      _logger.error('Failed to write secure data: $key', 
        error: e, stackTrace: stack, tag: 'SECURE_STORAGE');
      rethrow;
    }
  }

  /// Read secure data
  Future<String?> read({required String key}) async {
    try {
      final value = await _storage.read(key: key);
      _logger.debug('Secure data read: $key', tag: 'SECURE_STORAGE');
      return value;
    } catch (e, stack) {
      _logger.error('Failed to read secure data: $key', 
        error: e, stackTrace: stack, tag: 'SECURE_STORAGE');
      return null;
    }
  }

  /// Delete secure data
  Future<void> delete({required String key}) async {
    try {
      await _storage.delete(key: key);
      _logger.debug('Secure data deleted: $key', tag: 'SECURE_STORAGE');
    } catch (e, stack) {
      _logger.error('Failed to delete secure data: $key', 
        error: e, stackTrace: stack, tag: 'SECURE_STORAGE');
      rethrow;
    }
  }

  /// Delete all secure data
  Future<void> deleteAll() async {
    try {
      await _storage.deleteAll();
      _logger.info('All secure data deleted', tag: 'SECURE_STORAGE');
    } catch (e, stack) {
      _logger.error('Failed to delete all secure data', 
        error: e, stackTrace: stack, tag: 'SECURE_STORAGE');
      rethrow;
    }
  }

  /// Check if key exists
  Future<bool> containsKey({required String key}) async {
    try {
      final value = await _storage.read(key: key);
      return value != null;
    } catch (e) {
      _logger.warning('Failed to check key existence: $key', tag: 'SECURE_STORAGE');
      return false;
    }
  }

  /// Get all keys
  Future<Map<String, String>> readAll() async {
    try {
      final all = await _storage.readAll();
      _logger.debug('Read all secure data (${all.length} items)', tag: 'SECURE_STORAGE');
      return all;
    } catch (e, stack) {
      _logger.error('Failed to read all secure data', 
        error: e, stackTrace: stack, tag: 'SECURE_STORAGE');
      return {};
    }
  }
}

/// Common keys for secure storage
class SecureStorageKeys {
  static const String userPin = 'user_pin';
  static const String biometricEnabled = 'biometric_enabled';
  static const String encryptionKey = 'encryption_key';
  static const String apiToken = 'api_token';
}
