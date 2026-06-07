import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'notes_controller.dart';
import 'note_editor_screen.dart';
import '../search/search_screen.dart';
import '../settings/settings_screen.dart';
import '../../core/widgets/app_card.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Register controller
    final controller = Get.put(NotesController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Notes', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Obx(() => IconButton(
            icon: Icon(controller.isGridView.value ? Icons.view_list_rounded : Icons.grid_view_rounded),
            onPressed: controller.toggleViewMode,
          )),
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () {
              Get.to(() => const SearchScreen());
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () {
              Get.to(() => const SettingsScreen());
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.notes.isEmpty) {
          return const Center(child: Text('No notes yet. Create one!'));
        }

        return RefreshIndicator(
          onRefresh: () async {
            // Local-first refresh stub
            await Future.delayed(const Duration(milliseconds: 500));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: controller.isGridView.value
                ? _buildGridView(controller)
                : _buildListView(controller),
          ),
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.to(() => const NoteEditorScreen());
        },
        icon: const Icon(Icons.add_rounded),
        label: const Text('New Note'),
      ),
    );
  }

  Widget _buildGridView(NotesController controller) {
    return MasonryGridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      itemCount: controller.notes.length,
      itemBuilder: (context, index) {
        final note = controller.notes[index];
        return _NoteCard(note: note);
      },
    );
  }

  Widget _buildListView(NotesController controller) {
    return ListView.separated(
      itemCount: controller.notes.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final note = controller.notes[index];
        return _NoteCard(note: note, isList: true);
      },
    );
  }
}

class _NoteCard extends StatelessWidget {
  final dynamic note;
  final bool isList;

  const _NoteCard({required this.note, this.isList = false});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () {
        Get.to(() => NoteEditorScreen(noteId: note.id));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (note.title.isNotEmpty)
            Text(
              note.title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              maxLines: isList ? 1 : 3,
              overflow: TextOverflow.ellipsis,
            ),
          if (note.title.isNotEmpty) const SizedBox(height: 8),
          Text(
            note.content.length > 100 ? '${note.content.substring(0, 100)}...' : note.content,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
              fontSize: 14,
            ),
            maxLines: isList ? 2 : 8,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
