import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/Data/local/db_helper.dart';
import 'package:todo/app_routes.dart';
import 'package:todo/provider/todo_provider.dart';

import 'ui/home_page.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => TodoProvider(dbHelper: DbHelper.getInstance()),
    child: MyApp(),));

}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.home_page,
      routes: AppRoutes.routes,
    );
  }
}
