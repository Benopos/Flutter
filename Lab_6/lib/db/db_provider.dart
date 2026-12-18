import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBProvider {
  DBProvider._();

  static final DBProvider db = DBProvider._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, 'bmi.db');
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute("""
      CREATE TABLE BmiHistory(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        weight REAL,
        height REAL,
        bmi REAL,
        verdict TEXT,
        date TEXT
      );
    """);
  }

  Future<void> addBmi(Map<String, dynamic> record) async {
    Database db = await this.database;
    await db.insert('BmiHistory', record);
  }

  Future<List<Map<String, dynamic>>> getAllBmi() async {
    Database db = await this.database;
    final List<Map<String, dynamic>> data = await db.query('BmiHistory');
    return data;
  }

  Future<int> deleteBmi(int id) async {
    Database db = await this.database;
    return await db.delete('BmiHistory', where: 'id = ?', whereArgs: [id]);
  }
}