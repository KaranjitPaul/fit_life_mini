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

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'fitlife.db');

    return await openDatabase(
      path,
      version: 2,

      onCreate: (db, version) async {
        // USERS TABLE
        await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE COLLATE NOCASE,
        password_hash TEXT NOT NULL
      )
    ''');

        // WORKOUTS TABLE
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

        // INDEX FOR FASTER OWNER-BASED QUERIES
        await db.execute('''
      CREATE INDEX idx_workouts_owner_date
      ON workouts(owner_id, date)
    ''');
      },

      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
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

  Future<int> insertWorkout(Map<String, dynamic> workout) async {
    final db = await database;
    return await db.insert('workouts', workout);
  }

  // DELETE WORKOUT (scoped to its owner, so one user can never delete another's)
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
}
