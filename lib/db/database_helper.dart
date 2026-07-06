// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
//
// class DatabaseHelper {
//   static final instance = DatabaseHelper._init();
//   static Database? _database;
//
//   DatabaseHelper._init();
//
//   Future<Database> get database async {
//     _database ??= await _initDB('app.db');
//     return _database!;
//   }
//
//   Future<Database> _initDB(String path) async {
//     final dbPath = await getDatabasesPath();
//     final fullPath = join(dbPath, path);
//
//     return await openDatabase(fullPath, version: 1,
//         onCreate: (db, version) async {
//           await db.execute('''
//       CREATE TABLE users(
//         id INTEGER PRIMARY KEY AUTOINCREMENT,
//         name TEXT,
//         username TEXT,
//         password TEXT
//       )
//       ''');
//
//           await db.execute('''
//       CREATE TABLE products(
//         id INTEGER PRIMARY KEY AUTOINCREMENT,
//         userId INTEGER,
//         name TEXT,
//         description TEXT,
//         image TEXT,
//         expiryDate TEXT
//       )
//       ''');
//         });
//   }
// }

//with add some filed
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    _database ??= await _initDB('app.db');
    return _database!;
  }

  Future<Database> _initDB(String path) async {
    final dbPath = await getDatabasesPath();
    final fullPath = join(dbPath, path);

    return await openDatabase(fullPath, version: 1,
        onCreate: (db, version) async {
          await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        username TEXT,
        password TEXT
      )
      ''');

          await db.execute('''
      CREATE TABLE products(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER,
        name TEXT,
        description TEXT,
        image TEXT,
        companyName TEXT,
        category TEXT,
        price REAL,
        usedPercentage REAL,
        expiryDate TEXT
      )
      ''');
        });
  }
}