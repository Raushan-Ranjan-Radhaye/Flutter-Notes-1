import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  //singleton
  DBHelper._();

  static final DBHelper getInstance = DBHelper._();

  ///table note
  static final String TABLE_NOTE = "note";
  static final String COLUMN_NOTE_SNO = "s_no";
  static final String COLUMN_NOTE_TITLE = "title";
  static final String COLUMN_NOTE_DESC = "desc";

  ///
  Database? myDB; // iska ? matylab hai ki ye null ho ga

  // Databases are Opened  if Exits then else craete db

  Future<Database> getDB() async {
    myDB ??= await openDB();
    return myDB!;

    //     if (myDB != null) {
    //       return myDB!;
    //     } else {
    //       myDB = openDB();
    //       return myDB!;
    //     }
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();

    String dbPath = join(appDir.path, "noteDB.db");

    return await openDatabase(
      dbPath,
      onCreate: (db, version) {
        ///Create all yours Tables here
        db.execute(
          "create table $TABLE_NOTE ($COLUMN_NOTE_SNO integer primary key autoincrement, $COLUMN_NOTE_TITLE text, $COLUMN_NOTE_DESC text)",
        );
        //
        //
        //
        //
      },
      version: 1,
    );
  }

  /// all quereies
  Future<bool> addNote({required String mtitle, required String mdesc}) async {
    var db = await getDB();

    int rowsEffected = await db.insert(TABLE_NOTE, {
      COLUMN_NOTE_TITLE: mtitle,
      COLUMN_NOTE_DESC: mdesc,
    });

    return rowsEffected > 0;
  }
///reading all data
  Future<List<Map<String, dynamic>>> getAllNotes() async {
    var db = await getDB();
    List<Map<String, dynamic>> mdata = await db.query(TABLE_NOTE);
    return mdata;
  }
}
