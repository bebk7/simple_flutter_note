import '../../domain/entities/note.dart';
import '../../domain/entities/folder.dart';
import '../../domain/entities/tag.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/isar_local_data_source.dart';
import '../models/note_collection.dart';
import '../models/folder_collection.dart';
import '../models/tag_collection.dart';

class NoteRepositoryImpl implements INoteRepository {
  final IsarLocalDataSource dataSource;

  NoteRepositoryImpl(this.dataSource);

  @override
  Future<void> deleteNote(String id) async {
    await dataSource.deleteNote(id);
  }

  @override
  Future<Note?> getNoteById(String id) async {
    final noteCol = await dataSource.getNoteById(id);
    if (noteCol == null) return null;
    return _mapToEntity(noteCol);
  }

  @override
  Future<List<Note>> getNotes() async {
    final notes = await dataSource.getNotes();
    return notes.map(_mapToEntity).toList();
  }

  @override
  Future<void> saveNote(Note note) async {
    final noteCol = NoteCollection()
      ..uuid = note.id
      ..title = note.title
      ..content = note.content
      ..createdAt = note.createdAt
      ..updatedAt = note.updatedAt
      ..isFavorite = note.isFavorite
      ..isArchived = note.isArchived
      ..isTrash = note.isTrash;

    if (note.folder != null) {
      final folderCol = FolderCollection()
        ..uuid = note.folder!.id
        ..name = note.folder!.name
        ..createdAt = note.folder!.createdAt;
      noteCol.folder.value = folderCol;
    }

    noteCol.tags.addAll(note.tags.map((t) => TagCollection()
      ..uuid = t.id
      ..name = t.name
      ..colorCode = t.colorCode));

    await dataSource.saveNote(noteCol);
  }

  @override
  Future<List<Note>> searchNotes(String query) async {
    final notes = await dataSource.searchNotes(query);
    return notes.map(_mapToEntity).toList();
  }

  @override
  Stream<List<Note>> watchNotes() {
    return dataSource.watchNotes().map((list) => list.map(_mapToEntity).toList());
  }

  Note _mapToEntity(NoteCollection col) {
    return Note(
      id: col.uuid,
      title: col.title,
      content: col.content,
      createdAt: col.createdAt,
      updatedAt: col.updatedAt,
      isFavorite: col.isFavorite,
      isArchived: col.isArchived,
      isTrash: col.isTrash,
      folder: col.folder.value != null ? Folder(
        id: col.folder.value!.uuid,
        name: col.folder.value!.name,
        createdAt: col.folder.value!.createdAt,
      ) : null,
      tags: col.tags.map((t) => Tag(
        id: t.uuid,
        name: t.name,
        colorCode: t.colorCode,
      )).toList(),
    );
  }
}
