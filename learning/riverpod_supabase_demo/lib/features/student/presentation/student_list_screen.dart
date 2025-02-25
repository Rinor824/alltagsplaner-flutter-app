import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../routing/app_routing.dart';
import '../data/student_repository.dart';

class StudentListScreen extends ConsumerWidget {
  const StudentListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Students'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(goRouterProvider).goNamed(
                SubRoutes.newStudent.name,
              );
        },
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        //pull to refresh
        onRefresh: () {
          ref.invalidate(fetchStudentsProvider);
          return ref.read(fetchStudentsProvider.future);
        },
        child: ref.watch(fetchStudentsProvider).when(
              data: (students) => ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(students[index].name),
                    onTap: () {
                      ref.read(goRouterProvider).goNamed(
                        SubRoutes.studentCourses.name,
                        pathParameters: {
                          Parameter.id.name: students[index].id.toString(),
                        },
                      );
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      tooltip: 'Edit ${students[index].name}',
                      onPressed: () {
                        ref.read(goRouterProvider).goNamed(
                          SubRoutes.editStudent.name,
                          pathParameters: {
                            Parameter.id.name: students[index].id.toString(),
                          },
                        );
                      },
                    ),
                  );
                },
              ),
              error: (error, st) => Center(child: Text(error.toString())),
              loading: CircularProgressIndicator.new,
            ),
      ),
    );
  }
}
