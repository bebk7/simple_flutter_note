import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:uuid/uuid.dart';
import '../../domain/entities/note.dart';
import '../../data/repositories/note_repository_impl.dart';

class NoteEditorController extends GetxController {
  final NoteRepositoryImpl _noteRepository = Get.find<NoteRepositoryImpl>();
  final String? existingNoteId;
  
  quill.QuillController? quillController;
  final titleController = TextEditingController();

  Note? _existingNote;

  NoteEditorController({this.existingNoteId});

  @override
  void onInit() {
    super.onInit();
    _initEditor();
  }

  Future<void> _initEditor() async {
    if (existingNoteId != null) {
      _existingNote = await _noteRepository.getNoteById(existingNoteId!);
      if (_existingNote != null) {
        titleController.text = _existingNote!.title;
        try {
          final doc = quill.Document.fromJson(jsonDecode(_existingNote!.content));
          quillController = quill.QuillController(
            document: doc,
            selection: const TextSelection.collapsed(offset: 0),
          );
        } catch (e) {
          quillController = quill.QuillController.basic();
        }
      } else {
        quillController = quill.QuillController.basic();
      }
    } else {
      quillController = quill.QuillController.basic();
    }
    update();
  }

  Future<void> saveNote() async {
    if (quillController == null) return;
    final title = titleController.text.trim();
    final content = jsonEncode(quillController!.document.toDelta().toJson());

    final note = Note(
      id: _existingNote?.id ?? const Uuid().v4(),
      title: title,
      content: content,
      createdAt: _existingNote?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
      folder: _existingNote?.folder,
      tags: _existingNote?.tags ?? [],
      isFavorite: _existingNote?.isFavorite ?? false,
      isArchived: _existingNote?.isArchived ?? false,
      isTrash: _existingNote?.isTrash ?? false,
    );

    await _noteRepository.saveNote(note);
    Get.back();
  }
}

class NoteEditorScreen extends StatelessWidget {
  final String? noteId;

  const NoteEditorScreen({super.key, this.noteId});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NoteEditorController>(
      init: NoteEditorController(existingNoteId: noteId),
      builder: (controller) {
        if (controller.quillController == null) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                icon: const Icon(Icons.check_rounded),
                onPressed: controller.saveNote,
              ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                child: TextField(
                  controller: controller.titleController,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  decoration: const InputDecoration(
                    hintText: 'Title',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: quill.QuillEditor.basic(
                    controller: controller.quillController!,
                  ),
                ),
              ),
              quill.QuillSimpleToolbar(
                controller: controller.quillController!,
              ),
            ],
          ),
        );
      },
    );
  }
}
