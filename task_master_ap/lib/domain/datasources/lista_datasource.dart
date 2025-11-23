import '../entities/lista.dart';

abstract class TodoDatasource {
  Future<List<TodoEntity>> getTodos();
  Future<TodoEntity> getTodoById(int id);
  Future<TodoEntity> createTodo(String title);
  Future<TodoEntity> updateTodo(int id, bool completed);
}
