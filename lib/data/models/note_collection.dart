import 'package:isar/isar.dart';
import 'folder_collection.dart';
import 'tag_collection.dart';

part 'note_collection.g.dart';

@collection
class NoteCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index(type: IndexType.value)
  late String title;
  
  late String content;
  
  @Index()
  late DateTime createdAt;
  
  late DateTime updatedAt;
  
  final folder = IsarLink<FolderCollection>();
  final tags = IsarLinks<TagCollection>();

  bool isFavorite = false;
  bool isArchived = false;
  bool isTrash = false;
}
