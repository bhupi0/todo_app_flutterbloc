//for state management 

import 'package:book_finder/domains/models/todo.dart';
import 'package:book_finder/domains/repository/todorepo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoCubit extends Cubit <List<Todo>>{

final Todorepo todorepo;
//constructor 
TodoCubit(this.todorepo) :super([]){
loadtodos();
//load 
}
Future<void> loadtodos() async {
  final todolist = await todorepo.getTodos();

  //emit phase list as new state 
  emit(todolist);
}

//add
Future<void> addtodo (String text) async{
  final newtodo = Todo(
    id: DateTime.now().millisecondsSinceEpoch,
   text: text,);

   await todorepo.addtodos(newtodo);
   loadtodos();
}
//delete
Future<void> deletetodos (Todo todo) async{
  //deleted from repo 
  await todorepo.deletetodos(todo);
  loadtodos();
}
//toggle 
Future<void> todocompletion(Todo todo)async{
  final updatedtodo = todo.togglecompletion();
  await todorepo.updateTodos(updatedtodo);
  loadtodos();
}




}