import 'package:isar/isar.dart';

part 'tag_collection.g.dart';

@collection
class TagCollection {
  Id id = Isar.autoIncrement;
  
  @Index(unique: true, replace: true)
  late String uuid;
  
  late String name;
  int? colorCode;
}
