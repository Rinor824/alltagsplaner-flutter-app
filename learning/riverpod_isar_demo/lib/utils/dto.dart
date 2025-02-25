import 'package:isar/isar.dart';

part 'dto.g.dart';

// for further annotation see https://isar-community.dev/schema.html#anatomy-of-a-collection
// for different type of relations see
// https://isar.dev/links.html#isarlinks

@collection
class DtoStudent {
  DtoStudent({
    required this.name,
  });
  Id id = Isar.autoIncrement;
  late String name;
  final courses = IsarLinks<DtoCourse>();
}

@collection
class DtoCourse {
  DtoCourse({
    required this.name,
  });
  Id id = Isar.autoIncrement;
  late String name;
  String? description;

  @Backlink(to: 'courses')
  final students = IsarLinks<DtoStudent>();
}
