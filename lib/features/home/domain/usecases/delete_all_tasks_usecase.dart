import '../repositories/task_repository.dart';

class DeleteAllTasksUseCase {
  final TaskRepository repository;

  DeleteAllTasksUseCase(this.repository);

  Future<void> call() async {
    return await repository.deleteAllTasks();
  }
}