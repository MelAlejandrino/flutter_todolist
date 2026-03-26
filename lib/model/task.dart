import 'package:todo_list_flutter/model/task_status.dart';

class Task {
  static const String table = 'tasks';

  static const String colId = 'id';
  static const String colName = 'name';
  static const String colDescription = 'description';
  static const String colStatus = 'status';
  static const String colDueDate = 'due_date';

  final int? id;
  final String name;
  final String? description;
  final TaskStatus status;
  final DateTime dueDate;

  Task({
    this.id,
    required this.name,
    this.description,
    required this.status,
    required this.dueDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'status': status.index,
      'due_date': dueDate.toIso8601String(),
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map[colId] as int?,
      name: map[colName] as String,
      description: map[colDescription] as String?,
      status: TaskStatusMapper.fromValue(map[colStatus] as String),
      dueDate: DateTime.parse(map[colDueDate] as String),
    );
  }

  Task copyWith({
    int? id,
    String? name,
    String? description,
    TaskStatus? status,
    DateTime? dueDate,
  }) {
    return Task(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      status: status ?? this.status,
      dueDate: dueDate ?? this.dueDate,
    );
  }
}
