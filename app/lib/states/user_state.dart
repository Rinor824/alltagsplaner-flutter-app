import '../repositories/user_repository.dart';
import '../models/app_user.dart';
import 'package:flutter/foundation.dart';

class UserState extends ChangeNotifier {
  UserState({required UserRepository userRepository})
      : _userRepository = userRepository;

  final UserRepository _userRepository;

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
}
