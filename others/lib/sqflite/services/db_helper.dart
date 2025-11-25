import 'package:others/sqflite/model/asgardian.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, 'asgard_db.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  void _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Asgardians (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        surname TEXT,
        age INTEGER,
        email TEXT
      )
    ''');
  }

  Future<int> insertAsgardian(Asgardian asgardian) async {
    final db = await database;
    return await db.insert(
      'Asgardians',
      asgardian.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Asgardian>> getAsgardians() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('Asgardians');

    return List.generate(maps.length, (i) {
      return Asgardian.fromMap(maps[i]);
    });
  }
}
