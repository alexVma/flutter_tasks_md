import 'package:flutter/material.dart';
import 'package:flutter_tasks_md/features/home/domain/usecases/UpdateTaskUseCase.dart';
import 'package:flutter_tasks_md/features/home/domain/usecases/add_task_usecase.dart';
import 'package:flutter_tasks_md/features/home/domain/usecases/delete_all_tasks_usecase.dart';
import 'package:flutter_tasks_md/features/home/domain/usecases/delete_task_usecase.dart';
import 'package:flutter_tasks_md/features/home/domain/usecases/get_tasks_usecase.dart';
import 'package:provider/provider.dart';

// 1. Importaciones de Pantallas
import 'package:flutter_tasks_md/features/home/presentation/screens/welcome_screen.dart';
import 'package:flutter_tasks_md/features/home/presentation/screens/home_screen.dart';

// 2. Importaciones de Controladores
import 'package:flutter_tasks_md/features/home/presentation/controllers/task_controller.dart';
import 'package:flutter_tasks_md/features/home/presentation/controllers/welcome_controller.dart';

// 3. Importaciones de Data y Domain (Repositorios y Casos de Uso)
import 'package:flutter_tasks_md/features/home/data/repositories/task_repositoryImpl.dart'; // Verifica que la "I" sea mayúscula o minúscula según tu archivo
import 'package:flutter_tasks_md/features/home/data/database-task.dart';
import 'package:flutter_tasks_md/features/home/data/repositories/welcome_repository_impl.dart';
import 'package:flutter_tasks_md/features/home/domain/usecases/get_welcome_message.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    // Usamos MultiProvider para inyectar ambos controladores
    return MultiProvider(
      providers: [
        // Proveedor para las Tareas
        ChangeNotifierProvider(
          create: (context) {
            final repo = TaskRepositoryImpl(DatabaseHelper.instance);
            return TaskController(
              getTasksUseCase: GetTasksUseCase(repo),
              addTaskUseCase: AddTaskUseCase(repo),
              deleteTaskUseCase: DeleteTaskUseCase(repo),
              updateTaskUseCase: UpdateTaskUseCase(repo),
              deleteAllTasksUseCase: DeleteAllTasksUseCase(repo),
            )..loadTasks();
          },
        ),
        // Proveedor para el Welcome (Inyección de Dependencias completa)
        Provider(
          create: (_) => WelcomeController(
            GetWelcomeMessage(WelcomeRepositoryImpl()),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Tasks',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const WelcomeScreen(),
          '/home': (context) => const HomeScreen(),
        },
      ),
    );
  }
}
