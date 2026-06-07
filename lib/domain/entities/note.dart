import 'tag.dart';
import 'folder.dart';

class Note {
  final String id;
  final String title;
  final String content; // Stored as Quill Delta JSON
  final DateTime createdAt;
  final DateTime updatedAt;
  final Folder? folder;
  final List<Tag> tags;
  final bool isFavorite;
  final bool isArchived;
  final bool isTrash;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    this.folder,
    this.tags = const [],
    this.isFavorite = false,
    this.isArchived = false,
    this.isTrash = false,
  });

  Note copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    Folder? folder,
    List<Tag>? tags,
    bool? isFavorite,
    bool? isArchived,
    bool? isTrash,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      folder: folder ?? this.folder,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
      isArchived: isArchived ?? this.isArchived,
      isTrash: isTrash ?? this.isTrash,
    );
  }
}
