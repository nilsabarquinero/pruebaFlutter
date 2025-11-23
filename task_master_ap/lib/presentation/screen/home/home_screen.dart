import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/todo_provider.dart';
import '../../widgets/todo_item.dart';
import 'package:go_router/go_router.dart';


class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("TaskMaster AP")),
      body: provider.isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.todos.length,
              itemBuilder: (_, i) {
                final todo = provider.todos[i];
                return TodoItem(todo: todo);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/create'),
        child: Icon(Icons.add),
      ),
    );
  }
}