import '../entities/folder.dart';

abstract class IFolderRepository {
  Future<List<Folder>> getFolders();
  Future<void> saveFolder(Folder folder);
  Future<void> deleteFolder(String id);
  Stream<List<Folder>> watchFolders();
}
