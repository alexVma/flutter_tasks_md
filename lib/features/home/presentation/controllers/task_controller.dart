import 'package:flutter/foundation.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/add_task_usecase.dart';
import '../../domain/usecases/delete_task_usecase.dart';
import '../../domain/usecases/delete_all_tasks_usecase.dart';
import '../../domain/usecases/update_task_usecase.dart';


class TaskController extends ChangeNotifier {
  // Ahora solo dependemos de los Casos de Uso
  final GetTasksUseCase getTasksUseCase;
  final AddTaskUseCase addTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;
  final DeleteAllTasksUseCase deleteAllTasksUseCase;
  final UpdateTaskUseCase updateTaskUseCase;
  

  TaskController({
    required this.getTasksUseCase,
    required this.addTaskUseCase,
    required this.deleteTaskUseCase,
    required this.deleteAllTasksUseCase,
    required this.updateTaskUseCase,
    
  });

  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Cargar todas las tareas
  Future<void> loadTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
     _tasks = await getTasksUseCase();
    } catch (e) {
      _error = 'Error al cargar las tareas: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Crear nueva tarea
  Future<bool> addTask(Task task) async {
    try {
     final newTask = await addTaskUseCase(task);
      _tasks.insert(0, newTask);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Error al crear la tarea: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Actualizar tarea
  Future<bool> updateTask(Task task) async {
    try {
      await updateTaskUseCase(task);
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = task;
        notifyListeners();
      }
      return true;
    } catch (e) {
      _error = 'Error al actualizar la tarea: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Toggle completado
  Future<void> toggleTaskCompletion(Task task) async {
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
    await updateTask(updatedTask);
  }

  // Eliminar tarea
  Future<bool> deleteTask(int id) async {
    try {
     await deleteTaskUseCase(id);
      _tasks.removeWhere((task) => task.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Error al eliminar la tarea: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Eliminar todas las tareas
  Future<void> deleteAllTasks() async {
    try {
      await deleteAllTasksUseCase();
      _tasks.clear();
      notifyListeners();
    } catch (e) {
      _error = 'Error al eliminar todas las tareas: ${e.toString()}';
      notifyListeners();
    }
  }
}