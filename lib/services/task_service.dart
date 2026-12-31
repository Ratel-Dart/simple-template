import 'package:template/dtos/task.dart';

class TaskService {
  final List<Task> _tasks = [];

  List<Task> all() => List.unmodifiable(_tasks);

  Task? find(int id) => _tasks.where((task) => task.id == id).firstOrNull;

  Task create(String title) {
    final task = Task(id: _tasks.length + 1, title: title);
    _tasks.add(task);
    return task;
  }
}
