import 'package:bloc/bloc.dart';
import 'package:flutter_month_p4/data/models/todo_model.dart';
import 'package:flutter_month_p4/data/repository/todo_repository.dart';
import 'package:meta/meta.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoRepository repository = TodoRepository();
  TodoBloc() : super(TodoInitial()) {
    on<LoadTodoEvent>((event, emit) async {
      try{
        emit(LoadingTodoState());
        final List<TodoModel> list = await repository.getTodos();
        emit(LoadedTodoState(list: list));
      } catch (e,s){
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });
    on<CreateTodoEvent>((event, emit) async {
      try{
        emit(LoadingTodoState());
        final TodoModel todoModel = await repository.createTodo(event.todoModel);
        emit(SuccessCreatedTodoState(todoModel: todoModel));
      } catch (e,s){
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });
    on<DeleteTodoEvent>((event, emit) async {
      try {
        emit(LoadingTodoState());
        final TodoModel deleteTodo = await repository.deleteTodo(
          event.deleteTodo,
        );
        emit(SuccessDeletedTodoState(deleteTodo: deleteTodo));
      } catch (e, s) {
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });
  }
}
