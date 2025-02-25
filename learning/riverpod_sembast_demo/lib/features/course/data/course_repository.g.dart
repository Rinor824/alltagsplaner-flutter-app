// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$courseRepositoryHash() => r'c9f51913f5a01b0812b3e10171f98cbc75daf01a';

/// See also [courseRepository].
@ProviderFor(courseRepository)
final courseRepositoryProvider =
    AutoDisposeFutureProvider<CourseRepository>.internal(
  courseRepository,
  name: r'courseRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$courseRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CourseRepositoryRef = AutoDisposeFutureProviderRef<CourseRepository>;
String _$fetchCoursesHash() => r'516228a4ca7e27e2845237e506223bba2d45b70e';

/// See also [fetchCourses].
@ProviderFor(fetchCourses)
final fetchCoursesProvider = AutoDisposeFutureProvider<List<Course>>.internal(
  fetchCourses,
  name: r'fetchCoursesProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$fetchCoursesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef FetchCoursesRef = AutoDisposeFutureProviderRef<List<Course>>;
String _$fetchCourseWithStudentsHash() =>
    r'32cff2add06e3558afce4235fc8c4d5c48778f33';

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

/// See also [fetchCourseWithStudents].
@ProviderFor(fetchCourseWithStudents)
const fetchCourseWithStudentsProvider = FetchCourseWithStudentsFamily();

/// See also [fetchCourseWithStudents].
class FetchCourseWithStudentsFamily
    extends Family<AsyncValue<CourseWithStudents>> {
  /// See also [fetchCourseWithStudents].
  const FetchCourseWithStudentsFamily();

  /// See also [fetchCourseWithStudents].
  FetchCourseWithStudentsProvider call(
    int courseId,
  ) {
    return FetchCourseWithStudentsProvider(
      courseId,
    );
  }

  @override
  FetchCourseWithStudentsProvider getProviderOverride(
    covariant FetchCourseWithStudentsProvider provider,
  ) {
    return call(
      provider.courseId,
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
  String? get name => r'fetchCourseWithStudentsProvider';
}

/// See also [fetchCourseWithStudents].
class FetchCourseWithStudentsProvider
    extends AutoDisposeFutureProvider<CourseWithStudents> {
  /// See also [fetchCourseWithStudents].
  FetchCourseWithStudentsProvider(
    int courseId,
  ) : this._internal(
          (ref) => fetchCourseWithStudents(
            ref as FetchCourseWithStudentsRef,
            courseId,
          ),
          from: fetchCourseWithStudentsProvider,
          name: r'fetchCourseWithStudentsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchCourseWithStudentsHash,
          dependencies: FetchCourseWithStudentsFamily._dependencies,
          allTransitiveDependencies:
              FetchCourseWithStudentsFamily._allTransitiveDependencies,
          courseId: courseId,
        );

  FetchCourseWithStudentsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.courseId,
  }) : super.internal();

  final int courseId;

  @override
  Override overrideWith(
    FutureOr<CourseWithStudents> Function(FetchCourseWithStudentsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchCourseWithStudentsProvider._internal(
        (ref) => create(ref as FetchCourseWithStudentsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        courseId: courseId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<CourseWithStudents> createElement() {
    return _FetchCourseWithStudentsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchCourseWithStudentsProvider &&
        other.courseId == courseId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, courseId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin FetchCourseWithStudentsRef
    on AutoDisposeFutureProviderRef<CourseWithStudents> {
  /// The parameter `courseId` of this provider.
  int get courseId;
}

class _FetchCourseWithStudentsProviderElement
    extends AutoDisposeFutureProviderElement<CourseWithStudents>
    with FetchCourseWithStudentsRef {
  _FetchCourseWithStudentsProviderElement(super.provider);

  @override
  int get courseId => (origin as FetchCourseWithStudentsProvider).courseId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
