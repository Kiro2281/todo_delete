part of 'todo_bloc.dart';

@immutable
sealed class TodoEvent {}

final class LoadTodoEvent extends TodoEvent {}

final class CreateTodoEvent extends TodoEvent {
  new({required this.todoModel});

  final TodoModel todoModel;
}

final class DeleteTodoEvent extends TodoEvent {
  new({required this.deleteTodo});

  final TodoModel deleteTodo;
}