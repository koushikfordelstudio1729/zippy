import '../repositories/login_repository.dart';

class CheckLoginStatusUseCase {
  final LoginRepository repository;

  CheckLoginStatusUseCase(this.repository);

  Future<bool> call() async {
    return await repository.isLoggedIn();
  }
}