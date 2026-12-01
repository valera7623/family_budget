class BackupFile {
  const BackupFile({required this.name, required this.createdAt});

  final String name;
  final DateTime createdAt;
}

abstract class BackupStore {
  Future<BackupFile> save(String json, {DateTime? now});

  Future<List<BackupFile>> list();

  Future<String> read(String name);

  Future<void> delete(String name);
}

class BackupStoreException implements Exception {
  const BackupStoreException(this.message);

  final String message;

  @override
  String toString() => message;
}
