import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB("notes_app.db");
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE users (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      username TEXT NOT NULL UNIQUE,
      passwordHash TEXT NOT NULL
    )
    ''');

    // utilisateur par défaut : admin / admin123
    final passwordHash = sha256.convert(utf8.encode("admin123")).toString();
    await db.insert("users", {
      "username": "admin",
      "passwordHash": passwordHash,
    });
  }

  // Vérifier connexion
  Future<bool> login(String username, String password) async {
    final db = await instance.database;
    final passwordHash = sha256.convert(utf8.encode(password)).toString();

    final result = await db.query(
      "users",
      where: "username = ? AND passwordHash = ?",
      whereArgs: [username, passwordHash],
    );

    return result.isNotEmpty;
  }
}
