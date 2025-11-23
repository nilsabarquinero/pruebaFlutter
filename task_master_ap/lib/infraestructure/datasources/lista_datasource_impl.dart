import 'package:dio/dio.dart';
import '../../domain/datasources/lista_datasource.dart';
import '../../domain/entities/lista.dart';
import '../models/listadb_lista.dart';
import '../models/listadb_response.dart';

class TodoDatasourceImpl extends TodoDatasource {
  final Dio dio = Dio(BaseOptions(baseUrl: "https://dummyjson.com"));

  int _localIdCounter = 5000;

  @override
  Future<List<TodoEntity>> getTodos() async {
    final response = await dio.get('/todos');
    final data = TodoResponse.fromJson(response.data);

    return data.todos
        .map((m) => TodoEntity(
              id: m.id, 
              todo: m.todo,
              completed: m.completed,
              userId: m.userId,
            ))
        .toList();
  }

  @override
  Future<TodoEntity> getTodoById(int id) async {
    final response = await dio.get('/todos/$id');
    final m = TodoModel.fromJson(response.data);

    return TodoEntity(
      id: m.id,
      todo: m.todo,
      completed: m.completed,
      userId: m.userId,
    );
  }

  @override
  Future<TodoEntity> createTodo(String title) async {
    await dio.post('/todos/add', data: {
      "todo": title,
      "completed": false,
      "userId": 1,
    });

    final newTodo = TodoEntity(
      id: _localIdCounter++,
      todo: title,
      completed: false,
      userId: 1,
    );

    return newTodo;
  }

  @override
  Future<TodoEntity> updateTodo(int id, bool completed) async {
    if (id <= 30) {
      final response = await dio.put('/todos/$id', data: {
        "completed": completed,
      });

      final m = TodoModel.fromJson(response.data);

      return TodoEntity(
        id: m.id,
        todo: m.todo,
        completed: m.completed,
        userId: m.userId,
      );
    }

    return TodoEntity(
      id: id,
      todo: "Actualizado localmente",
      completed: completed,
      userId: 1,
    );
  }
}

