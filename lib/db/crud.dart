import 'package:flutter/material.dart';
import 'package:minia_5_sqlite/db/db_constants.dart';
import 'package:minia_5_sqlite/db/db_helper.dart';
import 'package:minia_5_sqlite/model/note.dart';
import 'package:sqflite/sqflite.dart';

class Crud {
  Crud._();

  static final Crud instance = Crud._();
  final ValueNotifier<List<Note>> noteNotifier = ValueNotifier([]);

  //insert
  Future<void> addNote(Note note) async {
    final db = await DbHelper.instance.getDbInstance();
    await db.insert(
      DbConstants.tableName,
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    getAllNotes();
  }

  //select all
  Future<void> getAllNotes() async {
    final db = await DbHelper.instance.getDbInstance();
    List<Map<String, dynamic>> result = await db.query(
      DbConstants.tableName,
      orderBy: '${DbConstants.columnCreatedAt} DESC',
      limit: 20,
    );
    noteNotifier.value = result.map((e) => Note.fromMap(e)).toList();
  }

  // update
  Future<void> updateNote(Note note) async {
    final db = await DbHelper.instance.getDbInstance();
    await db.update(
      DbConstants.tableName,
      note.toMap(),
      where: '${DbConstants.columnId}=?',
      whereArgs: [note.id],
    );
    getAllNotes();
  }

  //delete
  Future<void> deleteNote(int id) async {
    final db = await DbHelper.instance.getDbInstance();
    await db.delete(
      DbConstants.tableName,
      where: '${DbConstants.columnId}=?',
      whereArgs: [id],
    );
    getAllNotes();
  }
}
