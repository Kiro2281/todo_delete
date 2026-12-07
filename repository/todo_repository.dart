import 'package:dio/dio.dart';
import 'package:flutter_month_p4/data/models/todo_model.dart';

class TodoRepository {

  final Dio _dio = Dio();

  Future<List<TodoModel>> getTodos() async {
    final Response response = await _dio.get(
      'https://dummyjson.com/todos');
      List<TodoModel> list = [];
      List<dynamic> listResponse = response.data['todos'];
      listResponse.forEach((json){
        list.add(TodoModel.fromJson(json));
      });
      return list;
  }
  Future<TodoModel> createTodo(TodoModel todoModel) async{
    final Response response = await _dio.post(
      'https://dummyjson.com/todos/add',
      data: {
        todoModel.toJson()
      }
    );
    return TodoModel.fromJson(response.data);
  }

  Future<TodoModel> deleteTodo(TodoModel todoModel) async {
    final Response response = await _dio.delete(
      'https://dummyjson.com/todos/${todoModel.id}',
    );
    return TodoModel.fromJson(response.data);
  }
}
