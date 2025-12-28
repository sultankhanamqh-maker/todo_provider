import 'package:todo/Data/local/db_helper.dart';

class TodoModel {
  int? id;
  String title;
  String desc;
  String createdAt;
  bool isComplete;
  int? priority;

  TodoModel({
    this.id,
    required this.title,
    required this.desc,
    required this.createdAt,
    required this.isComplete,
    this.priority,
  });


  factory TodoModel.fromMap(Map<String, dynamic> map){
    return TodoModel(id: map[DbHelper.todo_id_column],
        title: map[DbHelper.todo_title_column],
        desc: map[DbHelper.todo_desc_column],
        createdAt: map[DbHelper.todo_createAt_column],
        isComplete: map[DbHelper.todo_isComplete_column] == 1,
        priority: map[DbHelper.todo_priority_column]);
  }

  Map<String , dynamic> toMap(){
    return {
      DbHelper.todo_title_column : title,
      DbHelper.todo_desc_column : desc,
      DbHelper.todo_createAt_column : createdAt,
      DbHelper.todo_isComplete_column : isComplete ? 1 : 0,
      DbHelper.todo_priority_column : priority,
    };
  }
}
