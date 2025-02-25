// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_course.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StudentCourse _$StudentCourseFromJson(Map<String, dynamic> json) {
  return _StudentCourse.fromJson(json);
}

/// @nodoc
mixin _$StudentCourse {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  bool get isStudentEnrolled => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StudentCourseCopyWith<StudentCourse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentCourseCopyWith<$Res> {
  factory $StudentCourseCopyWith(
          StudentCourse value, $Res Function(StudentCourse) then) =
      _$StudentCourseCopyWithImpl<$Res, StudentCourse>;
  @useResult
  $Res call({int id, String name, bool isStudentEnrolled});
}

/// @nodoc
class _$StudentCourseCopyWithImpl<$Res, $Val extends StudentCourse>
    implements $StudentCourseCopyWith<$Res> {
  _$StudentCourseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isStudentEnrolled = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isStudentEnrolled: null == isStudentEnrolled
          ? _value.isStudentEnrolled
          : isStudentEnrolled // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StudentCourseImplCopyWith<$Res>
    implements $StudentCourseCopyWith<$Res> {
  factory _$$StudentCourseImplCopyWith(
          _$StudentCourseImpl value, $Res Function(_$StudentCourseImpl) then) =
      __$$StudentCourseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, bool isStudentEnrolled});
}

/// @nodoc
class __$$StudentCourseImplCopyWithImpl<$Res>
    extends _$StudentCourseCopyWithImpl<$Res, _$StudentCourseImpl>
    implements _$$StudentCourseImplCopyWith<$Res> {
  __$$StudentCourseImplCopyWithImpl(
      _$StudentCourseImpl _value, $Res Function(_$StudentCourseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? isStudentEnrolled = null,
  }) {
    return _then(_$StudentCourseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      isStudentEnrolled: null == isStudentEnrolled
          ? _value.isStudentEnrolled
          : isStudentEnrolled // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentCourseImpl implements _StudentCourse {
  const _$StudentCourseImpl(
      {required this.id, required this.name, required this.isStudentEnrolled});

  factory _$StudentCourseImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentCourseImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final bool isStudentEnrolled;

  @override
  String toString() {
    return 'StudentCourse(id: $id, name: $name, isStudentEnrolled: $isStudentEnrolled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentCourseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isStudentEnrolled, isStudentEnrolled) ||
                other.isStudentEnrolled == isStudentEnrolled));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, isStudentEnrolled);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentCourseImplCopyWith<_$StudentCourseImpl> get copyWith =>
      __$$StudentCourseImplCopyWithImpl<_$StudentCourseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentCourseImplToJson(
      this,
    );
  }
}

abstract class _StudentCourse implements StudentCourse {
  const factory _StudentCourse(
      {required final int id,
      required final String name,
      required final bool isStudentEnrolled}) = _$StudentCourseImpl;

  factory _StudentCourse.fromJson(Map<String, dynamic> json) =
      _$StudentCourseImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  bool get isStudentEnrolled;
  @override
  @JsonKey(ignore: true)
  _$$StudentCourseImplCopyWith<_$StudentCourseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
