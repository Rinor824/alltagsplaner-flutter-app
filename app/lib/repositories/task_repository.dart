import '../models/task.dart';
import '../services/firestore_service.dart';

class TaskRepository {
  TaskRepository({
    required FirestoreService firestoreService,
  }) : _firestoreService = firestoreService;

  final FirestoreService _firestoreService;
  final List<Task> _tasks = [];

  List<Task> getTasks() {
    return _tasks;
  }

  Stream<List<Task>> watchTasksForGroup(String groupId) {
    return _firestoreService.watchTasksForGroup(groupId).map((docs) {
      final tasks = docs
          .map(
            (doc) => Task.fromMap(
              doc.id,
              doc.data(),
            ),
          )
          .toList();

      _tasks
        ..clear()
        ..addAll(tasks);

      return _tasks;
    });
  }

  Future<void> addTask(Task task) async {
    await _firestoreService.createTask(task);
  }

  Future<void> updateTask(Task task) async {
    await _firestoreService.updateTask(task);
  }

  Future<void> loadTasksForGroup(String groupId) async {
    final taskDocuments =
        await _firestoreService.getTasksForGroup(groupId);

    final tasks = taskDocuments
        .map(
          (doc) => Task.fromMap(
            doc.id,
            doc.data(),
          ),
        )
        .toList();

    _tasks
      ..clear()
      ..addAll(tasks);
  }

  Future<void> assignTaskToUser(
    String taskId,
    String userId,
  ) async {
    await _firestoreService.assignTaskToUser(
      taskId,
      userId,
    );
  }

  Future<void> markTaskAsCompleted(
    String taskId,
    String userId,
    int points,
  ) async {
    await _firestoreService.markTaskAsCompleted(
      taskId,
      userId,
      points,
    );
  }
}