import '../entities/task.dart';
import '../repositories/task_repository.dart';

class UpdateTaskUseCase {
  final TaskRepository repository;

  UpdateTaskUseCase(this.repository);

/// Actualiza una tarea existente utilizando el repositorio
  Future<void> call(Task task) async {
    return await repository.updateTask(task);
  }
}