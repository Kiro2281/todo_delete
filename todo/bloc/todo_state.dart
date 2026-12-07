part of 'todo_bloc.dart';

@immutable
sealed class TodoState {}

final class TodoInitial extends TodoState {}

final class LoadingTodoState extends TodoState {}

final class LoadedTodoState extends TodoState {
  new({required this.list});

  final List<TodoModel> list;
}

final class ErrorTodoState extends TodoState {}

final class SuccessCreatedTodoState extends TodoState{
  new({required this.todoModel});

  final TodoModel todoModel;
}

final class SuccessDeletedTodoState extends TodoState {
  new({required this.deleteTodo});

  final TodoModel deleteTodo;
}

