import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/Data/local/db_helper.dart';
import 'package:todo/Data/modal/todo_model.dart';
import 'package:todo/app_routes.dart';
import 'package:todo/provider/todo_provider.dart';

class HomePage extends StatefulWidget{
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DbHelper? dbHelper;
  List<TodoModel> allTodo = [];

  @override
  void initState() {
    super.initState();
    context.read<TodoProvider>().fatchNotes();
  }



  @override
  Widget build(BuildContext context) {
    var NotesProvider = context.watch<TodoProvider>();
    allTodo = NotesProvider.getAllNotes();

    return Scaffold(
      appBar: AppBar(
        title: Text("To Do"),
        centerTitle: true,
      ),
      body:allTodo.isNotEmpty ? ListView.builder(
          itemCount: allTodo.length,
          itemBuilder: (_,index){
        return Card(
          child: ListTile(
          leading: Checkbox(
              activeColor:Colors.amber,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4)
              ),
              value: allTodo[index].isComplete, onChanged:(value)async{
                 context.read<TodoProvider>().completeTodo(isComplete: value!, id: allTodo[index].id!);
          }),
          title: Text(allTodo[index].title),
          subtitle: Text(allTodo[index].desc),
            trailing: IconButton(onPressed: (){
              context.read<TodoProvider>().deleteTodo(id : index);
            }, icon: Icon(Icons.delete,color: Colors.red,))
          ),
        );
      }) : Center(child: Text("No Notes yet"),),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
        onPressed: (){

          Navigator.pushNamed(context,AppRoutes.add_todo);

        },child: Icon(Icons.add),),
    );
  }
}
