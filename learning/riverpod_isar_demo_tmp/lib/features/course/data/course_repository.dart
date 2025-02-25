import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_isar_demo/utils/dto.dart';

import '../../../utils/database.dart';
import '../../student/domain/student.dart';
import '../domain/course.dart';
import '../domain/course_with_students.dart';

part 'course_repository.g.dart';

class CourseRepository {
  CourseRepository(Isar database) {
    _database = database;
  }
  late final Isar _database;

  Future<List<Course>> getCourses() async {
    final dtoCourses = await _database.dtoCourses.where().findAll();
    return dtoCourses.map((DtoCourse dtoCourse) {
      return Course(
        name: dtoCourse.name,
        id: dtoCourse.id,
        description: dtoCourse.description,
      );
    }).toList();
  }

  Future<CourseWithStudents> getCourseByIdWithStudents(int id) async {
    final DtoCourse? dtoCourse = await _database.dtoCourses.get(id);
    if (dtoCourse == null) {
      throw Exception('course with given id does not exist');
    }
    return CourseWithStudents(
      id: dtoCourse.id,
      name: dtoCourse.name,
      students: dtoCourse.students.map((dtoStudent) {
        return Student(
          name: dtoStudent.name,
          id: dtoStudent.id,
        );
      }).toList(),
    );
  }
}

@riverpod
Future<CourseRepository> courseRepository(CourseRepositoryRef ref) async {
  final db = await ref.read(isarDatabaseProvider.future);
  return CourseRepository(db);
}

@riverpod
Future<List<Course>> fetchCourses(FetchCoursesRef ref) async {
  final db = await ref.read(courseRepositoryProvider.future);
  return db.getCourses();
}

@riverpod
Future<CourseWithStudents> fetchCourseWithStudents(
  FetchCourseWithStudentsRef ref,
  int courseId,
) async {
  final db = await ref.read(courseRepositoryProvider.future);
  return db.getCourseByIdWithStudents(courseId);
}
