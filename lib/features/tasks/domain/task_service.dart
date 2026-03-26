import 'package:todo_list_flutter/data/repositories/task_repository.dart';
import 'package:todo_list_flutter/model/task.dart';
import 'package:todo_list_flutter/model/task_status.dart';

class TaskValidationException implements Exception {
  final String field;
  final String message;

  TaskValidationException(this.field, this.message);
}

class TaskService {
  final TaskRepository _repository;

  TaskService({TaskRepository? repository})
    : _repository = repository ?? TaskRepository();

  Future<int> createTask({
    required String name,
    String? description,
    required status,
    required DateTime dueDate,
  }) async {
    DateTime now = DateTime.now();
    DateTime tomorrow = DateTime(now.year, now.month, now.day + 1);
    DateTime normalize(DateTime d) => DateTime(d.year, d.month, d.day);

    final dueDateOnly = normalize(dueDate);
    final trimmedName = name.trim();

    if (trimmedName.isEmpty || trimmedName.length < 3) {
      throw TaskValidationException('name', 'Task name must be 3+ characters');
    }

    if (dueDateOnly.isBefore(tomorrow)) {
      throw TaskValidationException(
        'dueDate',
        'Due date must be at least tomorrow',
      );
    }

    final task = Task(
      name: trimmedName,
      description: description?.trim(),
      status: status,
      dueDate: dueDate,
    );

    return await _repository.insertTask(task.toMap());
  }

  Future<List<Task>> getTasks() async {
    final maps = await _repository.getAllTasks();
    var tasks = maps.map((map) => Task.fromMap(map)).toList();

    return tasks;
  }

  Future<void> toggleTaskStatus(Task task) async {
    final newStatus = task.status == TaskStatus.completed
        ? TaskStatus.pending
        : TaskStatus.completed;

    final updatedTask = task.copyWith(status: newStatus);

    await _repository.updateTask(updatedTask);
  }
}
