import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'student.freezed.dart';
part 'student.g.dart';

@freezed
class Student with _$Student {
  const factory Student({
    required String name,
    int? id,
    @Default([]) List<int> courseIds,
  }) = _Student;

  factory Student.fromJson(Map<String, Object?> json) =>
      _$StudentFromJson(json);
}

extension JsonWithoutId on Student {
  Map<String, dynamic> toJsonWithoutId() {
    final map = toJson()..remove('id');
    return map;
  }
}
