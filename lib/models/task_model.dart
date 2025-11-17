class Task {
  String? id;
  String title;
  String description;
  bool completed;
  List<String> sharedWith; // emails or userIds

  Task({
    this.id,
    required this.title,
    required this.description,
    this.completed = false,
    this.sharedWith = const [],
  });

  // Convert Firestore document to Task
  factory Task.fromMap(Map<String, dynamic> map, String docId) {
    return Task(
      id: docId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      completed: map['completed'] ?? false,
      sharedWith: List<String>.from(map['sharedWith'] ?? []),
    );
  }

  // Convert Task to Firestore document
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'completed': completed,
      'sharedWith': sharedWith,
    };
  }
}
