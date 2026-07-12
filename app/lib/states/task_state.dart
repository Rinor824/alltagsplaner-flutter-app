import 'package:flutter/foundation.dart';

import '../core/date_utils.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';

class TaskState extends ChangeNotifier {
  TaskState({
    required TaskRepository taskRepository,
  }) : _taskRepository = taskRepository;

  final TaskRepository _taskRepository;

  String? _currentGroupId;
  bool _isListening = false;
  bool _hasLoaded = false;

  List<Task> get tasks => _taskRepository.getTasks();

  List<Task> tasksForDate(DateTime date) {
    return tasks.where((task) {
      return AppDateUtils.isSameDay(task.dueDate, date);
    }).toList();
  }

  List<Task> tasksForUserAndDate({
    required String userId,
    required DateTime date,
  }) {
    return tasks.where((task) {
      final isAssignedToUser = task.assignedUserId == userId;
      final isSameDate = AppDateUtils.isSameDay(
        task.dueDate,
        date,
      );

      return isAssignedToUser && isSameDate;
    }).toList();
  }

  List<Task> get todaysTasks {
    return tasksForDate(DateTime.now());
  }

  Task? taskById(String taskId) {
    for (final task in tasks) {
      if (task.id == taskId) {
        return task;
      }
    }

    return null;
  }

  Future<void> addTask(Task task) async {
    await _taskRepository.addTask(task);
    notifyListeners();
  }

  Future<void> updateTask(Task task) async {
    await _taskRepository.updateTask(task);
    notifyListeners();
  }

  Future<void> loadTasksForGroup(String groupId) async {
    if (_currentGroupId == groupId && _isListening) {
      return;
    }

    _currentGroupId = groupId;
    _isListening = true;

    _taskRepository.watchTasksForGroup(groupId).listen((tasks) {
      notifyListeners();
    });
  }

  Future<void> loadTasksForGroupOnce(String groupId) async {
    if (_hasLoaded) {
      return;
    }

    _hasLoaded = true;

    await loadTasksForGroup(groupId);
  }

  Future<void> assignTaskToUser(
    String taskId,
    String userId,
  ) async {
    await _taskRepository.assignTaskToUser(
      taskId,
      userId,
    );

    notifyListeners();
  }

  List<Task> getTasksForUser(String userId) {
    return tasks.where((task) {
      return task.assignedUserId == userId;
    }).toList();
  }

  List<Task> getOpenTasksForUser(String userId) {
    return tasks.where((task) {
      return task.assignedUserId == userId &&
          !task.isCompleted;
    }).toList();
  }

  List<Task> getCompletedTasksForUser(String userId) {
    return tasks.where((task) {
      return task.assignedUserId == userId &&
          task.isCompleted;
    }).toList();
  }

  List<Task> getUnassignedTasksForUser(
    String userId,
    String groupId,
  ) {
    return tasks.where((task) {
      return task.groupId == groupId &&
          task.assignedUserId == null;
    }).toList();
  }

  Future<void> completeTask(
    String taskId,
    String userId,
    int points,
  ) async {
    await _taskRepository.markTaskAsCompleted(
      taskId,
      userId,
      points,
    );

    notifyListeners();
  }
}