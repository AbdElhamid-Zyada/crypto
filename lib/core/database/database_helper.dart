import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'cryptotrade.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        method TEXT, -- 'email' or 'mobile'
        identifier TEXT UNIQUE,
        password TEXT
      )
    ''');
  }

  Future<bool> registerUser({
    required String method,
    required String identifier,
    required String password,
  }) async {
    try {
      final db = await database;
      await db.insert('users', {
        'method': method,
        'identifier': identifier,
        'password': password,
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> authenticateUser({
    required String identifier,
    required String password,
  }) async {
    final db = await database;
    final List<Map<String, dynamic>> users = await db.query(
      'users',
      where: 'identifier = ? AND password = ?',
      whereArgs: [identifier, password],
    );

    return users.isNotEmpty;
  }

  Future<Map<String, dynamic>?> getUser(String identifier) async {
    final db = await database;
    final List<Map<String, dynamic>> users = await db.query(
      'users',
      where: 'identifier = ?',
      whereArgs: [identifier],
    );

    return users.isNotEmpty ? users.first : null;
  }
}
