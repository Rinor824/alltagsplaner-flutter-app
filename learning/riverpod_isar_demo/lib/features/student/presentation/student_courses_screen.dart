import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'student_courses_controller.dart';

class StudentCoursesScreen extends ConsumerWidget {
  const StudentCoursesScreen({required this.studentId, super.key});
  final int studentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller =
        ref.read(studentCoursesControllerProvider(studentId).notifier);
    final state = ref.watch(studentCoursesControllerProvider(studentId));
    return Scaffold(
        appBar: AppBar(
          title: Text('Student Courses - $studentId'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: state.when(
              error: (error, st) => Text('Error: $error'),
              loading: () => const CircularProgressIndicator(),
              data: (student) {
                return Column(
                  children: [
                    Text('Student: ${student.name}'),
                    const Text('Courses'),
                    Expanded(
                      child: ListView.builder(
                        itemCount: student.courses.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(student.courses[index].name),
                            subtitle: Text(
                              student.courses[index].isStudentEnrolled 
                              ? 'enrolled' : 
                              'not enrolled',),
                            onTap: () {
                              controller
                                  .enrollIntoCourse(
                                    courseId: student.courses[index].id,
                                    isEnrolled: student.courses[index].
                                      isStudentEnrolled,);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },),
        ),);
  }
}
