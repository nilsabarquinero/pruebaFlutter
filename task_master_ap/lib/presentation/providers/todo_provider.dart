import 'package:flutter/material.dart';
import '../../domain/entities/lista.dart';
import '../../domain/repositories/lista_repository.dart';

class TodoProvider extends ChangeNotifier {
  final TodoRepository repository;

  TodoProvider(this.repository);

  List<TodoEntity> todos = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadTodos() async {
    isLoading = true;
    notifyListeners();

    try {
      todos = await repository.getTodos();
      errorMessage = null;
    } catch (e) {
      errorMessage = "Error cargando tareas: $e";
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> createTodo(String title) async {
    try {
      final newTodo = await repository.createTodo(title);
      todos.insert(0, newTodo);
      errorMessage = null;
    } catch (e) {
      errorMessage = "Error creando tarea: $e";
    }
    notifyListeners();
  }
  
  Future<bool> updateTodoStatus(int id, bool completed) async {
  isLoading = true;
  notifyListeners();

  bool updatedRemotely = false;

  try {
    final index = todos.indexWhere((t) => t.id == id);
    if (index == -1) throw Exception("Tarea no encontrada");

    todos[index] = todos[index].copyWith(completed: completed);

    if (id <= 30) {
      final updatedTodo = await repository.updateTodo(id, completed);
      todos[index] = updatedTodo;
      updatedRemotely = true;
    }

    errorMessage = null;
  } catch (e) {
    errorMessage = "Error actualizando: $e";
  }

  isLoading = false;
  notifyListeners();

  return updatedRemotely;
}

  Future<TodoEntity?> loadTodoById(int id) async {
    isLoading = true;
    notifyListeners();

    try {
      final todo = await repository.getTodoById(id);
      errorMessage = null;
      return todo;
    } catch (e) {
      errorMessage = "Error cargando tarea: $e";
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}



