import '../models/app_user.dart';
import '../services/firestore_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserRepository {
  UserRepository({required FirestoreService firestoreService})
      : _firestoreService = firestoreService;

      final FirestoreService _firestoreService;

      AppUser? _user;

      Future<void> createUser(AppUser user) async {
        await _firestoreService.createUser(user);
        _user = user;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('currentUserId', user.id);
      }

      AppUser? getCurrentUser() {
        return _user;
      }

      Future<void> loadUser(String userId) async {
        _user = await _firestoreService.getUser(userId);
      }

      Future<void> loadSavedUser() async {
        final prefs = await SharedPreferences.getInstance();
        final savedId = prefs.getString('currentUserId');
        if (savedId == null) return;
        await loadUser(savedId);
      }
}