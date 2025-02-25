// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$studentRepositoryHash() => r'9d647a3fc343a8b2174c704b96186462564ee77e';

/// See also [studentRepository].
@ProviderFor(studentRepository)
final studentRepositoryProvider =
    AutoDisposeProvider<StudentRepository>.internal(
  studentRepository,
  name: r'studentRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$studentRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef StudentRepositoryRef = AutoDisposeProviderRef<StudentRepository>;
String _$fetchStudentsHash() => r'3d99d98af34c264bfe8b58e90a5728edc861534b';

/// See also [fetchStudents].
@ProviderFor(fetchStudents)
final fetchStudentsProvider = AutoDisposeFutureProvider<List<Student>>.internal(
  fetchStudents,
  name: r'fetchStudentsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$fetchStudentsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef FetchStudentsRef = AutoDisposeFutureProviderRef<List<Student>>;
String _$fetchStudentByIdHash() => r'4a1d796fa7fc57d94903e948eb96b3b74896320c';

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

/// See also [fetchStudentById].
@ProviderFor(fetchStudentById)
const fetchStudentByIdProvider = FetchStudentByIdFamily();

/// See also [fetchStudentById].
class FetchStudentByIdFamily extends Family<AsyncValue<Student>> {
  /// See also [fetchStudentById].
  const FetchStudentByIdFamily();

  /// See also [fetchStudentById].
  FetchStudentByIdProvider call(
    int id,
  ) {
    return FetchStudentByIdProvider(
      id,
    );
  }

  @override
  FetchStudentByIdProvider getProviderOverride(
    covariant FetchStudentByIdProvider provider,
  ) {
    return call(
      provider.id,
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
  String? get name => r'fetchStudentByIdProvider';
}

/// See also [fetchStudentById].
class FetchStudentByIdProvider extends AutoDisposeFutureProvider<Student> {
  /// See also [fetchStudentById].
  FetchStudentByIdProvider(
    int id,
  ) : this._internal(
          (ref) => fetchStudentById(
            ref as FetchStudentByIdRef,
            id,
          ),
          from: fetchStudentByIdProvider,
          name: r'fetchStudentByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchStudentByIdHash,
          dependencies: FetchStudentByIdFamily._dependencies,
          allTransitiveDependencies:
              FetchStudentByIdFamily._allTransitiveDependencies,
          id: id,
        );

  FetchStudentByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  Override overrideWith(
    FutureOr<Student> Function(FetchStudentByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchStudentByIdProvider._internal(
        (ref) => create(ref as FetchStudentByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Student> createElement() {
    return _FetchStudentByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchStudentByIdProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin FetchStudentByIdRef on AutoDisposeFutureProviderRef<Student> {
  /// The parameter `id` of this provider.
  int get id;
}

class _FetchStudentByIdProviderElement
    extends AutoDisposeFutureProviderElement<Student> with FetchStudentByIdRef {
  _FetchStudentByIdProviderElement(super.provider);

  @override
  int get id => (origin as FetchStudentByIdProvider).id;
}

String _$fetchStudentWithCoursesByIdHash() =>
    r'37e29c0ee940eeb77995f0ce5d1d5a7ddd2321ab';

/// See also [fetchStudentWithCoursesById].
@ProviderFor(fetchStudentWithCoursesById)
const fetchStudentWithCoursesByIdProvider = FetchStudentWithCoursesByIdFamily();

/// See also [fetchStudentWithCoursesById].
class FetchStudentWithCoursesByIdFamily
    extends Family<AsyncValue<StudentWithCourses>> {
  /// See also [fetchStudentWithCoursesById].
  const FetchStudentWithCoursesByIdFamily();

  /// See also [fetchStudentWithCoursesById].
  FetchStudentWithCoursesByIdProvider call(
    int id,
  ) {
    return FetchStudentWithCoursesByIdProvider(
      id,
    );
  }

  @override
  FetchStudentWithCoursesByIdProvider getProviderOverride(
    covariant FetchStudentWithCoursesByIdProvider provider,
  ) {
    return call(
      provider.id,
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
  String? get name => r'fetchStudentWithCoursesByIdProvider';
}

/// See also [fetchStudentWithCoursesById].
class FetchStudentWithCoursesByIdProvider
    extends AutoDisposeFutureProvider<StudentWithCourses> {
  /// See also [fetchStudentWithCoursesById].
  FetchStudentWithCoursesByIdProvider(
    int id,
  ) : this._internal(
          (ref) => fetchStudentWithCoursesById(
            ref as FetchStudentWithCoursesByIdRef,
            id,
          ),
          from: fetchStudentWithCoursesByIdProvider,
          name: r'fetchStudentWithCoursesByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchStudentWithCoursesByIdHash,
          dependencies: FetchStudentWithCoursesByIdFamily._dependencies,
          allTransitiveDependencies:
              FetchStudentWithCoursesByIdFamily._allTransitiveDependencies,
          id: id,
        );

  FetchStudentWithCoursesByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  Override overrideWith(
    FutureOr<StudentWithCourses> Function(
            FetchStudentWithCoursesByIdRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchStudentWithCoursesByIdProvider._internal(
        (ref) => create(ref as FetchStudentWithCoursesByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<StudentWithCourses> createElement() {
    return _FetchStudentWithCoursesByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchStudentWithCoursesByIdProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin FetchStudentWithCoursesByIdRef
    on AutoDisposeFutureProviderRef<StudentWithCourses> {
  /// The parameter `id` of this provider.
  int get id;
}

class _FetchStudentWithCoursesByIdProviderElement
    extends AutoDisposeFutureProviderElement<StudentWithCourses>
    with FetchStudentWithCoursesByIdRef {
  _FetchStudentWithCoursesByIdProviderElement(super.provider);

  @override
  int get id => (origin as FetchStudentWithCoursesByIdProvider).id;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
