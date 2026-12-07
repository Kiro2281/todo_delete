import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dialogs/flutter_dialogs.dart';
import 'package:flutter_month_p4/data/models/todo_model.dart';
import 'package:flutter_month_p4/ui/todo/bloc/todo_bloc.dart';

class CreateTodoPage extends StatefulWidget {
  const CreateTodoPage({super.key});

  @override
  State<CreateTodoPage> createState() => _CreateTodoPageState();
}

class _CreateTodoPageState extends State<CreateTodoPage> {
  final TodoBloc _todoBloc = TodoBloc();

  final TextEditingController _userId = TextEditingController();
  final TextEditingController _todo = TextEditingController();

  bool isCompleted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            TextField(
              controller: _todo,
              decoration: InputDecoration(hintText: 'Todo'),
            ),
            TextField(
              controller: _userId,
              decoration: InputDecoration(hintText: 'userId'),
            ),
            Checkbox(
              value: isCompleted,
              onChanged: ((bool? value) {
                setState(() {
                  isCompleted = value ?? false;
                });
              }),
            ),
               BlocConsumer<TodoBloc, TodoState>(
                 bloc: _todoBloc,
                listener: (context , state){
                  if (state is SuccessCreatedTodoState) {
                    Navigator.pop(context);
                  }
                  if (state is ErrorTodoState) {
                    Future.sync(() async {
                      await showPlatformAlert(
                        context: context,
                        title: 'Location unavailable',
                        message: 'Your current location cannot be determined right now.',
                      );
                    });
                  }
                },
                builder: (context, state) {
                  final bool isLoading = state is LoadingTodoState;
                  return TextButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            _todoBloc.add(
                              CreateTodoEvent(
                                todoModel: TodoModel(
                                  todo: _todo.text,
                                  completed: isCompleted,
                                  userId: _userId.text,
                                ),
                               ),
                            );
                          },
                    child: Text(isLoading ? "Loading" : 'CREATE'),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
