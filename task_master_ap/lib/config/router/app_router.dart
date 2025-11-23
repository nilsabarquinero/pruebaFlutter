
import 'package:go_router/go_router.dart';
import 'package:task_master_ap/domain/entities/lista.dart';
import 'package:task_master_ap/presentation/screen/create/todo_create_screen.dart';
import 'package:task_master_ap/presentation/screen/detail/todo_detail_screen.dart';
import 'package:task_master_ap/presentation/screen/home/home_screen.dart';


final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => HomeScreen(),
    ),
    GoRoute(
      path: '/create',
      builder: (_, __) => TodoCreateScreen(),
    ),
    GoRoute(
      path: '/detail',
      builder: (_, state) {
        final todo = state.extra as TodoEntity;
        return TodoDetailScreen(todo: todo);
      },
    ),
  ],
);