import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/student_repository.dart';
import '../domain/student_with_courses.dart';

part 'student_courses_controller.g.dart';

@riverpod
class StudentCoursesController extends _$StudentCoursesController {
  late final StudentRepository repo;
  @override
  FutureOr<StudentWithCourses> build(int studentId) async {
    state = const AsyncLoading();
    repo = await ref.read(studentRepositoryProvider.future);
    final student = await repo.getStudentByIdWithCourses(studentId);
    state = AsyncData(student);
    return state.value!;
  }

  Future<void> toggleEnrollementInCourse({
    required int courseId,
    required bool isEnrolled,
  }) async {
    if (state.value == null) return; // nothing to do
    state = const AsyncLoading();
    if (isEnrolled) {
      await repo.unenrollStudent(state.value!.id, courseId);
    } else {
      await repo.enrollStudent(state.value!.id, courseId);
    }
    final student = await repo.getStudentByIdWithCourses(studentId);
    state = AsyncData(student);
  }
}
