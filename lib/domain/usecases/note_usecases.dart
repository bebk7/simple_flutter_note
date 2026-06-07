import '../entities/note.dart';
import '../repositories/note_repository.dart';

class GetNotesUseCase {
  final INoteRepository repository;
  GetNotesUseCase(this.repository);

  Stream<List<Note>> execute() {
    return repository.watchNotes();
  }
}

class SaveNoteUseCase {
  final INoteRepository repository;
  SaveNoteUseCase(this.repository);

  Future<void> execute(Note note) async {
    await repository.saveNote(note);
  }
}

class DeleteNoteUseCase {
  final INoteRepository repository;
  DeleteNoteUseCase(this.repository);

  Future<void> execute(String id) async {
    await repository.deleteNote(id);
  }
}

class SearchNotesUseCase {
  final INoteRepository repository;
  SearchNotesUseCase(this.repository);

  Future<List<Note>> execute(String query) async {
    return repository.searchNotes(query);
  }
}
