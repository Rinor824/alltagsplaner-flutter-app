import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_supabase_demo/features/course/data/course_repository.dart';

import '../../../routing/app_routing.dart';

class CourseListScreen extends ConsumerWidget {
  const CourseListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courseStream = ref.read(courseRepositoryProvider).courseStream;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses'),
      ),
      body: StreamBuilder(
        stream: courseStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          } else if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          } else if (!snapshot.hasData) {
            return const Text('No courses defined');
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final course = snapshot.data![index];
                return ListTile(
                  title: Text(course.name),
                  onTap: () {
                    ref.read(goRouterProvider).goNamed(
                      SubRoutes.course.name,
                      pathParameters: {
                        Parameter.id.name: course.id.toString(),
                      },
                    );
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
