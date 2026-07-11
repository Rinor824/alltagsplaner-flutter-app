import 'package:flutter/foundation.dart';
import '../models/group.dart';
import '../repositories/group_repository.dart';
import '../models/app_user.dart';

class GroupState extends ChangeNotifier {
  GroupState({required GroupRepository groupRepository})
      : _groupRepository = groupRepository {
    // 🔥 Stream für Echtzeit-Updates
    _groupRepository.watchGroup().listen((group) async {
      _group = group;
      await _groupRepository.loadMembersFor(group);
      notifyListeners();
    });
  }

  final GroupRepository _groupRepository;
  Group? _group;

  List<AppUser> get members => _groupRepository.getMembers();

  Group? get group => _group;

  Future<void> addGroup(Group group) async {
    await _groupRepository.addGroup(group);
    // Stream updated automatisch
  }

  Future<void> loadGroup() async {
    await _groupRepository.loadGroup();
    // Stream updated automatisch
  }

  Future<void> addMemberToGroup(String groupId, String userId) async {
    await _groupRepository.addMemberToGroup(groupId, userId);
    // Stream updated automatisch!
  }
}