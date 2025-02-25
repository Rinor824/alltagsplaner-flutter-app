import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_sembast_demo/features/course/domain/course.dart';
import 'package:riverpod_sembast_demo/utils/database.dart';
import 'package:sembast/sembast.dart';

import '../domain/student.dart';
import '../domain/student_course.dart';
import '../domain/student_with_courses.dart';

part 'student_repository.g.dart';

class StudentRepository {
  StudentRepository(Database sembastDatabase) {
    _sembastDatabase = sembastDatabase;
  }
  late final Database _sembastDatabase;

  Future<Student> createStudent(Student student) async {
    final dtoStudent2 = student.toJsonWithoutId();
    final id = await SembastStores.students.add(_sembastDatabase, dtoStudent2);
    return student.copyWith(id: id);
  }

  Future<List<Student>> readStudents() async {
    final dtoStudents2 = await SembastStores.students.find(_sembastDatabase);
    return dtoStudents2.map((snapshot) {
      return Student.fromJson(snapshot.value).copyWith(id: snapshot.key);
    }).toList();
  }

  Future<Student> getStudentById(int id) async {
    final snapshot =
        await SembastStores.students.record(id).get(_sembastDatabase);
    if (snapshot == null) {
      throw Exception('student with this id does not exist');
    }
    return Student.fromJson(snapshot).copyWith(id: id);
  }

  Future<StudentWithCourses> getStudentByIdWithCourses(int id) async {
    final snapshot =
        await SembastStores.students.record(id).get(_sembastDatabase);
    if (snapshot == null) {
      throw Exception('student with this id does not exist');
    }
    final student = Student.fromJson(snapshot).copyWith(id: id);
    final allCourses = await SembastStores.courses.find(_sembastDatabase).then(
          (value) => value
              .map((e) => Course.fromJson(e.value).copyWith(id: e.key))
              .toList(),
        );
    final List<StudentCourse> courses = allCourses.map((course) {
      return StudentCourse(
        id: course.id!,
        name: course.name,
        isStudentEnrolled: student.courseIds.contains(course.id),
      );
    }).toList();

    return StudentWithCourses(
      id: student.id!,
      name: student.name,
      courses: courses,
    );
  }

  Future<Student> updateStudent(Student student) async {
    if (student.id == null) {
      throw Exception('can not edit student without id');
    }
    final dtoStudent2 = student.toJson();
    await SembastStores.students
        .record(student.id!)
        .put(_sembastDatabase, dtoStudent2);
    return student;
  }

  Future<void> enrollStudent(int studentId, int courseId) async {
    final student = await getStudentById(studentId);
    final courseSnapshot =
        await SembastStores.courses.record(courseId).get(_sembastDatabase);
    if (courseSnapshot == null) {
      throw Exception('course with this id does not exist');
    }
    final course = Course.fromJson(courseSnapshot).copyWith(id: courseId);

    if (!student.courseIds.contains(courseId)) {
      // Add the course id to the student's courseIds
      final updatedStudent = student.copyWith(
        courseIds: [...student.courseIds, courseId],
      );
      await updateStudent(updatedStudent);
    }
    if (!course.studentIds.contains(studentId)) {
      // Add the student id to the course's studentIds
      final updatedCourse = course.copyWith(
        studentIds: [...course.studentIds, studentId],
      );
      await SembastStores.courses
          .record(courseId)
          .put(_sembastDatabase, updatedCourse.toJson());
    }
  }

  Future<void> unenrollStudent(int studentId, int courseId) async {
    final student = await getStudentById(studentId);
    final courseSnapshot =
        await SembastStores.courses.record(courseId).get(_sembastDatabase);
    if (courseSnapshot == null) {
      throw Exception('course with this id does not exist');
    }
    final course = Course.fromJson(courseSnapshot).copyWith(id: courseId);

    if (student.courseIds.contains(courseId)) {
      // Remove the course id from the student's courseIds
      final updatedStudent = student.copyWith(
        courseIds: student.courseIds.where((e) => e != courseId).toList(),
      );
      await updateStudent(updatedStudent);
    }
    if (course.studentIds.contains(studentId)) {
      // Remove the student id from the course's studentIds
      final updatedCourse = course.copyWith(
        studentIds: course.studentIds.where((e) => e != studentId).toList(),
      );
      await SembastStores.courses
          .record(courseId)
          .put(_sembastDatabase, updatedCourse.toJson());
    }
  }

  Future<void> deleteStudent(int id) async {
    await SembastStores.students.record(id).delete(_sembastDatabase);
    // unenroll the student from all courses
    final allCourses = await SembastStores.courses.find(_sembastDatabase).then(
          (value) => value
              .map((e) => Course.fromJson(e.value).copyWith(id: e.key))
              .toList(),
        );
    for (final course in allCourses) {
      if (course.studentIds.contains(id)) {
        final updatedCourse = course.copyWith(
          studentIds: course.studentIds.where((e) => e != id).toList(),
        );
        await SembastStores.courses
            .record(course.id!)
            .put(_sembastDatabase, updatedCourse.toJson());
      }
    }
  }
}

@riverpod
Future<StudentRepository> studentRepository(StudentRepositoryRef ref) async {
  final sembastDb = await ref.read(sembastDatabaseProvider.future);
  return StudentRepository(sembastDb);
}

@riverpod
Future<List<Student>> fetchStudents(FetchStudentsRef ref) async {
  final repo = await ref.read(studentRepositoryProvider.future);
  return repo.readStudents();
}

@riverpod
Future<Student> fetchStudentById(FetchStudentByIdRef ref, int id) async {
  final repo = await ref.read(studentRepositoryProvider.future);
  return repo.getStudentById(id);
}
