import '../entities/login_entity.dart';
import '../repositories/login_repository.dart';

class LoginUseCase {
  final LoginRepository repository;

  LoginUseCase(this.repository);

  Future<bool> call(LoginEntity loginEntity) async {
    return await repository.login(loginEntity);
  }
}