import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:todo/Data/local/db_helper.dart';
import 'package:todo/Data/modal/todo_model.dart';
import 'package:todo/provider/todo_provider.dart';

class AddTodoPage extends StatelessWidget {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  List<String> priority = ["Low", "Medium", "High"];
  String seletedPriority = "high";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Todo")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: descController,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 20),

            StatefulBuilder(
              builder: (context, ss) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: priority.map((element) {
                    return RadioMenuButton(
                      value: element,
                      groupValue: seletedPriority,
                      onChanged: (value) {
                        seletedPriority = value!;
                        ss(() {});
                      },
                      child: Text(element),
                    );
                  }).toList(),
                );
              },
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                onPressed: () async {
                  int priority = 3;
                  if (seletedPriority == "Low") {
                    priority = 1;
                  } else if (seletedPriority == "Medium") {
                    priority = 3;
                  }
                  context.read<TodoProvider>().addNotes(
                    newNotes: TodoModel(
                      title: titleController.text,
                      desc: descController.text,
                      createdAt: DateTime.now().millisecondsSinceEpoch
                          .toString(),
                      isComplete: false,
                    ),
                  );
                  Navigator.pop(context);
                },
                child: Text(
                  "Save",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
