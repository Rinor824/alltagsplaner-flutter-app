// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_course.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentCourseImpl _$$StudentCourseImplFromJson(Map<String, dynamic> json) =>
    _$StudentCourseImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      isStudentEnrolled: json['isStudentEnrolled'] as bool,
    );

Map<String, dynamic> _$$StudentCourseImplToJson(_$StudentCourseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isStudentEnrolled': instance.isStudentEnrolled,
    };
