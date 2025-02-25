import 'package:freezed_annotation/freezed_annotation.dart';

import '../../student/domain/student.dart';

part 'course_with_students.freezed.dart';
part 'course_with_students.g.dart';

@freezed
class CourseWithStudents with _$CourseWithStudents {
  const factory CourseWithStudents({
    required int id,
    required String name,
    @JsonKey(name: 'student') required List<Student> students,
  }) = _CourseWithStudents;

  factory CourseWithStudents.fromJson(Map<String, Object?> json) =>
      _$CourseWithStudentsFromJson(json);
}
