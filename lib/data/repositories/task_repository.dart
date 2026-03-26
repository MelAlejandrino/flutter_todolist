import 'package:todo_list_flutter/data/database_helper.dart';
import 'package:todo_list_flutter/model/task.dart';

class TaskRepository {
  Future<int> insertTask(Map<String, dynamic> task) async {
    final db = await DatabaseHelper.instance.database;
    return await db.insert(Task.table, task);
  }

  Future<List<Map<String, dynamic>>> getAllTasks() async {
    final db = await DatabaseHelper.instance.database;
    return await db.query(Task.table);
  }

  Future<int> updateTask(Task task) async {
    final db = await DatabaseHelper.instance.database;
    return await db.update(
      Task.table,
      task.toMap(),
      where: '${Task.colId} = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> deleteTask(int id) async {
    final db = await DatabaseHelper.instance.database;
    return await db.delete(
      Task.table,
      where: '${Task.colId} = ?',
      whereArgs: [id],
    );
  }
}
