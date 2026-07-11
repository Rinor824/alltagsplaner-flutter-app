import '../repositories/user_repository.dart';
import '../models/app_user.dart';
import 'package:flutter/foundation.dart';

class UserState extends ChangeNotifier {
  final UserRepository _userRepository;
  List<AppUser> _users = [];

  UserState({required UserRepository userRepository})
      : _userRepository = userRepository {
    _userRepository.getUsersStream().listen((users) {
      _users = users;
      notifyListeners();
    });
  }

  AppUser? get user => _userRepository.getCurrentUser();

  Future<void> createUser(AppUser user) async {
    await _userRepository.createUser(user);
    notifyListeners();
  }

  Future<void> loadUser(String userId) async {
    await _userRepository.loadUser(userId);
    notifyListeners();
  }

  Future<void> loadSavedUser() async {
    await _userRepository.loadSavedUser();
    notifyListeners();
  }

  // 🔥 NEU: User manuell aktualisieren (falls Stream nicht sofort triggert)
  Future<void> refreshUser() async {
    final currentUser = _userRepository.getCurrentUser();
    if (currentUser != null) {
      await _userRepository.loadUser(currentUser.id);
      notifyListeners();
    }
  }

  List<AppUser> get users => _users;

  AppUser? getUserById(String id) {
    try {
      return _users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }

  List<AppUser> getUsersForGroup(String groupId) {
    return _users;
  }

  List<AppUser> getRanking() {
    return List<AppUser>.from(_users)
      ..sort((a, b) => b.points.compareTo(a.points));
  }

  Future<void> addUser(AppUser user) async {
    await _userRepository.addUser(user);
  }

  Future<void> updateUser(AppUser user) async {
    await _userRepository.updateUser(user);
  }

  Future<void> deleteUser(String userId) async {
    await _userRepository.deleteUser(userId);
  }

  Future<void> addPointsToUser(String userId, int points) async {
    await _userRepository.addPointsToUser(userId, points);
  }
}