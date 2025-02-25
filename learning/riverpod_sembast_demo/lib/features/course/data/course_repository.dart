import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sembast/sembast.dart';

import '../../../utils/database.dart';
import '../../student/domain/student.dart';
import '../domain/course.dart';
import '../domain/course_with_students.dart';

part 'course_repository.g.dart';

class CourseRepository {
  CourseRepository(Database sembastDatabase) {
    _sembastDatabase = sembastDatabase;
  }
  late final Database _sembastDatabase;

  Future<List<Course>> getCourses() async {
    final finder = Finder(sortOrders: [SortOrder('name')]);
    final dtoCourses2 =
        await SembastStores.courses.find(_sembastDatabase, finder: finder);
    return dtoCourses2.map((snapshot) {
      return Course.fromJson(snapshot.value).copyWith(id: snapshot.key);
    }).toList();
  }

  Future<CourseWithStudents> getCourseByIdWithStudents(int id) async {
    // Find the course by id
    final finderCourses = Finder(filter: Filter.byKey(id));
    final dbCourse = await SembastStores.courses
        .findFirst(_sembastDatabase, finder: finderCourses);
    if (dbCourse == null) {
      throw Exception('course with this id does not exist');
    }
    final course = Course.fromJson(dbCourse.value).copyWith(id: dbCourse.key);

    // Find all students, which are in couse.studentIds
    final finderStudents = Finder(
      filter: Filter.inList('id', course.studentIds),
    );
    final dbStudents = await SembastStores.students
        .find(_sembastDatabase, finder: finderStudents);
    final students = dbStudents.map((snapshot) {
      return Student.fromJson(snapshot.value).copyWith(id: snapshot.key);
    }).toList();
    return CourseWithStudents(
      id: course.id!,
      name: course.name,
      students: students,
    );
  }
}

@riverpod
Future<CourseRepository> courseRepository(CourseRepositoryRef ref) async {
  final sembastDb = await ref.read(sembastDatabaseProvider.future);
  return CourseRepository(sembastDb);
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
