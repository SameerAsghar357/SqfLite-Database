// import 'package:path/path.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:sqflite/sqflite.dart';

// class Mydbhelper {
//   Database? db;

//   static final String MYDATABASE_NAME = 'mydatabase.db';
//   static final String TABLE_NAME = 'users';
//   static final String USERS_ID = 'id';
//   static final String USERS_NAME = 'name';
//   static final String USERS_AGE = 'age';

  

//   /// get database if exist else create it
//   Future<Database> getDB() async {
//     if (db != null) {
//       return db!;
//     } else {
//       return await getORcreateDb();
//     }
//   }

//   /// create database if not exists
//   Future<Database> getORcreateDb() async {
//     var dir = await getApplicationDocumentsDirectory();

//     String path = join(dir.path, MYDATABASE_NAME);

//     return openDatabase(
//       path,
//       version: 1,
//       onCreate: (db, version) async {
//         await db.execute('''
//           create table $TABLE_NAME(
//           $USERS_ID integer auto increment primary key,
//           $USERS_NAME text not null,
//           $USERS_AGE integer not null,
//           )
//         ''');
//       },
//     );
//   }

//   /// insert data into database
//   Future<bool> insertDB(String name, String age) async {
//     var db = await getDB();
//     var rowsEffected = await db.insert(TABLE_NAME, {
//       USERS_NAME: name,
//       USERS_AGE: age,
//     });

//     return rowsEffected > 0;
//   }

//   /// fetch data from database
//   Future<List<Map<String, dynamic>>> fetchDB() async {
//     var db = await getDB();
//     /// db.query => actual query in back -> SELECT * FROM (TABLE_NAME) -> & here * means all (all columns not rows)
//     List<Map<String, dynamic>> fetchedData = await db.query(TABLE_NAME);
//     return fetchedData;
//   }
// }
