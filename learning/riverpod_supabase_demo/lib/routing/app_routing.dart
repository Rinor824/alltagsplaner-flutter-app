import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../features/course/presentation/course_list_screen.dart';
import '../features/course/presentation/course_screen.dart';
import '../features/student/presentation/edit_student_screen.dart';
import '../features/student/presentation/student_courses_screen.dart';
import '../features/student/presentation/student_list_screen.dart';
import 'scaffold_with_bottom_navigation_bar.dart';

part 'app_routing.g.dart';

/// Defines all the routes of this application and hence makes it easier to
/// navigate to different parts of the app using their names.
enum TopLevelDestinations { students, courses }

enum SubRoutes { newStudent, editStudent, studentCourses, course }

enum Parameter { id }

// navigators, root and each destination of bottom navigation bar
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorStudentsKey = GlobalKey<NavigatorState>(
  debugLabel: TopLevelDestinations.students.name,
);
final _shellNavigatorCoursesKey =
    GlobalKey<NavigatorState>(debugLabel: TopLevelDestinations.courses.name);

/// [goRouter] manages the app navigation with '/products' as the initial
/// location and a [StatefulShellRoute.indexedStack] as the root route using
/// [ScaffoldWithBottomNavigationBar] as the body content.
@Riverpod(keepAlive: true)
GoRouter goRouter(GoRouterRef ref) {
  return GoRouter(
    initialLocation: '/${TopLevelDestinations.students.name}',
    navigatorKey: _rootNavigatorKey,
    debugLogDiagnostics: true,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithBottomNavigationBar(
            navigationShell: navigationShell,
          );
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _shellNavigatorStudentsKey,
            routes: [
              GoRoute(
                path: '/${TopLevelDestinations.students.name}',
                name: TopLevelDestinations.students.name,
                pageBuilder: (context, state) => const MaterialPage(
                  fullscreenDialog: true,
                  child: StudentListScreen(),
                ),
                routes: [
                  GoRoute(
                    path: SubRoutes.newStudent.name,
                    name: SubRoutes.newStudent.name,
                    builder: (BuildContext context, GoRouterState state) {
                      return const EditStudentScreen();
                    },
                  ),
                  GoRoute(
                    path: '${SubRoutes.editStudent.name}/:${Parameter.id.name}',
                    name: SubRoutes.editStudent.name,
                    builder: (BuildContext context, GoRouterState state) {
                      final studentId = state.pathParameters[Parameter.id.name];
                      return EditStudentScreen(
                        studentId: int.parse(studentId!),
                        );
                    },
                  ),
                  GoRoute(
                    path: '${SubRoutes.studentCourses.name}/:${Parameter.id.name}',
                    name: SubRoutes.studentCourses.name,
                    builder: (BuildContext context, GoRouterState state) {
                      final studentId = state.pathParameters[Parameter.id.name];
                      return StudentCoursesScreen(
                        studentId: int.parse(studentId!),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _shellNavigatorCoursesKey,
            routes: [
              GoRoute(
                path: '/${TopLevelDestinations.courses.name}',
                name: TopLevelDestinations.courses.name,
                builder: (context, state) => const CourseListScreen(),
                routes: [
                  GoRoute(
                    path: '${SubRoutes.course.name}/:${Parameter.id.name}',
                    name: SubRoutes.course.name,
                    builder: (BuildContext context, GoRouterState state) {
                      final courseId = state.pathParameters['id']!;
                      return CourseScreen(courseId: int.parse(courseId));
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
