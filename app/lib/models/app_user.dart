class AppUser{
  final String id;
  final String name;
  final int points;
  final List<String> taskIds;

  const AppUser({
    required this.id,
    required this.name,
    this.points = 0,
    this.taskIds = const []
  });

 Map<String, dynamic> toMap(){
    return{
      'name': name,
      'taskIds': taskIds,
      'points': points,
    };
  }

  factory AppUser.fromMap(String id, Map<String, dynamic> map) {
    return AppUser(
      id: id,
      name: map['name'] ?? '',
      taskIds: List<String>.from(map['groupId'] ?? ''),
      points: map['points'] ?? 0,
      );
  }
}