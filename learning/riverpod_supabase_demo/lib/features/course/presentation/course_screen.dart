import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/course_repository.dart';
import '../domain/course_with_students.dart';

class CourseScreen extends ConsumerWidget {
  const CourseScreen({required this.courseId, super.key});
  final int courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courseWithStudents =
        ref.watch(fetchCourseWithStudentsProvider(courseId));
    return Scaffold(
        appBar: AppBar(
          title: Text('CourseScreen - $courseId'),
        ),
        body: courseWithStudents.when(
            loading: () => const CircularProgressIndicator(),
            error: (error, st) => Text(error.toString()),
            data: (CourseWithStudents course) => Column(
                  children: [
                    Text(course.name),
                    Expanded(
                      child: ListView.builder(
                        itemCount: course.students.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(course.students[index].name),
                          );
                        },
                      ),
                    ),
                  ],
                ),),);
  }
}
