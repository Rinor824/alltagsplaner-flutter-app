import '../models/group.dart';
import '../services/firestore_service.dart';
import '../models/app_user.dart';

class GroupRepository {
  GroupRepository({required FirestoreService firestoreService})
      : _firestoreService = firestoreService;

  final FirestoreService _firestoreService;

  Group? _group;

  List<AppUser> _members = [];

  Group? getGroup() {
    return _group;
  }

  List<AppUser> getMembers() {
    return _members;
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

  Future<void> loadMembers() async {
    if (_group == null) {
      _members = [];
      return;
    }
    _members = await _firestoreService.getUsersByIds(_group!.memberIds);
  }
}