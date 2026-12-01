import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'package:family_budget/features/settings/domain/backup_store.dart';

class FileBackupStore implements BackupStore {
  FileBackupStore({Future<Directory> Function()? directory}) : _directory = directory ?? getApplicationDocumentsDirectory;

  final Future<Directory> Function() _directory;

  static final _name = RegExp(r'^backup-(\d+)\.json$');

  @override
  Future<BackupFile> save(String json, {DateTime? now}) async {
    final createdAt = now ?? DateTime.now();
    final name = 'backup-${createdAt.millisecondsSinceEpoch}.json';
    final file = File('${(await _folder()).path}/$name');
    await file.writeAsString(json, flush: true);
    return BackupFile(name: name, createdAt: createdAt);
  }

  @override
  Future<List<BackupFile>> list() async {
    final folder = await _folder();
    final files = <BackupFile>[];
    await for (final entity in folder.list()) {
      if (entity is! File) continue;
      final name = entity.path.split(Platform.pathSeparator).last;
      final match = _name.firstMatch(name);
      if (match == null) continue;
      final millis = int.tryParse(match.group(1)!);
      if (millis == null) continue;
      files.add(BackupFile(name: name, createdAt: DateTime.fromMillisecondsSinceEpoch(millis)));
    }
    files.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return files;
  }

  @override
  Future<String> read(String name) async {
    _ensureName(name);
    final file = File('${(await _folder()).path}/$name');
    if (!await file.exists()) {
      throw const BackupStoreException('Копия не найдена');
    }
    return file.readAsString();
  }

  @override
  Future<void> delete(String name) async {
    _ensureName(name);
    final file = File('${(await _folder()).path}/$name');
    if (await file.exists()) await file.delete();
  }

  Future<Directory> _folder() async {
    final root = await _directory();
    final folder = Directory('${root.path}/backups');
    if (!await folder.exists()) await folder.create(recursive: true);
    return folder;
  }

  void _ensureName(String name) {
    if (_name.hasMatch(name)) return;
    throw const BackupStoreException('Копия не найдена');
  }
}
