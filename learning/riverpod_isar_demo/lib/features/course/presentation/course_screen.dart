import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/course_repository.dart';


class CourseScreen extends ConsumerWidget {
  const CourseScreen({required this.courseId, super.key});
  final int courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //watch provider, get changes from loading to data ...
    final courseAsync = ref.watch(fetchCourseWithStudentsProvider(courseId));
    return Scaffold(
      appBar: AppBar(
        title: Text('CourseScreen - $courseId'),
      ),
      body: courseAsync.when(
        data: (course) {
          return Column(
            children:[
              Text(course.name),
              Expanded(
                child:ListView.builder(
                    itemCount: course.students.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(course.students[index].name),
                        
                      );
                    },
                  ),
                ),
              ],
            );
          },
      error: (error, st) => Center(child: Text(error.toString())),
      loading: CircularProgressIndicator.new,
      ),
    );
  }
}
