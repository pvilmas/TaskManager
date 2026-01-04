import 'dart:math';

import 'package:task_manager/models/task.dart';

class Board {
  final List<Task> pendingTasks;
  final List<Task> completedTasks;
  int maxPriority;

  Board({
    required this.pendingTasks,
    required this.completedTasks,
    this.maxPriority = 0,
  });

  void printPendingTasks() {
    for (final task in pendingTasks) {
      print(task.taskName);
    }
  }

  void printCompletedTasks() {
    for (final task in completedTasks) {
      print(task.taskName);
    }
  }

  Task getByName(String taskName) {
    final task = pendingTasks.where((t) => t.taskName == taskName).first;
    return task;
  }

  void addPendingTask(Task task) {
    pendingTasks.add(task);
    maxPriority += 1;
  }

  void addCompleteTask(Task task) => completedTasks.add(task);

  void removePendingTask(Task task) => pendingTasks.remove(task);

  void addPriority(int priority, Task task) => task.priority.add(priority);

  void moveToComplete(Task task) {
    addCompleteTask(task);
    removePendingTask(task);
  }

  Task get nextTask {
    final nextPriority = Random().nextInt(maxPriority - 1) + 1;
    final task = pendingTasks.singleWhere(
      (t) => t.priority.contains(nextPriority),
    );
    return task;
  }

  void markAsCompleted(Task task) {
    task.completed = DateTime.now();
    moveToComplete(task);
    List<int> priorities = task.priority;
    if (pendingTasks.isEmpty) return;
    for (int priority in priorities) {
      pendingTasks.sort(
        (a, b) => a.priority.length.compareTo(b.priority.length),
      );
      pendingTasks.first.priority.add(priority);
    }
  }
}
