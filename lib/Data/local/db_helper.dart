import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:todo/Data/modal/todo_model.dart';

class DbHelper {
  DbHelper._();

  Database? mdb;

  static DbHelper getInstance() => DbHelper._();
  static const String todo_table = "todo";
  static const String todo_id_column = "id";
  static const String todo_title_column = "title";
  static const String todo_desc_column = "desc";
  static const String todo_createAt_column = "createAt";
  static const String todo_isComplete_column = "isComplete";
  static const String todo_priority_column = "priority";

  Future<Database> initDb() async {
    mdb ??= await openDb();
    return mdb!;
  }

  Future<Database> openDb() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, "todoDb.db");

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          "create table $todo_table ($todo_id_column integer primary key autoincrement , $todo_title_column text, $todo_desc_column text, $todo_createAt_column text, $todo_isComplete_column integer ,$todo_priority_column integer)",
        );
      },
    );
  }

  Future<List<TodoModel>> getTodo() async {
    var db = await initDb();
    List<TodoModel> mTodo = [];

    List<Map<String, dynamic>> allTodo = await db.query(todo_table);
    for (int i = 0; i <= allTodo.length - 1; i++) {
      TodoModel eachTodo = TodoModel.fromMap(allTodo[i]);
      mTodo.add(eachTodo);
    }
    return mTodo;
  }

  Future<bool> addTodo({required TodoModel newNotes}) async {
    var db = await initDb();
    int rowsEffected = await db.insert(todo_table, newNotes.toMap());
    return rowsEffected > 0;
  }

  Future<bool> completeTodo({required bool isComplete, required int id}) async {
    var db = await initDb();
    int rowsEffected = await db.update(
      todo_table,
      {todo_isComplete_column: isComplete ? 1 : 0},
      where: '$todo_id_column = ?',
      whereArgs: [id],
    );
    return rowsEffected > 0;
  }

  Future<bool> deleteTodo({required int id}) async {
    var db = await initDb();
    int rowsEffected = await db.delete(
      todo_table,
      where: "$todo_id_column = ?",
      whereArgs: [id],
    );
    return rowsEffected > 0;
  }
}
