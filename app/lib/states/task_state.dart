import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';
import '../core/date_utils.dart';

class TaskState extends ChangeNotifier {
  TaskState({required TaskRepository taskRepository})
      : _taskRepository = taskRepository;

  final TaskRepository _taskRepository;

  List<Task> get tasks => _taskRepository.getTasks();

  List<Task> tasksForDate(DateTime date){
    return tasks.where((task) => AppDateUtils.isSameDay(task.dueDate, date)).toList();
  }

  List<Task> tasksForUserAndDate({
  required String userId,
  required DateTime date,
}) {
  return tasks.where((task) {
    final isAssignedToUser = task.assignedUserId == userId;
    final isSameDate = AppDateUtils.isSameDay(task.dueDate, date);

    return isAssignedToUser && isSameDate;
  }).toList();
}

  List<Task> get todaysTasks {
    return tasksForDate(DateTime.now());
  }

  Future<void> addTask(Task task) async {
    await _taskRepository.addTask(task);
    notifyListeners();
  }

  Future<void> loadTasksForGroup(String groupId) async {
    await _taskRepository.loadTasksForGroup(groupId);
    notifyListeners();
  }

  bool _hasLoaded = false;

  Future<void> loadTasksForGroupOnce(String groupId) async {
    if (_hasLoaded) return;
    _hasLoaded = true;
    await loadTasksForGroup(groupId);
  }
    // Aufgabe einem User zuweisen
  
  Future<void> assignTaskToUser(String taskId, String userId) async {
    await _taskRepository.assignTaskToUser(taskId, userId);
    // Der Stream updated automatisch!
  }
  
}