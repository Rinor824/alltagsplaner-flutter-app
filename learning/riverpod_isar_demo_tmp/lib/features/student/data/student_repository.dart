import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_isar_demo/utils/database.dart';

import '../../../utils/dto.dart';
import '../domain/student.dart';
import '../domain/student_course.dart';
import '../domain/student_with_courses.dart';

part 'student_repository.g.dart';

class StudentRepository {
  StudentRepository(Isar database) {
    _database = database;
  }
  late final Isar _database;

  Future<Student> createStudent(Student student) async {
    final dtoStudent = DtoStudent(name: student.name);
    int id = -1;
    await _database.writeTxn(() async {
      id = await _database.dtoStudents.put(dtoStudent); // insert & update
    });
    return student.copyWith(id: id);
  }

  Future<List<Student>> readStudents() async {
    final dtoStudents = await _database.dtoStudents.where().findAll();
    return dtoStudents.map((DtoStudent dtoStudent) {
      return Student(
        name: dtoStudent.name,
        id: dtoStudent.id,
      );
    }).toList();
  }

  Future<Student> getStudentById(int id) async {
    final dtoStudent = await _database.dtoStudents.get(id);
    if (dtoStudent == null) {
      throw Exception('student with this id does not exist');
    }
    return Student(id: dtoStudent.id, name: dtoStudent.name);
  }

  Future<StudentWithCourses> getStudentByIdWithCourses(int id) async {
    final dtoStudent = await _database.dtoStudents.get(id);
    if (dtoStudent == null) {
      throw Exception('student with this id does not exist');
    }
    final List<DtoCourse> dtoCourse = 
      await _database.dtoCourses.where().findAll();
    final courses = dtoCourse.map((DtoCourse course) {
      return StudentCourse(
        id: course.id,
        name: course.name,
        isStudentEnrolled: course.students.any((student) => student.id == id),
      );
    }).toList();
    return StudentWithCourses(
      id: dtoStudent.id, 
      name: dtoStudent.name, 
      courses: courses,);
  }

  Future<Student> updateStudent(Student student) async {
    if (student.id == null) throw Exception('can not edit student without id');
    final dtoStudent = await _database.dtoStudents.get(student.id!);
    if (dtoStudent == null) {
      throw Exception('student with given id does not exist');
    }
    dtoStudent.name = student.name; //only field that may be changed
    await _database.writeTxn(() async {
      await _database.dtoStudents.put(dtoStudent); // insert & update
    });
    return student;
  }

  Future<void> enrollStudent(int studentId, int courseId) async {
    // Fetch the student and course objects
    final student = await _database.dtoStudents.get(studentId);
    final course = await _database.dtoCourses.get(courseId);

    // If the student or course doesn't exist, you can create new ones
    if (student == null || course == null) {
      throw Exception('student or course does not exist');
    }

    // Check if the course already exists in the student's courses list
    final existingCourse = student.courses.where((c) => c.id == course.id);
    if (existingCourse.isNotEmpty) {
      return; //nothing to do, already enrolled
    }

    final existingStudent = course.students.where((c) => c.id == student.id);
    if (existingStudent.isNotEmpty) {
      return; //nothing to do, already enrolled
    }

    student.courses.add(course);
    course.students.add(student);

    // Save the changes to the database
    await _database.writeTxn(() async {
      await student.courses.save();
      await course.students.save();
    });
  }

  Future<void> deleteStudent(int id) async {
    await _database.writeTxn(() async {
      await _database.dtoStudents.delete(id);
    });
  }
}

@riverpod
Future<StudentRepository> studentRepository(StudentRepositoryRef ref) async {
  final db = await ref.read(isarDatabaseProvider.future);
  return StudentRepository(db);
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
