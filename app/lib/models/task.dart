import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String? id;
  final String title;
  final String description;
  final String groupId;
  final String? assignedUserId;
  final bool isCompleted;
  final DateTime dueDate;
  final int points;

  const Task({
    this.id,
    required this.title,
    required this.description,
    required this.groupId,
    this.assignedUserId,
    this.isCompleted = false,
    required this.dueDate,
    required this.points,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'groupId': groupId,
      'assignedUserId': assignedUserId,
      'isCompleted': isCompleted,
      'dueDate': Timestamp.fromDate(dueDate),
      'points': points,
    };
  }

  factory Task.fromMap(String id, Map<String, dynamic> map) {
    return Task(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      groupId: map['groupId'] ?? '',
      assignedUserId: map['assignedUserId'],
      isCompleted: map['isCompleted'] ?? false,
      dueDate: (map['dueDate'] as Timestamp).toDate(),
      points: map['points'] ?? 0,
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? description,
    String? groupId,
    String? assignedUserId,
    bool? isCompleted,
    DateTime? dueDate,
    int? points,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      groupId: groupId ?? this.groupId,
      assignedUserId: assignedUserId ?? this.assignedUserId,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate ?? this.dueDate,
      points: points ?? this.points,
    );
  }
}