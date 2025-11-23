import 'listadb_lista.dart';

class TodoResponse {
  final List<TodoModel> todos;

  TodoResponse({required this.todos});

  factory TodoResponse.fromJson(Map<String, dynamic> json) => TodoResponse(
        todos: (json['todos'] as List)
            .map((item) => TodoModel.fromJson(item))
            .toList(),
      );
}
