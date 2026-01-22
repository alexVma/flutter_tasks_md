
import '../../domain/entities/task.dart';
import '../database-task.dart';
import '../../domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final DatabaseHelper _databaseHelper ;

  TaskRepositoryImpl(this._databaseHelper);

  Future<Task> createTask(Task task) async {
    return await _databaseHelper.createTask(task);
  }

  Future<List<Task>> getAllTasks() async {
    return await _databaseHelper.getAllTasks();
  }

  Future<Task?> getTask(int id) async {
    return await _databaseHelper.getTask(id);
  }

  Future<void> updateTask(Task task) async {
    await _databaseHelper.updateTask(task);
  }

  Future<void> deleteTask(int id) async {
    await _databaseHelper.deleteTask(id);
  }

  Future<void> deleteAllTasks() async {
    await _databaseHelper.deleteAllTasks();
  }
}