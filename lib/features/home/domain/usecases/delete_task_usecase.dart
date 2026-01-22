import '../repositories/task_repository.dart';

class DeleteTaskUseCase {
  final TaskRepository repository;

  DeleteTaskUseCase(this.repository);

/// Elimina una tarea específica utilizando el repositorio
  Future<void> call(int id) async {
    return await repository.deleteTask(id);
  }
}