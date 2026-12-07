import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_month_p4/data/models/todo_model.dart';
import 'package:flutter_month_p4/ui/create_todo/create_todo_page.dart';
import 'package:flutter_month_p4/ui/todo/bloc/todo_bloc.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TodoBloc _todoBloc = TodoBloc();
  List<TodoModel> todos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(
            builder: (context) => CreateTodoPage()));
      }),
      body: Center(
        child: BlocConsumer<TodoBloc, TodoState>(
          bloc: _todoBloc,
          listener: (context, state) {
            if (state is LoadedTodoState) {
              todos = List.of(state.list);
            }
          },
          builder: (context, state) {
            if(state is ErrorTodoState){
              return Text(
                'ОШИБКА',
                style: TextStyle(fontSize: 100, color: Colors.red),
              );
            }
            if(state is LoadingTodoState){
              return CircularProgressIndicator();
            }
            if(state is LoadedTodoState){
              return ListView.separated(
                itemCount: todos.length,
                separatorBuilder: (BuildContext context, int index) => Divider(),
                itemBuilder: (BuildContext context, int index) {
                  final todo = todos[index];
                  return InkWell(
                    onLongPress: () async {
                      if (todo.id == null) return;
                      await _todoBloc.repository.deleteTodo(todo);
                      setState(() {
                        todos.remove(todo);
                      });
                    },
                    child: Text(todo.todo),
                  );
                },
              );
            }
            return TextButton(onPressed: () {
              _todoBloc.add(LoadTodoEvent());
            }, child: Text('Load',style: TextStyle(fontSize: 50)));
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _todoBloc.close();
    super.dispose();
  }
}
