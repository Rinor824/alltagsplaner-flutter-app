import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'dto.dart';
part 'database.g.dart';

@Riverpod(keepAlive: true)
Future<Isar> isarDatabase(IsarDatabaseRef ref) async {
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open(
    [DtoStudentSchema, DtoCourseSchema],
    directory: dir.path,
  );
  // add one course, as I do not provide an ui to create courses
  if (isar.dtoCourses.countSync() == 0) {  
    await isar.writeTxn(() async {
      await isar.dtoCourses.put(DtoCourse(name: 'HCI')); 
      await isar.dtoCourses.put(DtoCourse(name: 'DB'));
      await isar.dtoCourses.put(DtoCourse(name: 'SE'));
    });
  }
  return isar;
}
