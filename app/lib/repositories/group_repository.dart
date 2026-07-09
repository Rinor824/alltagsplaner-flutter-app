import '../models/group.dart';
import '../services/firestore_service.dart';

class GroupRepository {
  GroupRepository({required FirestoreService firestoreService})
      : _firestoreService = firestoreService;

  final FirestoreService _firestoreService;

  Group? _group;

  Group? getGroup() {
    return _group;
  }

  Future<void> addGroup(Group group) async {
    final firestoreID = await _firestoreService.createGroup(group);
    _group = Group(
      id: firestoreID,
      name: group.name,
      memberIds: group.memberIds,
      taskIds: group.taskIds,
      points: group.points,
    );
  }

  Future<void> loadGroup() async {
    final group = await _firestoreService.getFirstGroup();
    _group = group;
  }
}