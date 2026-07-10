class Group {
  final String id;
  final String name;
  final List<String> memberIds;   // Referenzen auf User-IDs
  final List<String> taskIds;     // alle Aufgaben-IDs der Gruppe
  final Map<String, int> points;  // memberId → Punktestand (für Ranking)
 
  const Group({
    required this.id,
    required this.name,
    required this.memberIds,
    required this.taskIds,
    required this.points,
  });

  Map<String, dynamic> toMap(){
    return{
      'name': name,
      'memberIds': memberIds,
      'taskIds': taskIds,
      'points': points,
    };
  }

  factory Group.fromMap(String id, Map<String, dynamic> map) {
    return Group(
      id: id,
      name: map['name'] ?? '',
      memberIds: List<String>.from(map['memberIds'] ?? []),
      taskIds: List<String>.from(map['taskIds'] ?? []),
      points: Map<String, int>.from(map['points'] ?? {}),
      );
  }
}