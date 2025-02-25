import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_supabase_demo/features/student/domain/student_with_courses.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../domain/student.dart';
import '../domain/student_course.dart';
part 'student_repository.g.dart';

/// Repository for student data.
/// Defines CRUD operations for student data.
/// Details see https://supabase.com/docs/reference/dart/
class StudentRepository {
  StudentRepository(SupabaseClient database) {
    _queryBuilder = database.from(_tableName);
    _database = database;
  }
  static const String _tableName = 'student';
  late final SupabaseQueryBuilder _queryBuilder;
  late final SupabaseClient _database;

  // Remove the id field from the student object to trigger autoincrement
  // in the database.
  Future<Student> createStudent(Student student) => _queryBuilder
      .insert(student.toJsonWithoutId())
      .select()
      .then((data) => Student.fromJson(data.first));

  Future<List<Student>> readStudents() => _queryBuilder.select().then(
        (data) => data.map(Student.fromJson).toList(),
      );

  // Future<StudentWithCourses> getStudentWithEnrolledCoursesById(int id) =>
  //   _queryBuilder
  //       .select('id, name, course(id, name, description)')
  //       .eq('id', id)
  //     .then((data) => StudentWithCourses.fromJson(data.first));

  Future<Student> getStudentById(int id) => _queryBuilder
      .select()
      .eq('id', id)
      .then((data) => Student.fromJson(data.first));

  // returns a student with all courses and each course has a field is
  // bool isStudentEnrolled
  Future<StudentWithCourses> getStudentByIdWithCourses(int studentId) async {
    final student = await getStudentById(studentId);
    final List<StudentCourse> courses = await _database
        .from('course')
        .select('id, name, student(id, name)')
        .then(
          (data) => data.map(
            (Map<String, dynamic> row) {
              return StudentCourse(
                id: row['id'] as int,
                name: row['name'] as String,
                isStudentEnrolled:
                    (row['student'] as List).any((s) => s['id'] == studentId),
              );
            },
          ).toList(),
        );
    return StudentWithCourses(
      id: student.id!,
      name: student.name,
      courses: courses,
    );
  }

  Future<Student> updateStudent(Student student) => _queryBuilder
      .update(student.toJson())
      .eq('id', student.id!)
      .select()
      .then((data) => Student.fromJson(data.first));

  Future<void> enrollStudent(int studentId, int courseId) =>
      _database.from('student_course').upsert({
        'student_id': studentId,
        'course_id': courseId,
      });

  Future<void> deleteStudent(int id) => _queryBuilder.delete().eq('id', id);
}

@riverpod
StudentRepository studentRepository(StudentRepositoryRef ref) =>
    StudentRepository(Supabase.instance.client);

@riverpod
Future<List<Student>> fetchStudents(FetchStudentsRef ref) async {
  final repo = ref.read(studentRepositoryProvider);
  return repo.readStudents();
}

@riverpod
Future<Student> fetchStudentById(FetchStudentByIdRef ref, int id) async {
  final repo = ref.read(studentRepositoryProvider);
  return repo.getStudentById(id);
}

@riverpod
Future<StudentWithCourses> fetchStudentWithCoursesById(
  FetchStudentWithCoursesByIdRef ref,
  int id,
) async {
  final repo = ref.read(studentRepositoryProvider);
  return repo.getStudentByIdWithCourses(id);
}
