class Task {
  final String id;
  final String title;
  final String description;
  final String groupId;
  final String? assignedUserId;
  bool isCompleted;
  final DateTime dueDate;
  final int points;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.groupId,
    this.assignedUserId,
    this.isCompleted = false,
    required this.dueDate,
    required this.points,
  });
}