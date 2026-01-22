import '../entities/welcome_message.dart';
import '../repositories/welcome_repository.dart';

class GetWelcomeMessage {
  final WelcomeRepository repository;

  GetWelcomeMessage(this.repository);

/// Obtiene el mensaje de bienvenida utilizando el repositorio
  Future<WelcomeMessage> call() async {
    return await repository.getWelcomeMessage();
  }
}
