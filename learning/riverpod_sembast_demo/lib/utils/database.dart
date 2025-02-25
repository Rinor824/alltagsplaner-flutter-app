import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sembast/sembast_io.dart';
import 'package:sembast_web/sembast_web.dart';

part 'database.g.dart';

class SembastStores {
  static const String _courses = 'courses';
  static const String _students = 'students';
  static const String _studentCourses = 'studentCourses';

  static StoreRef<int, Map<String, Object?>> courses =
      intMapStoreFactory.store(_courses);
  static StoreRef<int, Map<String, Object?>> students =
      intMapStoreFactory.store(_students);
  static StoreRef<int, Map<String, Object?>> studentCourses = intMapStoreFactory
      .store(_studentCourses); // The join table (many-to-many)
}

@Riverpod(keepAlive: true)
Future<Database> sembastDatabase(SembastDatabaseRef ref) async {
  DatabaseFactory dbFactory;
  String dbPath;
  if (kIsWeb) {
    dbFactory = databaseFactoryWeb;
    dbPath = 'sembast.db';
  } else {
    dbFactory = databaseFactoryIo;
    final dir = await getApplicationDocumentsDirectory();
    dbPath = join(dir.path, 'sembast.db');
  }
  final db = await dbFactory.openDatabase(dbPath);
  await createInitialData(db);
  return db;
}

Future<void> createInitialData(Database db) async {
  final courseStore = SembastStores.courses;
  if (await courseStore.count(db) == 0) {
    await courseStore.addAll(db, [
      {'id': 1, 'name': 'HCI', 'description': 'Human Computer Interaction'},
      {'id': 2, 'name': 'DB', 'description': 'Database'},
      {'id': 3, 'name': 'SE', 'description': 'Software Engineering'},
    ]);
  } else {
    // Clear both stores
    // await courseStore.delete(db);
    // await SembastStores.students.delete(db);
  }
}
