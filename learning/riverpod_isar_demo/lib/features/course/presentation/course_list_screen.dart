import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../routing/app_routing.dart';
import '../data/course_repository.dart';

class CourseListScreen extends ConsumerWidget {
  const CourseListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsync = ref.watch(fetchCoursesProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses'),
      ),
      body: coursesAsync.when(
        data: (courses) {
          return ListView.builder(
            itemCount: courses.length,
            itemBuilder: (context, index) {
              final course = courses[index];
              return ListTile(
                title: Text(course.name),
                onTap: () {
                  ref.read(goRouterProvider).goNamed(
                    SubRoutes.course.name,
                    pathParameters: {
                      Parameter.id.name: courses[index].id.toString(),
                    },
                  );
                },
              );
            },
          );
        },
        error: (error, stackTrace) {
          return Center(child: Text('Error: $error'));
        },
        loading: () {
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
