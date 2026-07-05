import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class FirestoreService {
  final FirebaseFirestore _firestore;

  FirestoreService({FirebaseFirestore? firestore}) 
    : _firestore = firestore ?? FirebaseFirestore.instance;
  
  CollectionReference<Map<String, dynamic>> get _users => _firestore.collection('users');

  CollectionReference<Map<String, dynamic>> get _groups => _firestore.collection('groups');

  CollectionReference<Map<String, dynamic>> get _tasks => _firestore.collection('tasks');

  Future<void> createUser({
    required String userId,
    required String name,
  }) async {
    await _users.doc(userId).set({
      'name': name,
      'points': 0,
      'groupIds': <String>[],
    });
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getUser(String userId) async {
    return _users.doc(userId).get();
  }

  
  Future<String> createGroup({
    required String name,
    required String joinCode,
    required List<String> memberIds,
  }) async {
    final document = await _groups.add({
      'name': name,
      'joinCode': joinCode,
      'memberIds': memberIds,
    });

    return document.id;
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getGroup(String groupId) async {
    return _groups.doc(groupId).get();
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

  Future<void> markTaskAsCompleted(String taskId) async {
    await _tasks.doc(taskId).update({
      'isCompleted': true,
      'completedAt': FieldValue.serverTimestamp(),
    });
  }
}