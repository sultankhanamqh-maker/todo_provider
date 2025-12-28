import 'package:flutter/cupertino.dart';
import 'package:todo/ui/add_todo_page.dart';
import 'package:todo/ui/home_page.dart';

class AppRoutes {

  static const String home_page = "/";
  static const String add_todo = "/addTodo";

  static Map<String ,WidgetBuilder> routes = {
    home_page : (_) => HomePage(),
    add_todo : (_) => AddTodoPage(),
  };



}