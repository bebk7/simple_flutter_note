import 'package:isar/isar.dart';

part 'folder_collection.g.dart';

@collection
class FolderCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  late String name;
  late DateTime createdAt;
}
