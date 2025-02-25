import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../routing/app_routing.dart';
import '../data/student_repository.dart';
import '../domain/student.dart';

part 'edit_student_controller.g.dart';

// As in the example [counter](https://github.com/rrousselGit/riverpod/blob/master/examples/counter/lib/main.dart)
// provided by Riverpod, the controller defines a state and the methods to
// change the state.
@riverpod
class EditStudentController extends _$EditStudentController {
  @override
  FutureOr<Student> build(int? studentId) async {
    final repo = await ref.read(studentRepositoryProvider.future);
    state = const AsyncLoading();
    final student = studentId != null
        ? await repo.getStudentById(studentId)
        : const Student(name: '');
    state = AsyncData(student);
    return state.value!;
  }

  Future<void> save({required String name}) async {
    if (name.isEmpty || state.value == null) {
      return;
    }
    // use copywith to keep id
    final editedStudent = state.value!.copyWith(name: name);
    // to keep changes of the form fields, even if we may have an error
    state = AsyncData(editedStudent);
    state = const AsyncLoading<Student>();
    state = await AsyncValue.guard(() async {
      final repo = await ref.read(studentRepositoryProvider.future);
      if (editedStudent.id == null) {
        return repo.createStudent(editedStudent);
      } else {
        return repo.updateStudent(editedStudent);
      }
    });
    if (state.hasError == false) {
      ref.invalidate(fetchStudentsProvider);
      ref.read(goRouterProvider).pop();
    }
  }

  Future<void> delete() async {
    if (state.value == null || state.value!.id == null) {
      return;
    }
    state = const AsyncLoading<Student>();
    final repo = await ref.read(studentRepositoryProvider.future);
    await repo.deleteStudent(state.value!.id!);
    ref.invalidate(fetchStudentsProvider);
    ref.read(goRouterProvider).pop();
  }
}
