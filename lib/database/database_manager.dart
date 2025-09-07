import '../modele/redacteur.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseManager {
  static final DatabaseManager instance = DatabaseManager._init();
  static Database? _database;

  DatabaseManager._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('redacteurs.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE redacteur (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nom TEXT NOT NULL,
      prenom TEXT NOT NULL,
      email TEXT NOT NULL
    )
    ''');
  }

  // 🔹 Ajouter un rédacteur
  Future<int> insertRedacteur(Redacteur redacteur) async {
    final db = await instance.database;
    return await db.insert('redacteur', redacteur.toMap());
  }

  // 🔹 Lire tous les rédacteurs
  Future<List<Redacteur>> getAllRedacteurs() async {
    final db = await instance.database;
    final result = await db.query('redacteur');
    return result.map((map) => Redacteur.fromMap(map)).toList();
  }

  // 🔹 Mettre à jour un rédacteur
  Future<int> updateRedacteur(Redacteur redacteur) async {
    final db = await instance.database;
    return await db.update(
      'redacteur',
      redacteur.toMap(),
      where: 'id = ?',
      whereArgs: [redacteur.id],
    );
  }

  // 🔹 Supprimer un rédacteur
  Future<int> deleteRedacteur(int id) async {
    final db = await instance.database;
    return await db.delete(
      'redacteur',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
