import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'student_course.dart';

part 'student_with_courses.freezed.dart';
part 'student_with_courses.g.dart';



@freezed
class StudentWithCourses with _$StudentWithCourses {
  const factory StudentWithCourses({
    required int id,
    required String name,
    @Default([]) List<StudentCourse> courses,
  }) = _StudentWithCourses;

  factory StudentWithCourses.fromJson(Map<String, Object?> json) =>
      _$StudentWithCoursesFromJson(json);
}
