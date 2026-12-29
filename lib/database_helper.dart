import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // LOGIC: Singleton instance
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // LOGIC: Get database
  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await initDatabase();
    return _database!;
  }

  // LOGIC: Initialize database
  Future<Database> initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'goals.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  // LOGIC: Create goals table
  Future<void> _createDatabase(
    Database db,
    int version,
  ) async {
    await db.execute('''
      CREATE TABLE goals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        subject TEXT NOT NULL,
        hours INTEGER NOT NULL,
        done INTEGER NOT NULL
      )
    ''');
  }

  // LOGIC: Insert goal
  Future<int> insertGoal(Map<String, dynamic> goal) async {
    final db = await database;

    return await db.insert('goals', {
      'subject': goal['subject'],
      'hours': goal['hours'],
      'done': goal['done'] == true ? 1 : 0,
    });
  }

  // LOGIC: Get all goals
  Future<List<Map<String, dynamic>>> getGoals() async {
    final db = await database;

    final result = await db.query('goals');

    return result.map((goal) {
      return {
        'id': goal['id'],
        'subject': goal['subject'],
        'hours': goal['hours'],
        'done': goal['done'] == 1,
      };
    }).toList();
  }

  // LOGIC: Update goal
  Future<int> updateGoal(int id, bool done) async {
    final db = await database;

    return await db.update(
      'goals',
      {'done': done ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // LOGIC: Delete goal
  Future<int> deleteGoal(int id) async {
    final db = await database;

    return await db.delete(
      'goals',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}