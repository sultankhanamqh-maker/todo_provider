import 'package:flutter/cupertino.dart';
import 'package:todo/Data/local/db_helper.dart';
import 'package:todo/Data/modal/todo_model.dart';

class TodoProvider extends ChangeNotifier {

  DbHelper? dbHelper;
  
  TodoProvider({required this.dbHelper});

  List<TodoModel> _todoNotes = [];

  List<TodoModel> getAllNotes() => _todoNotes;

  addNotes(
      {required  newNotes})async{
     bool isAdded = await dbHelper!.addTodo(newNotes: newNotes);
     if(isAdded){
       await fatchNotes();
     }

    
  }

  fatchNotes()async{
   _todoNotes = await dbHelper!.getTodo();
    notifyListeners();
  }
  completeTodo({required bool isComplete , required int id})async {
    bool isCompleted = await dbHelper!.completeTodo(isComplete: isComplete, id: id);
    if(isCompleted){
      await fatchNotes();
    }
  }
  deleteTodo({required int id})async{
    bool isDeleted = await dbHelper!.deleteTodo(id: id);
    if(isDeleted){
      await fatchNotes();
    }
  }


  
  


}

