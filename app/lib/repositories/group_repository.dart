import '../models/group.dart';

class GroupRepository {
  Group? _group;

  Group? getGroup() {
    return _group;
  }

  void addGroup(Group group) {
    _group = group;
  }
}