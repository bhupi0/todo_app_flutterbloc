import 'package:book_finder/domains/models/todo.dart';
import 'package:isar/isar.dart';

part 'isar_todo.g.dart';
@collection
class IsarTodo {
  Id id= Isar.autoIncrement;
  late String text;
  late bool iscompleted;

  //convert to isar obj to pure todo obj 
  Todo toDomain (){
    return Todo(
      id: id, 
      text: text,
      iscompleted: iscompleted);

  }
  //convert pure obj to isar to store in db 
  static IsarTodo fromDomain(Todo todo){
    return IsarTodo()
    ..id=todo.id
    ..text=todo.text
    ..iscompleted=todo.iscompleted;
  }
}