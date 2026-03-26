import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_list_flutter/features/tasks/domain/task_service.dart';
import 'package:todo_list_flutter/features/tasks/state/task_list_notifier.dart';
import 'package:todo_list_flutter/model/task.dart';

final taskServiceProvider = Provider<TaskService>((ref) => TaskService());

final taskListProvider = AsyncNotifierProvider<TaskListNotifier, List<Task>>(
  () => TaskListNotifier(),
);
