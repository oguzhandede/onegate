import 'package:flutter/foundation.dart';

/// Log levels
enum LogLevel {
  debug,
  info,
  warning,
  error,
}

/// Logger Service for centralized logging
class LoggerService {
  static final LoggerService _instance = LoggerService._internal();

  factory LoggerService() {
    return _instance;
  }

  LoggerService._internal();

  /// Whether to enable logging
  bool _isEnabled = kDebugMode;

  /// Enable or disable logging
  void setEnabled(bool enabled) {
    _isEnabled = enabled;
  }

  /// Log a debug message
  void debug(String message, {String? tag, dynamic data}) {
    _log(LogLevel.debug, message, tag: tag, data: data);
  }

  /// Log an info message
  void info(String message, {String? tag, dynamic data}) {
    _log(LogLevel.info, message, tag: tag, data: data);
  }

  /// Log a warning message
  void warning(String message, {String? tag, dynamic data}) {
    _log(LogLevel.warning, message, tag: tag, data: data);
  }

  /// Log an error message
  void error(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    _log(LogLevel.error, message, tag: tag, data: error, stackTrace: stackTrace);
  }

  /// Internal log method
  void _log(
    LogLevel level,
    String message, {
    String? tag,
    dynamic data,
    StackTrace? stackTrace,
  }) {
    if (!_isEnabled) return;

    final timestamp = DateTime.now().toIso8601String();
    final levelStr = level.name.toUpperCase().padRight(7);
    final tagStr = tag != null ? '[$tag] ' : '';
    
    String logMessage = '$timestamp | $levelStr | $tagStr$message';
    
    if (data != null) {
      logMessage += '\n  Data: $data';
    }
    
    if (stackTrace != null) {
      logMessage += '\n  StackTrace:\n${stackTrace.toString()}';
    }

    // Print to console with color coding (in debug mode)
    switch (level) {
      case LogLevel.debug:
        debugPrint('🔍 $logMessage');
        break;
      case LogLevel.info:
        debugPrint('ℹ️  $logMessage');
        break;
      case LogLevel.warning:
        debugPrint('⚠️  $logMessage');
        break;
      case LogLevel.error:
        debugPrint('❌ $logMessage');
        break;
    }

  }

  /// Log a method entry
  void methodEntry(String className, String methodName, {Map<String, dynamic>? params}) {
    debug('→ $className.$methodName(${params?.toString() ?? ''})', tag: 'METHOD');
  }

  /// Log a method exit
  void methodExit(String className, String methodName, {dynamic result}) {
    debug('← $className.$methodName returned: $result', tag: 'METHOD');
  }
}
