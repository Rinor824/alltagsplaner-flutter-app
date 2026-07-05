import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String? id;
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

  Map<String, dynamic> toMap(){
    return{
      'title': title,
      'description': description,
      'groupID': groupId,
      'assignedUserId': assignedUserId,
      'isCompleted': isCompleted,
      'dueDate': dueDate,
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
}