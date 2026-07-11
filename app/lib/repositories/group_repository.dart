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

  // 🔥 Stream für Echtzeit-Updates
  Stream<Group?> watchGroup() {
    return _firestoreService.watchFirstGroup();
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

  Future<void> addMemberToGroup(String groupId, String userId) async {
    await _firestoreService.addMemberToGroup(groupId, userId);
  }

  Future<void> loadMembersFor(Group? group) async {
    if (group == null) {
      _members = [];
      return;
    }
    _members = await _firestoreService.getUsersByIds(group.memberIds);
  }
}