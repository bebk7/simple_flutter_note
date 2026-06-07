import 'package:get/get.dart';
import '../../domain/entities/note.dart';
import '../../data/repositories/note_repository_impl.dart';

class NotesController extends GetxController {
  final NoteRepositoryImpl _noteRepository = Get.find<NoteRepositoryImpl>();

  final RxList<Note> notes = <Note>[].obs;
  final RxBool isLoading = true.obs;
  final RxBool isGridView = true.obs;

  @override
  void onInit() {
    super.onInit();
    _watchNotes();
  }

  void _watchNotes() {
    _noteRepository.watchNotes().listen((noteList) {
      notes.value = noteList;
      isLoading.value = false;
    }, onError: (err) {
      isLoading.value = false;
      // Handle error
    });
  }

  void toggleViewMode() {
    isGridView.value = !isGridView.value;
  }

  Future<void> deleteNote(String id) async {
    await _noteRepository.deleteNote(id);
  }
}
