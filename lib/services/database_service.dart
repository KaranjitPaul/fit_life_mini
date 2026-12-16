import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._internal();

  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();

    return _database!;
  }

  // WORKOUTS TABLE (used by onCreate and by the v1 -> v2 upgrade)
  Future<void> _createWorkoutsTable(Database db) async {
    await db.execute('''
      CREATE TABLE workouts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        owner_id TEXT NOT NULL,
        title TEXT NOT NULL,
        type TEXT NOT NULL,
        duration INTEGER NOT NULL,
        calories INTEGER NOT NULL,
        date TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_workouts_owner_date
      ON workouts(owner_id, date)
    ''');
  }

  // REMINDERS TABLE (used by onCreate and by the v2 -> v3 upgrade)
  Future<void> _createRemindersTable(Database db) async {
    await db.execute('''
      CREATE TABLE reminders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        owner_id TEXT NOT NULL,
        title TEXT NOT NULL,
        hour INTEGER NOT NULL,
        minute INTEGER NOT NULL,
        days TEXT NOT NULL,
        is_enabled INTEGER NOT NULL DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_reminders_owner
      ON reminders(owner_id)
    ''');
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'fitlife.db');

    return await openDatabase(
      path,
      version: 3,

      // Fresh installs: create everything.
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE COLLATE NOCASE,
            password_hash TEXT NOT NULL
          )
        ''');

        await _createWorkoutsTable(db);
        await _createRemindersTable(db);
      },

      // Existing installs: add only what is missing.
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _createWorkoutsTable(db);
        }

        if (oldVersion < 3) {
          await _createRemindersTable(db);
        }
      },
    );
  }

  // INSERT USER

  Future<int> insertUser(Map<String, dynamic> user) async {
    final db = await database;

    return await db.insert('users', user);
  }

  // GET USER BY EMAIL

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final db = await database;

    final result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email.trim()],
    );

    if (result.isNotEmpty) {
      return result.first;
    }

    return null;
  }

  // GET USER BY ID

  Future<Map<String, dynamic>?> getUserById(int id) async {
    final db = await database;

    final result = await db.query('users', where: 'id = ?', whereArgs: [id]);

    if (result.isNotEmpty) {
      return result.first;
    }

    return null;
  }

  // INSERT WORKOUT

  Future<int> insertWorkout(Map<String, dynamic> workout) async {
    final db = await database;

    return await db.insert('workouts', workout);
  }

  // DELETE WORKOUT (scoped to its owner)

  Future<int> deleteWorkout(int id, String ownerId) async {
    final db = await database;

    return await db.delete(
      'workouts',
      where: 'id = ? AND owner_id = ?',
      whereArgs: [id, ownerId],
    );
  }

  // UPDATE WORKOUT (scoped to its owner)

  Future<int> updateWorkout(
    int id,
    String ownerId,
    Map<String, dynamic> values,
  ) async {
    final db = await database;

    return await db.update(
      'workouts',
      values,
      where: 'id = ? AND owner_id = ?',
      whereArgs: [id, ownerId],
    );
  }

    // GET REMINDERS (earliest time first)

  Future<List<Map<String, dynamic>>> getReminders(String ownerId) async {
    final db = await database;

    return await db.query(
      'reminders',
      where: 'owner_id = ?',
      whereArgs: [ownerId],
      orderBy: 'hour ASC, minute ASC, id ASC',
    );
  }

  // INSERT REMINDER

  Future<int> insertReminder(Map<String, dynamic> reminder) async {
    final db = await database;

    return await db.insert('reminders', reminder);
  }

  // UPDATE REMINDER (scoped to its owner)

  Future<int> updateReminder(
    int id,
    String ownerId,
    Map<String, dynamic> values,
  ) async {
    final db = await database;

    return await db.update(
      'reminders',
      values,
      where: 'id = ? AND owner_id = ?',
      whereArgs: [id, ownerId],
    );
  }

  // DELETE REMINDER (scoped to its owner)

  Future<int> deleteReminder(int id, String ownerId) async {
    final db = await database;

    return await db.delete(
      'reminders',
      where: 'id = ? AND owner_id = ?',
      whereArgs: [id, ownerId],
    );
  }
}
