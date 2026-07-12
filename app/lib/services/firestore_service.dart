import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';
import '../models/app_user.dart';
import '../models/group.dart';

class FirestoreService {
  final FirebaseFirestore _firestore;

  FirestoreService({FirebaseFirestore? firestore}) 
    : _firestore = firestore ?? FirebaseFirestore.instance;
  
  CollectionReference<Map<String, dynamic>> get _users => _firestore.collection('users');

  CollectionReference<Map<String, dynamic>> get _groups => _firestore.collection('groups');

  CollectionReference<Map<String, dynamic>> get _tasks => _firestore.collection('tasks');

  Future<void> createUser(AppUser user) async {
    await _users.doc(user.id).set(user.toMap());
  }

  Future<AppUser?> getUser(String userId) async {
    final document = await _users.doc(userId).get();

    if (!document.exists || document.data() == null) {
      return null;
    }

    return AppUser.fromMap(document.id, document.data()!);
  }

  Future<List<AppUser>> getUsersByIds(List<String> userIds) async {
    final users = <AppUser>[];
    for (final id in userIds) {
      final user = await getUser(id);
      if (user != null) {
        users.add(user);
      }
    }
    return users;
  }

  Future<String> createGroup(Group group) async {
    final document = await _groups.add(group.toMap());
    return document.id;
  }

  Future<Group?> getFirstGroup() async {
    final snapshot = await _groups.limit(1).get();
    if (snapshot.docs.isEmpty) {
      return null;
    }
    final document = snapshot.docs.first;
    return Group.fromMap(document.id, document.data());
  }

  Future<String> createTask(Task task) async {
    final document = await _firestore.collection('tasks').add(task.toMap());
    return document.id;
  }

  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> getTasksForGroup(
    String groupId,
  ) async {
    final snapshot = await _tasks
        .where('groupId', isEqualTo: groupId)
        .orderBy('dueDate')
        .get();

    return snapshot.docs;
  }

  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> getTasksForUser(
    String userId,
  ) async {
    final snapshot = await _tasks
        .where('assignedUserId', isEqualTo: userId)
        .orderBy('dueDate')
        .get();

    return snapshot.docs;
  }

 // firestore_service.dart
Future<void> markTaskAsCompleted(String taskId, String userId, int points) async {
  await _tasks.doc(taskId).update({
    'isCompleted': true,
    'completedAt': FieldValue.serverTimestamp(),
  });
  
  // 🔥 Punkte gehen an userId (das ist assignedUserId)
  await _users.doc(userId).update({
    'points': FieldValue.increment(points),
  });
}
  
  // Alle Users als Stream (Echtzeit)
  Stream<List<AppUser>> getUsersStream() {
    return _users.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return AppUser.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  // User aktualisieren
  Future<void> updateUser(AppUser user) async {
    await _users.doc(user.id).update(user.toMap());
  }

  // User löschen
  Future<void> deleteUser(String userId) async {
    await _users.doc(userId).delete();
  }

  // Punkte hinzufügen
  Future<void> addPointsToUser(String userId, int points) async {
    await _users.doc(userId).update({
      'points': FieldValue.increment(points),
    });
  }
   // ===== MITGLIEDER =====
  
  // Mitglied zur Gruppe hinzufügen
  Future<void> addMemberToGroup(String groupId, String userId) async {
    await _groups.doc(groupId).update({
      'memberIds': FieldValue.arrayUnion([userId]),
    });
  }

  // ===== AUFGABEN =====
  
  // Aufgabe einem User zuweisen
  Future<void> assignTaskToUser(String taskId, String userId) async {
    await _tasks.doc(taskId).update({
      'assignedUserId': userId,
    });
  }
    // 🔥 Stream für die erste Gruppe (Echtzeit)
  Stream<Group?> watchFirstGroup() {
    return _groups.limit(1).snapshots().map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return null;
      }
      final doc = snapshot.docs.first;
      return Group.fromMap(doc.id, doc.data());
    });
  }
    // 🔥 Stream für Tasks einer Gruppe (Echtzeit)
  Stream<List<QueryDocumentSnapshot<Map<String, dynamic>>>> watchTasksForGroup(
    String groupId,
  ) {
    return _tasks
        .where('groupId', isEqualTo: groupId)
        .orderBy('dueDate')
        .snapshots()
        .map((snapshot) => snapshot.docs);
  }

  Future<void> updateTask(Task task) async {
    await _tasks.doc(task.id).update(task.toMap());
    }
}