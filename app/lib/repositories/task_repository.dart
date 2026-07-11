import '../models/task.dart';
import '../services/firestore_service.dart';

class TaskRepository {
  TaskRepository({required FirestoreService firestoreService})
      : _firestoreService = firestoreService;

  final FirestoreService _firestoreService;

  final List<Task> _tasks = [];

  List<Task> getTasks() {
    return _tasks;
  }

  Future<void> addTask(Task task) async {
    final firestoreId = await _firestoreService.createTask(task);
  _tasks.add(task.copyWith(id: firestoreId));
  }

  Future<void> loadTasksForGroup(String groupId) async {
    final taskDocuments = await _firestoreService.getTasksForGroup(groupId);
    final tasks = taskDocuments.map((doc) => Task.fromMap(doc.id, doc.data())).toList();
    _tasks.clear();
    _tasks.addAll(tasks);
  }

  
  Future<void> assignTaskToUser(String taskId, String userId) async {
    await _firestoreService.assignTaskToUser(taskId, userId);
  }
}