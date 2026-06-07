import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/note_collection.dart';
import '../models/folder_collection.dart';
import '../models/tag_collection.dart';

class IsarLocalDataSource {
  late Isar _isar;

  Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      [NoteCollectionSchema, FolderCollectionSchema, TagCollectionSchema],
      directory: dir.path,
    );
  }

  // --- Notes ---
  Future<List<NoteCollection>> getNotes() async {
    return await _isar.noteCollections.where().findAll();
  }

  Future<NoteCollection?> getNoteById(String uuid) async {
    return await _isar.noteCollections.where().uuidEqualTo(uuid).findFirst();
  }

  Future<void> saveNote(NoteCollection note) async {
    await _isar.writeTxn(() async {
      await _isar.noteCollections.putByIndex('uuid', note);
      await note.folder.save();
      await note.tags.save();
    });
  }

  Future<void> deleteNote(String uuid) async {
    await _isar.writeTxn(() async {
      await _isar.noteCollections.where().uuidEqualTo(uuid).deleteAll();
    });
  }

  Future<List<NoteCollection>> searchNotes(String query) async {
    return await _isar.noteCollections
        .filter()
        .titleContains(query, caseSensitive: false)
        .or()
        .contentContains(query, caseSensitive: false)
        .findAll();
  }

  Stream<List<NoteCollection>> watchNotes() {
    return _isar.noteCollections.where().watch(fireImmediately: true);
  }

  // --- Folders ---
  Future<List<FolderCollection>> getFolders() async {
    return await _isar.folderCollections.where().findAll();
  }

  Future<void> saveFolder(FolderCollection folder) async {
    await _isar.writeTxn(() async {
      await _isar.folderCollections.putByIndex('uuid', folder);
    });
  }

  Future<void> deleteFolder(String uuid) async {
    await _isar.writeTxn(() async {
      await _isar.folderCollections.where().uuidEqualTo(uuid).deleteAll();
    });
  }

  Stream<List<FolderCollection>> watchFolders() {
    return _isar.folderCollections.where().watch(fireImmediately: true);
  }
}
