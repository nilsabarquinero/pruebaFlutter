import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/todo_provider.dart';
import '../../../domain/entities/lista.dart';

class TodoDetailScreen extends StatefulWidget {
  final TodoEntity todo;

  const TodoDetailScreen({required this.todo});

  @override
  _TodoDetailScreenState createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends State<TodoDetailScreen> {
  late bool completed;

  @override
  void initState() {
    super.initState();
    completed = widget.todo.completed;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Detalle de tarea")),
      body: provider.isLoading
          ? Center(child: CircularProgressIndicator())
          : provider.errorMessage != null
              ? _buildError(provider)
              : _buildContent(provider),
    );
  }

  Widget _buildError(TodoProvider provider) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            provider.errorMessage!,
            style: TextStyle(color: Colors.red, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => setState(() {}),
            child: Text("Reintentar"),
          )
        ],
      ),
    );
  }

  Widget _buildContent(TodoProvider provider) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "ID Tarea: ${widget.todo.id}",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          SizedBox(height: 4),
          Text(
            "ID Usuario: ${widget.todo.userId}",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          SizedBox(height: 20),
          Text(
            widget.todo.todo,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),

          /// Switch
          SwitchListTile(
            value: completed,
            onChanged: (v) => setState(() => completed = v),
            title: Text("Completado"),
          ),

          SizedBox(height: 20),


          ElevatedButton(
            onPressed: () async {
              final updatedRemotely = await provider.updateTodoStatus(widget.todo.id, completed);
              
              if (!mounted) return;
              
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    updatedRemotely
                    ? "Actualizado correctamente"
                    : "Actualizado localmente (no se puede sincronizar con DummyJSON)",
                  ),
                ),
              );
              
              Navigator.pop(context);
            },
            child: Text("Guardar"),
          ),
        ],
      ),
    );
  }
}