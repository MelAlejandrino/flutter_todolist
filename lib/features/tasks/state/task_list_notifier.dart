import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_list_flutter/features/tasks/domain/task_service.dart';
import 'package:todo_list_flutter/model/task.dart';
import 'package:todo_list_flutter/model/task_status.dart';
import 'package:todo_list_flutter/features/tasks/state/task_providers.dart'; // import the single provider

class TaskListNotifier extends AsyncNotifier<List<Task>> {
  late final TaskService _service;

  @override
  Future<List<Task>> build() async {
    _service = ref.read(
      taskServiceProvider,
    ); // now correctly points to the single provider
    return _service.getTasks();
  }

  Future<void> loadTasks() async {
    state = const AsyncValue.loading();
    try {
      final tasks = await _service.getTasks();
      state = AsyncValue.data(tasks);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> toggleStatus(Task task) async {
    if (state is! AsyncData) return;
    final currentTasks = (state as AsyncData<List<Task>>).value;

    try {
      await _service.toggleTaskStatus(task);
      final updatedTasks = [
        for (final t in currentTasks)
          if (t.id == task.id)
            t.copyWith(
              status: t.status == TaskStatus.completed
                  ? TaskStatus.pending
                  : TaskStatus.completed,
            )
          else
            t,
      ];
      state = AsyncValue.data(updatedTasks);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addTask(Task task) async {
    try {
      await _service.createTask(
        name: task.name,
        description: task.description,
        status: task.status,
        dueDate: task.dueDate,
      );
      await loadTasks();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
