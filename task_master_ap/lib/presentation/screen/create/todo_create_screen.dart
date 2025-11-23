import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/todo_provider.dart';

class TodoCreateScreen extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TodoProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Crear tarea")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(labelText: "Título"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await provider.createTodo(controller.text);
                Navigator.pop(context);
              },
              child: Text("Crear"),
            )
          ],
        ),
      ),
    );
  }
}
