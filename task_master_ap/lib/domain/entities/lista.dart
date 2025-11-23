class TodoEntity {
  final int id;
  final String todo;
  final bool completed;
  final int userId;

  TodoEntity({
    required this.id,
    required this.todo,
    required this.completed,
    required this.userId,
  });

  TodoEntity copyWith({
    int? id,
    String? todo,
    bool? completed,
    int? userId,
  }) {
    return TodoEntity(
      id: id ?? this.id,
      todo: todo ?? this.todo,
      completed: completed ?? this.completed,
      userId: userId ?? this.userId,
    );
  }
}
