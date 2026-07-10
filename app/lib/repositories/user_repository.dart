import '../models/app_user.dart';
import '../services/firestore_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:cloud_firestore/cloud_firestore.dart';

class UserRepository {
  // ===== DEINE VARIABLEN =====
  final FirestoreService _firestoreService;
  AppUser? _user;

  // ===== KONSTRUKTOR (deine Version) =====
  UserRepository({required FirestoreService firestoreService})
      : _firestoreService = firestoreService;

  // ===== DEINE METHODEN (für lokalen Cache) =====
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

  // ===== METHODEN DER KOLLEGEN (für Echtzeit-Daten) =====
  
  // Alle Users als Stream (Echtzeit)
  Stream<List<AppUser>> getUsersStream() {
    return _firestoreService.getUsersStream();
  }

  // User hinzufügen (verwendet deine createUser-Methode)
  Future<void> addUser(AppUser user) async {
    await createUser(user);
  }

  // User aktualisieren
  Future<void> updateUser(AppUser user) async {
    await _firestoreService.updateUser(user);
  }

  // User löschen
  Future<void> deleteUser(String userId) async {
    await _firestoreService.deleteUser(userId);
  }

  // Punkte hinzufügen
  Future<void> addPointsToUser(String userId, int points) async {
    await _firestoreService.addPointsToUser(userId, points);
  }
}