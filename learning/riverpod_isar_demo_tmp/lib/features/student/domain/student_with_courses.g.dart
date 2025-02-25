// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_with_courses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentWithCoursesImpl _$$StudentWithCoursesImplFromJson(
        Map<String, dynamic> json) =>
    _$StudentWithCoursesImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      courses: (json['courses'] as List<dynamic>?)
              ?.map((e) => StudentCourse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$StudentWithCoursesImplToJson(
        _$StudentWithCoursesImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'courses': instance.courses,
    };
