import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'dart:convert';
import '../../data/models/app_item.dart';
import '../services/logger_service.dart';
import '../error/exceptions.dart';

/// Export/Import Service for data backup and restore
class ExportImportService {
  static final ExportImportService _instance = ExportImportService._internal();
  final _logger = LoggerService();

  factory ExportImportService() {
    return _instance;
  }

  ExportImportService._internal();

  /// Export apps to JSON file
  Future<File> exportToJson(List<AppItem> apps) async {
    _logger.info('Starting export of ${apps.length} apps', tag: 'EXPORT');
    
    try {
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().toIso8601String().replaceAll(':', '-');
      final filePath = '${directory.path}/onegate_backup_$timestamp.json';
      
      final data = {
        'version': '1.0.0',
        'exportedAt': DateTime.now().toIso8601String(),
        'appCount': apps.length,
        'apps': apps.map((app) => app.toJson()).toList(),
      };
      
      final jsonString = const JsonEncoder.withIndent('  ').convert(data);
      final file = File(filePath);
      await file.writeAsString(jsonString);
      
      _logger.info('Export successful: $filePath', tag: 'EXPORT');
      return file;
    } catch (e, stack) {
      _logger.error('Export failed', error: e, stackTrace: stack, tag: 'EXPORT');
      throw ImportExportException('Dışa aktarma başarısız oldu', originalError: e);
    }
  }

  /// Import apps from JSON file
  Future<List<AppItem>> importFromJson(String filePath) async {
    _logger.info('Starting import from: $filePath', tag: 'IMPORT');
    
    try {
      final file = File(filePath);
      
      if (!await file.exists()) {
        throw ImportExportException('Dosya bulunamadı');
      }
      
      final jsonString = await file.readAsString();
      final data = jsonDecode(jsonString) as Map<String, dynamic>;
      
      // Version check
      final version = data['version'] as String?;
      if (version == null) {
        throw ImportExportException('Geçersiz dosya formatı: version yok');
      }
      
      // Parse apps
      final appsJson = data['apps'] as List<dynamic>?;
      if (appsJson == null) {
        throw ImportExportException('Geçersiz dosya formatı: apps yok');
      }
      
      final apps = appsJson
          .map((json) => AppItem.fromJson(json as Map<String, dynamic>))
          .toList();
      
      _logger.info('Import successful: ${apps.length} apps', tag: 'IMPORT');
      return apps;
    } catch (e, stack) {
      _logger.error('Import failed', error: e, stackTrace: stack, tag: 'IMPORT');
      if (e is ImportExportException) {
        rethrow;
      }
      throw ImportExportException('İçe aktarma başarısız oldu', originalError: e);
    }
  }

  /// Get export/import file path
  Future<String> getExportDirectory() async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  /// Validate backup file
  Future<bool> validateBackupFile(String filePath) async {
    try {
      final file = File(filePath);
      
      if (!await file.exists()) {
        return false;
      }
      
      final jsonString = await file.readAsString();
      final data = jsonDecode(jsonString) as Map<String, dynamic>;
      
      // Check required fields
      if (!data.containsKey('version') ||
          !data.containsKey('apps') ||
          data['apps'] is! List) {
        return false;
      }
      
      return true;
    } catch (e) {
      _logger.warning('Backup file validation failed', tag: 'IMPORT');
      return false;
    }
  }

  /// Get backup file info
  Future<Map<String, dynamic>?> getBackupInfo(String filePath) async {
    try {
      final file = File(filePath);
      
      if (!await file.exists()) {
        return null;
      }
      
      final jsonString = await file.readAsString();
      final data = jsonDecode(jsonString) as Map<String, dynamic>;
      
      return {
        'version': data['version'],
        'exportedAt': data['exportedAt'],
        'appCount': data['appCount'],
      };
    } catch (e) {
      _logger.warning('Could not read backup info', tag: 'IMPORT');
      return null;
    }
  }
}
