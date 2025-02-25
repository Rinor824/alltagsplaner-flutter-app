// add isStudentEnrolled to class
import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_course.freezed.dart';
part 'student_course.g.dart';

@freezed
class StudentCourse with _$StudentCourse {
  const factory StudentCourse({
    required int id,
    required String name,
    required bool isStudentEnrolled,
  }) = _StudentCourse;

  factory StudentCourse.fromJson(Map<String, Object?> json) =>
      _$StudentCourseFromJson(json);
}
