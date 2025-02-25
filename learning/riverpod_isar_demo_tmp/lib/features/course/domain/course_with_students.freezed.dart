// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_with_students.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CourseWithStudents _$CourseWithStudentsFromJson(Map<String, dynamic> json) {
  return _CourseWithStudents.fromJson(json);
}

/// @nodoc
mixin _$CourseWithStudents {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'student')
  List<Student> get students => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CourseWithStudentsCopyWith<CourseWithStudents> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseWithStudentsCopyWith<$Res> {
  factory $CourseWithStudentsCopyWith(
          CourseWithStudents value, $Res Function(CourseWithStudents) then) =
      _$CourseWithStudentsCopyWithImpl<$Res, CourseWithStudents>;
  @useResult
  $Res call(
      {int id, String name, @JsonKey(name: 'student') List<Student> students});
}

/// @nodoc
class _$CourseWithStudentsCopyWithImpl<$Res, $Val extends CourseWithStudents>
    implements $CourseWithStudentsCopyWith<$Res> {
  _$CourseWithStudentsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? students = null,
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
      students: null == students
          ? _value.students
          : students // ignore: cast_nullable_to_non_nullable
              as List<Student>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CourseWithStudentsImplCopyWith<$Res>
    implements $CourseWithStudentsCopyWith<$Res> {
  factory _$$CourseWithStudentsImplCopyWith(_$CourseWithStudentsImpl value,
          $Res Function(_$CourseWithStudentsImpl) then) =
      __$$CourseWithStudentsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id, String name, @JsonKey(name: 'student') List<Student> students});
}

/// @nodoc
class __$$CourseWithStudentsImplCopyWithImpl<$Res>
    extends _$CourseWithStudentsCopyWithImpl<$Res, _$CourseWithStudentsImpl>
    implements _$$CourseWithStudentsImplCopyWith<$Res> {
  __$$CourseWithStudentsImplCopyWithImpl(_$CourseWithStudentsImpl _value,
      $Res Function(_$CourseWithStudentsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? students = null,
  }) {
    return _then(_$CourseWithStudentsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      students: null == students
          ? _value._students
          : students // ignore: cast_nullable_to_non_nullable
              as List<Student>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseWithStudentsImpl implements _CourseWithStudents {
  const _$CourseWithStudentsImpl(
      {required this.id,
      required this.name,
      @JsonKey(name: 'student') required final List<Student> students})
      : _students = students;

  factory _$CourseWithStudentsImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseWithStudentsImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  final List<Student> _students;
  @override
  @JsonKey(name: 'student')
  List<Student> get students {
    if (_students is EqualUnmodifiableListView) return _students;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_students);
  }

  @override
  String toString() {
    return 'CourseWithStudents(id: $id, name: $name, students: $students)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseWithStudentsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._students, _students));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, const DeepCollectionEquality().hash(_students));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseWithStudentsImplCopyWith<_$CourseWithStudentsImpl> get copyWith =>
      __$$CourseWithStudentsImplCopyWithImpl<_$CourseWithStudentsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseWithStudentsImplToJson(
      this,
    );
  }
}

abstract class _CourseWithStudents implements CourseWithStudents {
  const factory _CourseWithStudents(
          {required final int id,
          required final String name,
          @JsonKey(name: 'student') required final List<Student> students}) =
      _$CourseWithStudentsImpl;

  factory _CourseWithStudents.fromJson(Map<String, dynamic> json) =
      _$CourseWithStudentsImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'student')
  List<Student> get students;
  @override
  @JsonKey(ignore: true)
  _$$CourseWithStudentsImplCopyWith<_$CourseWithStudentsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
