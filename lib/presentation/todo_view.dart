import 'package:book_finder/domains/models/todo.dart';
import 'package:book_finder/presentation/todo_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoView extends StatelessWidget {
  const TodoView({super.key});


void _showaddtodobox (BuildContext context){
  final todocubit = context.read<TodoCubit>();
  final TextController= TextEditingController();
  showDialog(context: context, builder: (context)=>AlertDialog(
    content: TextField(controller: TextController,),
  actions: [
    TextButton(onPressed: ()=> Navigator.of(context).pop()
    , child: const Text("cancell")),

  TextButton(onPressed: (){
    todocubit.addtodo(TextController.text);
    Navigator.of(context).pop();
  }, child: const Text("add"))

  ],

  ),);
}

  @override
  Widget build(BuildContext context) {

    final todocubit = context.read<TodoCubit>();
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("Daily Todo"),
      ),
      floatingActionButton: FloatingActionButton(onPressed: ()=> _showaddtodobox (context),
      child: const Icon(Icons.add),
      ),

      body: BlocBuilder<TodoCubit,List<Todo>>(
        builder: (context, todos){
//list view 
        return ListView.builder(
          itemCount: todos.length,
          itemBuilder: (context,index){
          //get individual 
          final todo=todos[index];


          //list title ui 
          return ListTile(
            //text
          title: Text(todo.text),

            //checkbox
            leading: Checkbox(value: todo.iscompleted, onChanged: (value)=>todocubit.todocompletion(todo)),

            //delete
          trailing: IconButton(
            onPressed: ()=> todocubit.deletetodos(todo),
           icon: const Icon(Icons.cancel)),


          );
        },);
        }),
    );
  }
}