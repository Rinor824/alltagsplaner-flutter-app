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

  List<Task> get todaysTasks {
    return tasksForDate(DateTime.now());
  }

  void addTask(Task task) {
    _taskRepository.addTask(task);
    notifyListeners();
  }
}