//import 'package:cloud_firestore/cloud_firestore.dart';

class Group {
  final String id;
  final String name;
  final List<String> memberIds;
  final List<String> taskIds;
  final Map<String, int> points;

  const Group({
    required this.id,
    required this.name,
    required this.memberIds,
    required this.taskIds,
    required this.points,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'memberIds': memberIds,
      'taskIds': taskIds,
      'points': points,  // Map<String, int> wird automatisch konvertiert
    };
  }

  factory Group.fromMap(String id, Map<String, dynamic> map) {
    return Group(
      id: id,
      name: map['name'] ?? '',
      memberIds: List<String>.from(map['memberIds'] ?? []),  // KORREKT: [] statt ''
      taskIds: List<String>.from(map['taskIds'] ?? []),       // KORREKT: [] statt ''
      points: Map<String, int>.from(map['points'] ?? {}),
    );
  }

  Group copyWith({
    String? id,
    String? name,
    List<String>? memberIds,
    List<String>? taskIds,
    Map<String, int>? points,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      memberIds: memberIds ?? this.memberIds,
      taskIds: taskIds ?? this.taskIds,
      points: points ?? this.points,
    );
  }
}