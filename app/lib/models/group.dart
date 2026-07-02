class Group {
  final String id;
  final String name;
  final List<String> memberIds;   // Referenzen auf User-IDs
  final List<String> taskIds;     // alle Aufgaben-IDs der Gruppe
  final Map<String, int> punkte;  // memberId → Punktestand (für Ranking)
 
  const Group({
    required this.id,
    required this.name,
    required this.memberIds,
    required this.taskIds,
    required this.punkte,
  });
}
 