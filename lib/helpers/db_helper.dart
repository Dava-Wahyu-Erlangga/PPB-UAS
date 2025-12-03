import 'dart:async';
import 'dart:io' show Platform;
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class DBHelper {
  DBHelper._privateConstructor();
  static final DBHelper instance = DBHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'trash2cash.db');
    // On desktop platforms (Windows/Linux/Mac) use the ffi implementation
    // to avoid MissingPluginException and to run SQLite via Dart FFI.
    DatabaseFactory dbFactory = databaseFactory;
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      dbFactory = databaseFactoryFfi;
    }

    return await dbFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(version: 1, onCreate: _onCreate),
    );
  }

  FutureOr<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        name TEXT,
        phone TEXT,
        createdAt TEXT
      )
    ''');
  }

  /// Register a new user.
  /// Returns the inserted row id on success, or throws an exception on error.
  Future<int> registerUser({
    required String email,
    required String password,
    String? name,
    String? phone,
  }) async {
    final db = await database;

    // Basic check for existing email
    final existing = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (existing.isNotEmpty) {
      throw Exception('Email already registered');
    }

    final now = DateTime.now().toIso8601String();
    final id = await db.insert('users', {
      'email': email,
      'password': password,
      'name': name,
      'phone': phone,
      'createdAt': now,
    });

    return id;
  }

  /// Attempt to login. Returns the user map on success or null when not found.
  Future<Map<String, dynamic>?> loginUser({
    required String email,
    required String password,
  }) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
      limit: 1,
    );

    if (result.isEmpty) return null;
    return result.first;
  }

  /// Reset password for a user (forgot password flow).
  /// Returns true if a row was updated.
  Future<bool> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final db = await database;
    final count = await db.update(
      'users',
      {'password': newPassword},
      where: 'email = ?',
      whereArgs: [email],
    );
    return count > 0;
  }

  /// Helper to fetch a user by email
  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final db = await database;
    final result = await db.query('users', where: 'email = ?', whereArgs: [email], limit: 1);
    return result.isNotEmpty ? result.first : null;
  }

  /// Close the database
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}

// NOTE:
// - Passwords are stored in plain text in this helper for simplicity.
//   For production apps, always hash/salt passwords (e.g. using bcrypt) and
//   consider adding email verification and secure password-reset flows.
