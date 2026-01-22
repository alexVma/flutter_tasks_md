import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetTasksUseCase {
  final TaskRepository repository;

  GetTasksUseCase(this.repository);

/// Obtiene todas las tareas utilizando el repositorio
  Future<List<Task>> call() async {
    return await repository.getAllTasks();
  }
}