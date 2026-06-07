import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/note.dart';
import '../../data/repositories/note_repository_impl.dart';
import '../notes/note_editor_screen.dart';

class SearchController extends GetxController {
  final NoteRepositoryImpl _noteRepository = Get.find<NoteRepositoryImpl>();

  final RxString query = ''.obs;
  final RxList<Note> results = <Note>[].obs;
  final RxBool isLoading = false.obs;

  Worker? _debounceWorker;

  @override
  void onInit() {
    super.onInit();
    _debounceWorker = debounce(query, _performSearch, time: const Duration(milliseconds: 300));
  }

  @override
  void onClose() {
    _debounceWorker?.dispose();
    super.onClose();
  }

  void onQueryChanged(String val) {
    query.value = val;
  }

  Future<void> _performSearch(String q) async {
    if (q.trim().isEmpty) {
      results.clear();
      return;
    }
    isLoading.value = true;
    results.value = await _noteRepository.searchNotes(q.trim());
    isLoading.value = false;
  }
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SearchController());

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search notes...',
            border: InputBorder.none,
          ),
          onChanged: controller.onQueryChanged,
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.query.value.trim().isEmpty) {
          return const Center(child: Text('Start typing to search'));
        }

        if (controller.results.isEmpty) {
          return const Center(child: Text('No results found'));
        }

        return ListView.builder(
          itemCount: controller.results.length,
          itemBuilder: (context, index) {
            final note = controller.results[index];
            return ListTile(
              title: Text(note.title.isNotEmpty ? note.title : 'Untitled'),
              subtitle: Text(
                note.content,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                Get.to(() => NoteEditorScreen(noteId: note.id));
              },
            );
          },
        );
      }),
    );
  }
}
