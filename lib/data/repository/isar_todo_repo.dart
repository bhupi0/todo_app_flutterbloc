
import 'dart:math';

import 'package:book_finder/data/models/isar_todo.dart';
import 'package:book_finder/domains/models/todo.dart';
import 'package:book_finder/domains/repository/todorepo.dart';
import 'package:isar/isar.dart';

class IsarTodoRepo implements Todorepo{
//database 
final Isar db;
IsarTodoRepo(this.db);
//get todo 
@override
  Future<List<Todo>> getTodos() async {
   //fetching from database 
final todos = await db.isarTodos.where().findAll();

   //return the list of todo and give to the domain layer 

return todos.map((IsarTodo) => IsarTodo.toDomain()).toList();
  }


//add todo 
@override
  Future<void> addtodos(Todo newtodo) async {
   final isartodo= IsarTodo.fromDomain(newtodo);

   return db.writeTxn(()=>db.isarTodos.put(isartodo));
  }

//update todo 
@override
  Future<void> updateTodos(Todo todo)  {
    final isartodo= IsarTodo.fromDomain(todo);

   return db.writeTxn(()=> db.isarTodos.put(isartodo));
  }

//delete todo 
@override
  Future<void> deletetodos(Todo todo)async {
    await db.writeTxn(()=> db.isarTodos.delete(todo.id));
  }
   
  



}