import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task_model.dart';
import '../viewmodels/task_providers.dart';


class HomeView extends ConsumerStatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  final String currentUserEmail = "user@example.com";

  @override
  void initState() {
    super.initState();

    ref.read(taskViewModelProvider.notifier).loadTasks(currentUserEmail);
  }

  @override
  Widget build(BuildContext context) {
    // Watch the current task state (List<Task>)
    final tasks = ref.watch(taskViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("TODO List")),
      body: Column(
        children: [
          // Input fields to add a new task
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                ),
                TextField(
                  controller: _descController,
                  decoration: const InputDecoration(labelText: "Description"),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () async {
                    if (_titleController.text.isEmpty) return;

                    // Create a new task
                    final task = Task(
                      title: _titleController.text,
                      description: _descController.text,
                      sharedWith: [currentUserEmail], // For demo, share with self
                    );

                    // Add task via StateNotifier
                    await ref.read(taskViewModelProvider.notifier).addTask(task);

                    // Clear input fields
                    _titleController.clear();
                    _descController.clear();
                  },
                  child: const Text("Add Task"),
                ),
              ],
            ),
          ),

          const Divider(),

          // List of tasks
          Expanded(
            child: tasks.isEmpty
                ? const Center(child: Text("No tasks found"))
                : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return ListTile(
                  title: Text(task.title),
                  subtitle: Text(task.description),
                  trailing: Checkbox(
                    value: task.completed,
                    onChanged: (val) async {
                      task.completed = val ?? false;
                      await ref
                          .read(taskViewModelProvider.notifier)
                          .updateTask(task);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


