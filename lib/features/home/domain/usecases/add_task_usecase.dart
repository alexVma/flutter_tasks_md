import '../entities/task.dart';
import '../repositories/task_repository.dart';

class AddTaskUseCase {
  final TaskRepository repository;

  AddTaskUseCase(this.repository);
/// Añade una nueva tarea utilizando el repositorio
  Future<Task> call(Task task) async {
    return await repository.createTask(task);
  }
}