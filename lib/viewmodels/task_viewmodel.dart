import '../models/task_model.dart';
import '../services/task_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



class TaskViewModel extends StateNotifier<List<Task>> {
  final TaskService _taskService;

  TaskViewModel(this._taskService) : super([]);

  // Load tasks in real-time
  void loadTasks(String userEmail) {
    _taskService.getTasks(userEmail).listen((taskList) {
      state = taskList; // replace state
    });
  }

  Future<void> addTask(Task task) async {
    await _taskService.addTask(task);
  }

  Future<void> updateTask(Task task) async {
    await _taskService.updateTask(task);
  }

  Future<void> deleteTask(Task task) async {
    if (task.id != null) {
      await _taskService.deleteTask(task.id!);
    }
  }
}



