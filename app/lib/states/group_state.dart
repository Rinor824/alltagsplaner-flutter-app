import 'package:flutter/foundation.dart';
import '../models/group.dart';
import '../repositories/group_repository.dart';
import '../models/app_user.dart';

class GroupState extends ChangeNotifier {
  GroupState({required GroupRepository groupRepository})
      : _groupRepository = groupRepository;

  final GroupRepository _groupRepository;

  Group? get group => _groupRepository.getGroup();

  List<AppUser> get members => _groupRepository.getMembers();

  Future<void> addGroup(Group group) async {
    await _groupRepository.addGroup(group);
    notifyListeners();
  }

  Future<void> loadGroup() async {
    await _groupRepository.loadGroup();
    await _groupRepository.loadMembers();
    notifyListeners();
  }
}