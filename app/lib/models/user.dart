class User{
  final String id;
  final String name;
  final int points;
  final List<String> taskIds;

  const User({
    required this.id,
    required this.name,
    this.points = 0,
    this.taskIds = const []
  });
}