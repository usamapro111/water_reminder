import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';
import 'database_service.dart';

class BackupFile {
  final String fileName;
  final String filePath;
  final DateTime modifiedDate;
  final int sizeBytes;

  BackupFile({
    required this.fileName,
    required this.filePath,
    required this.modifiedDate,
    required this.sizeBytes,
  });

  String get formattedSize {
    if (sizeBytes < 1024) return '$sizeBytes B';
    if (sizeBytes < 1024 * 1024) return '${(sizeBytes / 1024).toStringAsFixed(1)} KB';
    return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  String get formattedDate {
    return DateFormat('MMM dd, yyyy – hh:mm a').format(modifiedDate);
  }
}

class BackupService {
  final DatabaseService _db;

  BackupService(this._db);

  /// Returns the backup directory path, creating it if needed.
  Future<Directory> _getBackupDir() async {
    final appDir = await getApplicationDocumentsDirectory();
    final backupDir = Directory('${appDir.path}/WaterReminder');
    if (!await backupDir.exists()) {
      await backupDir.create(recursive: true);
    }
    return backupDir;
  }

  /// Creates a JSON backup file and returns its path.
  Future<String> createBackup() async {
    final data = _db.exportToJson();
    final jsonString = const JsonEncoder.withIndent('  ').convert(data);

    final backupDir = await _getBackupDir();
    final timestamp = DateFormat('yyyy-MM-dd_HH-mm-ss').format(DateTime.now());
    final fileName = 'water_reminder_backup_$timestamp.json';
    final file = File('${backupDir.path}/$fileName');

    await file.writeAsString(jsonString);
    return file.path;
  }

  /// Restores data from a backup JSON file.
  Future<void> restoreBackup(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) {
      throw Exception('Backup file not found');
    }

    final jsonString = await file.readAsString();
    final data = json.decode(jsonString) as Map<String, dynamic>;

    // Basic validation
    if (!data.containsKey('exportDate')) {
      throw Exception('Invalid backup file format');
    }

    await _db.importFromJson(data);
  }

  /// Lists all available backup files sorted by newest first.
  Future<List<BackupFile>> listBackups() async {
    final backupDir = await _getBackupDir();
    if (!await backupDir.exists()) return [];

    final files = await backupDir
        .list()
        .where((entity) =>
            entity is File && entity.path.endsWith('.json'))
        .cast<File>()
        .toList();

    final backups = <BackupFile>[];
    for (final file in files) {
      final stat = await file.stat();
      backups.add(BackupFile(
        fileName: file.uri.pathSegments.last,
        filePath: file.path,
        modifiedDate: stat.modified,
        sizeBytes: stat.size,
      ));
    }

    backups.sort((a, b) => b.modifiedDate.compareTo(a.modifiedDate));
    return backups;
  }

  /// Deletes a backup file.
  Future<void> deleteBackup(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
