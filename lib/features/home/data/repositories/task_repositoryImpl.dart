
import '../../domain/entities/task.dart';
import '../database-task.dart';
import '../../domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final DatabaseHelper _databaseHelper ;

  TaskRepositoryImpl(this._databaseHelper);

/// Crea una nueva tarea en la base de datos y retorna la tarea creada
  Future<Task> createTask(Task task) async {
    return await _databaseHelper.createTask(task);
  }

/// Recupera la lista completa de tareas almacenadas.
  Future<List<Task>> getAllTasks() async {
    return await _databaseHelper.getAllTasks();
  }

/// Busca una tarea específica por su id.
  Future<Task?> getTask(int id) async {
    return await _databaseHelper.getTask(id);
  }

/// Actualiza los campos de una tarea existente en la base de datos.
  Future<void> updateTask(Task task) async {
    await _databaseHelper.updateTask(task);
  }

/// Elimina tarea específica por su id.
  Future<void> deleteTask(int id) async {
    await _databaseHelper.deleteTask(id);
  }

/// Elimina todas las tareas almacenadas en la base de datos.
  Future<void> deleteAllTasks() async {
    await _databaseHelper.deleteAllTasks();
  }
}