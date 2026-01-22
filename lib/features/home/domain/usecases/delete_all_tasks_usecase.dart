import '../repositories/task_repository.dart';

class DeleteAllTasksUseCase {
  final TaskRepository repository;

  DeleteAllTasksUseCase(this.repository);

/// Elimina todas las tareas utilizando el repositorio
  Future<void> call() async {
    return await repository.deleteAllTasks();
  }
}