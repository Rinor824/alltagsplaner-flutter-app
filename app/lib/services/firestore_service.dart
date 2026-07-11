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

  Future<void> markTaskAsCompleted(String taskId) async {
    await _tasks.doc(taskId).update({
      'isCompleted': true,
      'completedAt': FieldValue.serverTimestamp(),
    });
  }
}