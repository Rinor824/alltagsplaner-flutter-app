import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';

class TaskState extends ChangeNotifier {
  TaskState({required TaskRepository taskRepository})
      : _taskRepository = taskRepository;

  final TaskRepository _taskRepository;

  List<Task> get tasks => _taskRepository.getTasks();

  void addTask(Task task) {
    _taskRepository.addTask(task);
    notifyListeners();
  }
}