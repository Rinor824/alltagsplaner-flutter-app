// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_courses_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$studentCoursesControllerHash() =>
    r'0955207c9510dd0e089ac9958d06bc42424134a8';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$StudentCoursesController
    extends BuildlessAutoDisposeAsyncNotifier<StudentWithCourses> {
  late final int studentId;

  FutureOr<StudentWithCourses> build(
    int studentId,
  );
}

/// See also [StudentCoursesController].
@ProviderFor(StudentCoursesController)
const studentCoursesControllerProvider = StudentCoursesControllerFamily();

/// See also [StudentCoursesController].
class StudentCoursesControllerFamily
    extends Family<AsyncValue<StudentWithCourses>> {
  /// See also [StudentCoursesController].
  const StudentCoursesControllerFamily();

  /// See also [StudentCoursesController].
  StudentCoursesControllerProvider call(
    int studentId,
  ) {
    return StudentCoursesControllerProvider(
      studentId,
    );
  }

  @override
  StudentCoursesControllerProvider getProviderOverride(
    covariant StudentCoursesControllerProvider provider,
  ) {
    return call(
      provider.studentId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'studentCoursesControllerProvider';
}

/// See also [StudentCoursesController].
class StudentCoursesControllerProvider
    extends AutoDisposeAsyncNotifierProviderImpl<StudentCoursesController,
        StudentWithCourses> {
  /// See also [StudentCoursesController].
  StudentCoursesControllerProvider(
    int studentId,
  ) : this._internal(
          () => StudentCoursesController()..studentId = studentId,
          from: studentCoursesControllerProvider,
          name: r'studentCoursesControllerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$studentCoursesControllerHash,
          dependencies: StudentCoursesControllerFamily._dependencies,
          allTransitiveDependencies:
              StudentCoursesControllerFamily._allTransitiveDependencies,
          studentId: studentId,
        );

  StudentCoursesControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.studentId,
  }) : super.internal();

  final int studentId;

  @override
  FutureOr<StudentWithCourses> runNotifierBuild(
    covariant StudentCoursesController notifier,
  ) {
    return notifier.build(
      studentId,
    );
  }

  @override
  Override overrideWith(StudentCoursesController Function() create) {
    return ProviderOverride(
      origin: this,
      override: StudentCoursesControllerProvider._internal(
        () => create()..studentId = studentId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        studentId: studentId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<StudentCoursesController,
      StudentWithCourses> createElement() {
    return _StudentCoursesControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StudentCoursesControllerProvider &&
        other.studentId == studentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, studentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin StudentCoursesControllerRef
    on AutoDisposeAsyncNotifierProviderRef<StudentWithCourses> {
  /// The parameter `studentId` of this provider.
  int get studentId;
}

class _StudentCoursesControllerProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<StudentCoursesController,
        StudentWithCourses> with StudentCoursesControllerRef {
  _StudentCoursesControllerProviderElement(super.provider);

  @override
  int get studentId => (origin as StudentCoursesControllerProvider).studentId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
