import '../../domain/entities/folder.dart';
import '../../domain/repositories/folder_repository.dart';
import '../datasources/isar_local_data_source.dart';
import '../models/folder_collection.dart';

class FolderRepositoryImpl implements IFolderRepository {
  final IsarLocalDataSource dataSource;

  FolderRepositoryImpl(this.dataSource);

  @override
  Future<void> deleteFolder(String id) async {
    await dataSource.deleteFolder(id);
  }

  @override
  Future<List<Folder>> getFolders() async {
    final folders = await dataSource.getFolders();
    return folders.map(_mapToEntity).toList();
  }

  @override
  Future<void> saveFolder(Folder folder) async {
    final folderCol = FolderCollection()
      ..uuid = folder.id
      ..name = folder.name
      ..createdAt = folder.createdAt;
    await dataSource.saveFolder(folderCol);
  }

  @override
  Stream<List<Folder>> watchFolders() {
    return dataSource.watchFolders().map((list) => list.map(_mapToEntity).toList());
  }

  Folder _mapToEntity(FolderCollection col) {
    return Folder(
      id: col.uuid,
      name: col.name,
      createdAt: col.createdAt,
    );
  }
}
