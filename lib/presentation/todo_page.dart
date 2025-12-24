import 'package:book_finder/domains/repository/todorepo.dart';
import 'package:book_finder/presentation/todo_cubit.dart';
import 'package:book_finder/presentation/todo_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoPage extends StatelessWidget {
  final Todorepo todorepo;
  const TodoPage({super.key,required this.todorepo});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=>TodoCubit(todorepo),
    child: const TodoView(),
    );
    
  }
}