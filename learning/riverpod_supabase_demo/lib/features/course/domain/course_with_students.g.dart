// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_with_students.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CourseWithStudentsImpl _$$CourseWithStudentsImplFromJson(
        Map<String, dynamic> json) =>
    _$CourseWithStudentsImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      students: (json['student'] as List<dynamic>)
          .map((e) => Student.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CourseWithStudentsImplToJson(
        _$CourseWithStudentsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'student': instance.students,
    };
