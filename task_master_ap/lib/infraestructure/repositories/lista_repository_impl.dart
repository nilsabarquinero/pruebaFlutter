import '../../domain/entities/lista.dart';
import '../../domain/repositories/lista_repository.dart';
import '../../domain/datasources/lista_datasource.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoDatasource datasource;

  TodoRepositoryImpl(this.datasource);

  @override
  Future<List<TodoEntity>> getTodos() => datasource.getTodos();

  @override
  Future<TodoEntity> createTodo(String title) => datasource.createTodo(title);

  @override
  Future<TodoEntity> updateTodo(int id, bool completed) =>
      datasource.updateTodo(id, completed);

  @override
  Future<TodoEntity> getTodoById(int id) => datasource.getTodoById(id);
}


