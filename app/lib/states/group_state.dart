import 'package:flutter/foundation.dart';
import '../models/group.dart';
import '../repositories/group_repository.dart';

class GroupState extends ChangeNotifier {
  GroupState({required GroupRepository groupRepository})
      : _groupRepository = groupRepository;

  final GroupRepository _groupRepository;

  Group? get group => _groupRepository.getGroup();

  void addGroup(Group group) {
    _groupRepository.addGroup(group);
    notifyListeners();
  }
}