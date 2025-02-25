// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_with_courses.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StudentWithCourses _$StudentWithCoursesFromJson(Map<String, dynamic> json) {
  return _StudentWithCourses.fromJson(json);
}

/// @nodoc
mixin _$StudentWithCourses {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<StudentCourse> get courses => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StudentWithCoursesCopyWith<StudentWithCourses> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentWithCoursesCopyWith<$Res> {
  factory $StudentWithCoursesCopyWith(
          StudentWithCourses value, $Res Function(StudentWithCourses) then) =
      _$StudentWithCoursesCopyWithImpl<$Res, StudentWithCourses>;
  @useResult
  $Res call({int id, String name, List<StudentCourse> courses});
}

/// @nodoc
class _$StudentWithCoursesCopyWithImpl<$Res, $Val extends StudentWithCourses>
    implements $StudentWithCoursesCopyWith<$Res> {
  _$StudentWithCoursesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? courses = null,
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
      courses: null == courses
          ? _value.courses
          : courses // ignore: cast_nullable_to_non_nullable
              as List<StudentCourse>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StudentWithCoursesImplCopyWith<$Res>
    implements $StudentWithCoursesCopyWith<$Res> {
  factory _$$StudentWithCoursesImplCopyWith(_$StudentWithCoursesImpl value,
          $Res Function(_$StudentWithCoursesImpl) then) =
      __$$StudentWithCoursesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, List<StudentCourse> courses});
}

/// @nodoc
class __$$StudentWithCoursesImplCopyWithImpl<$Res>
    extends _$StudentWithCoursesCopyWithImpl<$Res, _$StudentWithCoursesImpl>
    implements _$$StudentWithCoursesImplCopyWith<$Res> {
  __$$StudentWithCoursesImplCopyWithImpl(_$StudentWithCoursesImpl _value,
      $Res Function(_$StudentWithCoursesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? courses = null,
  }) {
    return _then(_$StudentWithCoursesImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      courses: null == courses
          ? _value._courses
          : courses // ignore: cast_nullable_to_non_nullable
              as List<StudentCourse>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentWithCoursesImpl
    with DiagnosticableTreeMixin
    implements _StudentWithCourses {
  const _$StudentWithCoursesImpl(
      {required this.id,
      required this.name,
      final List<StudentCourse> courses = const []})
      : _courses = courses;

  factory _$StudentWithCoursesImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentWithCoursesImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  final List<StudentCourse> _courses;
  @override
  @JsonKey()
  List<StudentCourse> get courses {
    if (_courses is EqualUnmodifiableListView) return _courses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courses);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'StudentWithCourses(id: $id, name: $name, courses: $courses)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'StudentWithCourses'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('courses', courses));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentWithCoursesImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._courses, _courses));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, const DeepCollectionEquality().hash(_courses));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentWithCoursesImplCopyWith<_$StudentWithCoursesImpl> get copyWith =>
      __$$StudentWithCoursesImplCopyWithImpl<_$StudentWithCoursesImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentWithCoursesImplToJson(
      this,
    );
  }
}

abstract class _StudentWithCourses implements StudentWithCourses {
  const factory _StudentWithCourses(
      {required final int id,
      required final String name,
      final List<StudentCourse> courses}) = _$StudentWithCoursesImpl;

  factory _StudentWithCourses.fromJson(Map<String, dynamic> json) =
      _$StudentWithCoursesImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  List<StudentCourse> get courses;
  @override
  @JsonKey(ignore: true)
  _$$StudentWithCoursesImplCopyWith<_$StudentWithCoursesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
