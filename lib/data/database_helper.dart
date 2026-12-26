import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// SQLite persistence helper for uploaded study files, calendar events, and last studied state.
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('lawstudy.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';

    await db.execute('''
CREATE TABLE files (
  id $idType,
  subject_code $textType,
  file_path $textType,
  summary TEXT,
  uploaded_at $textType
)
''');

    await db.execute('''
CREATE TABLE events (
  id $idType,
  title $textType,
  description $textType,
  event_date $textType
)
''');

    await _ensureLastStudiedTable(db);
  }

  Future<void> _ensureLastStudiedTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS last_studied (
        id INTEGER PRIMARY KEY,
        subject_code TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertFile(Map<String, dynamic> row) async {
    final db = await instance.database;
    return db.insert('files', row);
  }

  Future<List<Map<String, dynamic>>> getFilesBySubject(
    String subjectCode,
  ) async {
    final db = await instance.database;
    return db.query(
      'files',
      where: 'subject_code = ?',
      whereArgs: [subjectCode],
      orderBy: 'uploaded_at DESC',
    );
  }

  Future<int> deleteFile(int id) async {
    final db = await instance.database;
    return db.delete('files', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> insertEvent(Map<String, dynamic> row) async {
    final db = await instance.database;
    return db.insert('events', row);
  }

  Future<List<Map<String, dynamic>>> getEvents() async {
    final db = await instance.database;
    return db.query('events', orderBy: 'event_date ASC');
  }

  Future<int> deleteEvent(int id) async {
    final db = await instance.database;
    return db.delete('events', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> setLastStudied(String subjectCode) async {
    final db = await instance.database;
    await _ensureLastStudiedTable(db);

    await db.delete('last_studied');
    await db.insert('last_studied', {
      'subject_code': subjectCode,
      'updated_at': DateTime.now().toIso8601String(),
    });
  }

  Future<String?> getLastStudied() async {
    final db = await instance.database;
    try {
      await _ensureLastStudiedTable(db);
      final result = await db.query('last_studied', limit: 1);
      if (result.isNotEmpty) {
        return result.first['subject_code'] as String?;
      }
    } catch (_) {
      // Table might not exist yet
    }
    return null;
  }

  Future<void> close() async {
    final db = await instance.database;
    await db.close();
  }
}
