import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_master_ap/config/router/app_router.dart';

import 'config/theme/app_theme.dart';

import 'domain/repositories/lista_repository.dart';
import 'infraestructure/datasources/lista_datasource_impl.dart';
import 'infraestructure/repositories/lista_repository_impl.dart';
import 'presentation/providers/todo_provider.dart';

void main() {
  final datasource = TodoDatasourceImpl();
  final repository = TodoRepositoryImpl(datasource);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final TodoRepository repository;

  const MyApp({required this.repository});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TodoProvider(repository)..loadTodos(),
      child: MaterialApp.router(
        routerConfig: appRouter,
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
