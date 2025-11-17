import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp/viewmodels/task_viewmodel.dart';
import '../services/task_service.dart';
import '../models/task_model.dart';


/// Provider for TaskService
final taskServiceProvider = Provider<TaskService>((ref) => TaskService());

/// Provider for TaskViewModel (StateNotifier)
final taskViewModelProvider =
StateNotifierProvider<TaskViewModel, List<Task>>((ref) {
  final service = ref.read(taskServiceProvider);
  final taskViewModel = TaskViewModel(service);
  return taskViewModel;
});
