import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class Dbhelper {
  Dbhelper._();

  static final Dbhelper getInstance = Dbhelper._();

  static Database? myDB;

  static const String DB_NAME = 'mydatabase.db';
  static const String TABLE_NAME = 'students';
  static const String COLUMN_ID = 'id';
  static const String COLUMN_NAME = 'name';
  static const String COLUMN_AGE = 'age';

  /// db Open (path -> if exits then open else create db)
  Future<Database> getDB() async {
    // return myDB = myDB ?? await openDB(); // short method
    myDB ??= await openDB(); // 2nd short method
    return myDB!;

    // if (myDB != null) {
    //   return myDB!;
    // } else {
    //   return await openDB();
    // }
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, DB_NAME);

    return openDatabase(
      dbPath,
      version: 2, // bump version after schema change
      onCreate: (db, version) async {
        await db.execute('''
      CREATE TABLE $TABLE_NAME (
        $COLUMN_ID INTEGER PRIMARY KEY AUTOINCREMENT,
        $COLUMN_NAME TEXT,
        $COLUMN_AGE INTEGER
      )
      ''');
        print("Table created successfully");
      },
    );
  }

  /// all queries
  /// insertion
  Future<bool> addNote({required String title, required String desc}) async {
    var db = await getDB();
    int rowsEffected = await db.insert(TABLE_NAME, {
      COLUMN_NAME: title,
      COLUMN_AGE: desc,
    });

    return rowsEffected > 0;
  }

  /// reading all data = fetching
  Future<List<Map<String, dynamic>>> getAllNotes() async {
    var db = await getDB();
    List<Map<String, dynamic>> mData = await db.query(TABLE_NAME);
    return mData;
  }

  /// updating data in database
  Future<bool> updateDB({
    required String title,
    required String desc,
    required int id,
  }) async {
    var db = await getDB();

    var rowsEffected = await db.update(TABLE_NAME, {
      COLUMN_NAME: title,
      COLUMN_AGE: desc,
    }, where: '$COLUMN_ID = $id');
    return rowsEffected > 0;
  }

  Future<bool> deleteDB({
    required int id,
  }) async {
    var db = await getDB();

    var rowsEffected = await db.delete(TABLE_NAME, where: '$COLUMN_ID = $id');
    return rowsEffected > 0;
  }
}
