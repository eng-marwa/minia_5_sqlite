import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:minia_5_sqlite/db/db_constants.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();

  static final DbHelper instance = DbHelper._();

  Future<String> _getDbPath() async {
    String path = await getDatabasesPath(); //from sqflite package // inside app
    String dbPath = join(path, DbConstants.dbName); //path
    return dbPath;
  }

  Future<Database> getDbInstance() async {
    String path = await _getDbPath();
    return await openDatabase(
      path,
      version: DbConstants.dbVersion,
      onCreate: _onCreate,
      onConfigure: _onConfigure,
      onOpen: _onOpen,
      onUpgrade: _onUpgrade,
      onDowngrade: _onDowngrade,
      singleInstance: true,
    );
  }

  // Future<String> getSbFilePath() async {
  //   Directory directory= await getApplicationDocumentsDirectory();// path_provider package // outside app
  //   String path = join(directory.path, DbConstants.dbName); //path
  //   return path;
  // }

  FutureOr<void> _onCreate(Database db, int version) {
    try {
      String sql =
          'create table ${DbConstants.tableName} (${DbConstants.columnId} integer primary key autoincrement, ${DbConstants.columnTitle} text not null, ${DbConstants.columnContent} text not null, ${DbConstants.columnCreatedAt} text not null, ${DbConstants.columnUpdatedAt} text)';
      db.execute(sql);
    } on DatabaseException catch (e) {
      debugPrint('Database creation failed: $e');
    }
    debugPrint('Creating database with version $version');
  }

  FutureOr<void> _onConfigure(Database db) {
    debugPrint('Configuring database');
  }

  FutureOr<void> _onOpen(Database db) {
    debugPrint('Opening database');
  }

  FutureOr<void> _onUpgrade(Database db, int oldVersion, int newVersion) {
    debugPrint('Upgrading database from version $oldVersion to $newVersion');
  }

  FutureOr<void> _onDowngrade(Database db, int oldVersion, int newVersion) {
    debugPrint('Downgrading database from version $oldVersion to $newVersion');
  }
}
