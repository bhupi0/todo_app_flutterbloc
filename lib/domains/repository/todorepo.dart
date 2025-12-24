import 'package:book_finder/domains/models/todo.dart';

abstract class Todorepo {
  //get list todo 
  Future<List<Todo>>getTodos();

  //add  todo 
  Future<void>addtodos(Todo newtodo);
  //update existing todo 

    Future<void>updateTodos(Todo todo);
  //delete to 

    Future<void>deletetodos(Todo todo);
}