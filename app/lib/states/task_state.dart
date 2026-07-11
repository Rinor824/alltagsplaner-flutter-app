import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';
import '../core/date_utils.dart';

class TaskState extends ChangeNotifier {
  TaskState({required TaskRepository taskRepository})
      : _taskRepository = taskRepository;

  final TaskRepository _taskRepository;
  String? _currentGroupId;
  bool _isListening = false;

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
  }

  // 🔥 Tasks mit Echtzeit-Stream laden
  Future<void> loadTasksForGroup(String groupId) async {
    if (_currentGroupId == groupId && _isListening) return;
    
    _currentGroupId = groupId;
    _isListening = true;
    
    _taskRepository.watchTasksForGroup(groupId).listen((tasks) {
      notifyListeners();
    });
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
    
  
    final tasks = _taskRepository.getTasks();
    final index = tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      final updatedTask = tasks[index].copyWith(assignedUserId: userId);
      tasks[index] = updatedTask;
    }
    notifyListeners();
 }

  // ===== METHODEN FÜR USER-TASKS =====

  List<Task> getTasksForUser(String userId) {
    return tasks.where((task) => task.assignedUserId == userId).toList();
  }

  List<Task> getOpenTasksForUser(String userId) {
    return tasks.where((task) => 
      task.assignedUserId == userId && 
      !task.isCompleted
    ).toList();
  }

  List<Task> getCompletedTasksForUser(String userId) {
    return tasks.where((task) => 
      task.assignedUserId == userId && 
      task.isCompleted
    ).toList();
  }

  List<Task> getUnassignedTasksForUser(String userId, String groupId) {
    return tasks.where((task) => 
      task.groupId == groupId && 
      task.assignedUserId == null
    ).toList();
  }
    // 🔥 NEU: Task als erledigt markieren + Punkte zum User addieren
  Future<void> completeTask(String taskId, String userId, int points) async {
    await _taskRepository.markTaskAsCompleted(taskId, userId, points);
    
    // 🔥 Lokale Liste aktualisieren (für UI-Update)
    final tasks = _taskRepository.getTasks();
    final index = tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      final updatedTask = tasks[index].copyWith(isCompleted: true);
      tasks[index] = updatedTask;
    }
    notifyListeners();
  }
}