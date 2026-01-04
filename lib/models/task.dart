class Task {
  final String taskName;
  final List<int> priority;
  DateTime? completed;

  Task({required this.taskName, required this.priority, this.completed});

  Task copyWith({String? taskName, List<int>? priority, DateTime? completed}) {
    return Task(
      taskName: taskName ?? this.taskName,
      priority: priority ?? this.priority,
      completed: completed ?? this.completed,
    );
  }
}
