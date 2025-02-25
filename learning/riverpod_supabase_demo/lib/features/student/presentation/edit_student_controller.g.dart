// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_student_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$editStudentControllerHash() =>
    r'622481cd38e538a2be8a79284bd0b60e3a96bc7b';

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

abstract class _$EditStudentController
    extends BuildlessAutoDisposeAsyncNotifier<Student> {
  late final int? studentId;

  FutureOr<Student> build(
    int? studentId,
  );
}

/// See also [EditStudentController].
@ProviderFor(EditStudentController)
const editStudentControllerProvider = EditStudentControllerFamily();

/// See also [EditStudentController].
class EditStudentControllerFamily extends Family<AsyncValue<Student>> {
  /// See also [EditStudentController].
  const EditStudentControllerFamily();

  /// See also [EditStudentController].
  EditStudentControllerProvider call(
    int? studentId,
  ) {
    return EditStudentControllerProvider(
      studentId,
    );
  }

  @override
  EditStudentControllerProvider getProviderOverride(
    covariant EditStudentControllerProvider provider,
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
  String? get name => r'editStudentControllerProvider';
}

/// See also [EditStudentController].
class EditStudentControllerProvider
    extends AutoDisposeAsyncNotifierProviderImpl<EditStudentController,
        Student> {
  /// See also [EditStudentController].
  EditStudentControllerProvider(
    int? studentId,
  ) : this._internal(
          () => EditStudentController()..studentId = studentId,
          from: editStudentControllerProvider,
          name: r'editStudentControllerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$editStudentControllerHash,
          dependencies: EditStudentControllerFamily._dependencies,
          allTransitiveDependencies:
              EditStudentControllerFamily._allTransitiveDependencies,
          studentId: studentId,
        );

  EditStudentControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.studentId,
  }) : super.internal();

  final int? studentId;

  @override
  FutureOr<Student> runNotifierBuild(
    covariant EditStudentController notifier,
  ) {
    return notifier.build(
      studentId,
    );
  }

  @override
  Override overrideWith(EditStudentController Function() create) {
    return ProviderOverride(
      origin: this,
      override: EditStudentControllerProvider._internal(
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
  AutoDisposeAsyncNotifierProviderElement<EditStudentController, Student>
      createElement() {
    return _EditStudentControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EditStudentControllerProvider &&
        other.studentId == studentId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, studentId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin EditStudentControllerRef on AutoDisposeAsyncNotifierProviderRef<Student> {
  /// The parameter `studentId` of this provider.
  int? get studentId;
}

class _EditStudentControllerProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<EditStudentController,
        Student> with EditStudentControllerRef {
  _EditStudentControllerProviderElement(super.provider);

  @override
  int? get studentId => (origin as EditStudentControllerProvider).studentId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
