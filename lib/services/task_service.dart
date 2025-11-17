import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class TaskService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Add a new task
  Future<void> addTask(Task task) async {
    await _db.collection('tasks').add(task.toMap());
  }

  // Update an existing task
  Future<void> updateTask(Task task) async {
    if (task.id != null) {
      await _db.collection('tasks').doc(task.id).update(task.toMap());
    }
  }

  // Delete a task
  Future<void> deleteTask(String id) async {
    await _db.collection('tasks').doc(id).delete();
  }

  // Stream tasks for real-time updates (filter by sharedWith email or userId)
  Stream<List<Task>> getTasks(String userIdOrEmail) {
    return _db
        .collection('tasks')
        .where('sharedWith', arrayContains: userIdOrEmail)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => Task.fromMap(doc.data(), doc.id))
        .toList());
  }
}
