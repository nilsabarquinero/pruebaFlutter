import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:task_master_ap/presentation/providers/todo_provider.dart';
import '../../../domain/entities/lista.dart';

class TodoItem extends StatelessWidget {
  final TodoEntity todo;

  const TodoItem({required this.todo});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: todo.completed,
        onChanged: (value) {
          context.read<TodoProvider>().updateTodoStatus(todo.id, value!);
        },
      ),
      title: Text(todo.todo),
      trailing: Icon(Icons.arrow_forward_ios),
      onTap: () {
        context.push('/detail', extra: todo);
      },
    );
  }
}
