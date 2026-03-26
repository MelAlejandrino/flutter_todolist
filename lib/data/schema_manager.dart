import 'package:sqflite/sqflite.dart';

class SchemaManager {
  static Future<void> createTasksTable(Database db) async {
    await db.execute('''
      CREATE TABLE tasks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT,
        status TEXT NOT NULL,
        due_date DATE NOT NULL
      )
    ''');
  }
}
