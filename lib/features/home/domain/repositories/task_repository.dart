import '../entities/task.dart';

abstract class TaskRepository {
  Future<Task> createTask(Task task);
  Future<List<Task>> getAllTasks();
  Future<Task?> getTask(int id);
  Future<void> updateTask(Task task);
  Future<void> deleteTask(int id);
  Future<void> deleteAllTasks();
}