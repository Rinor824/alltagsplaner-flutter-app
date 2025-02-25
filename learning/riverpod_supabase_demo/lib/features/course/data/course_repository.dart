import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_supabase_demo/features/course/domain/course_with_students.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../domain/course.dart';

part 'course_repository.g.dart';

class CourseRepository {
  CourseRepository(SupabaseClient database) {
    _queryBuilder = database.from(_tableName);
  }
  
  static const String _tableName = 'course';
  late final SupabaseQueryBuilder _queryBuilder;
  
  Stream<List<Course>> get courseStream =>
      _queryBuilder.stream(primaryKey: ['id']).map(
        (data) => data.map(Course.fromJson).toList(),
      );

  Future<CourseWithStudents> getCourseByIdWithStudents(int id) => _queryBuilder
      .select('id, name, student(id, name)')
      .eq('id', id)
      .then((data) => CourseWithStudents.fromJson(data.first));
}

@riverpod
CourseRepository courseRepository(CourseRepositoryRef ref) =>
    CourseRepository(Supabase.instance.client);

@riverpod
Future<CourseWithStudents> fetchCourseWithStudents(
  FetchCourseWithStudentsRef ref, int courseId,) async {
  final repo = ref.read(courseRepositoryProvider);
  return repo.getCourseByIdWithStudents(courseId);
}
