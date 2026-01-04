import 'package:capp/capp.dart';
import 'package:task_manager/models/board.dart';
import 'package:task_manager/models/task.dart';

final board = Board(pendingTasks: [], completedTasks: []);

void main([List<String> args = const []]) {
  var app = CappManager(
    main: CappController(
      '',
      options: [
        CappOption(name: 'help', shortName: 'h', description: 'Show help'),
      ],
      run: (c) async {
        if (c.existsOption('help')) {
          return CappConsole(c.manager.getHelp());
        } else {
          return handler(c);
        }
      },
    ),
    args: args,
    controllers: [CappController('handler', options: [], run: handler)],
  );

  app.process();
}

enum Options {
  addPendingTask('Add new pending task'),
  drawTask('Draw next task'),
  removePendingTask('Remove pending task'),
  markCompleted('Mark task as completed'),
  viewPendingTasks('View pending tasks'),
  viewCompletedTasks('View completed tasks'),
  help('Help'),
  exit('Exit');

  final String displayName;

  const Options(this.displayName);

  static Options? fromDisplayName(String displayName) =>
      values.where((o) => o.displayName == displayName).firstOrNull;
}

Future<CappConsole> handler(CappController controller) async {
  final select = CappConsole.select(
    "What do you want to do today?",
    Options.values.map((v) => v.displayName).toList(),
  );

  switch (Options.fromDisplayName(select)) {
    case null:
      break;
    case Options.addPendingTask:
      final taskName = CappConsole.read(
        'Enter the task you want to add:',
        isRequired: true,
      );
      board.addPendingTask(
        Task(taskName: taskName, priority: [board.maxPriority + 1]),
      );
      board.printPendingTasks();
    case Options.drawTask:
      final nextTask = board.nextTask;
      CappConsole.write(
        'Your next task is: ${nextTask.taskName}',
        CappColors.success,
      );
    case Options.removePendingTask:
      final taskName = CappConsole.read(
        'Enter the task you want to remove:',
        isRequired: true,
      );
      final task = board.getByName(taskName);
      board.removePendingTask(task);
    case Options.markCompleted:
      final selection = CappConsole.select(
        'Select a task to mark as completed:',
        board.pendingTasks.map((t) => t.taskName).toList(),
      );
      final selectedTask = board.getByName(selection);
      board.markAsCompleted(selectedTask);
    case Options.viewPendingTasks:
      board.printPendingTasks();
    case Options.viewCompletedTasks:
      board.printCompletedTasks();
    case Options.help:
      CappConsole.write(controller.manager.getHelp());
    case Options.exit:
      return CappConsole('Exit!');
  }

  return handler(controller);
}
