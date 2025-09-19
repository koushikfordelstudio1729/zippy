import '../entities/login_entity.dart';

abstract class LoginRepository {
  Future<bool> login(LoginEntity loginEntity);
  Future<void> logout();
  Future<bool> isLoggedIn();
  Future<bool> refreshToken();
}