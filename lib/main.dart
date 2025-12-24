
import 'package:book_finder/data/models/isar_todo.dart';
import 'package:book_finder/data/repository/isar_todo_repo.dart';
import 'package:book_finder/domains/repository/todorepo.dart';
import 'package:book_finder/presentation/todo_page.dart';
import 'package:flutter/material.dart';
import 'package:isar/isar.dart';

import 'package:path_provider/path_provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  //get directory for storing the data 
  final dir = await getApplicationCacheDirectory();

  //open isar database 
  final isar = await Isar.open([IsarTodoSchema],directory: dir.path);
  //initialized app 
final isartodorepo = IsarTodoRepo(isar);




  runApp(MyApp(todorepo: isartodorepo,));
}
class MyApp extends StatelessWidget {


  //inject the database 
  final Todorepo todorepo;
  const MyApp({super.key, required this.todorepo });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TodoPage(todorepo: todorepo),
    );
  }
}

