import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/login_repository.dart';
import '../datasources/login_datasource.dart';
import '../models/login_model.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginDatasource dataSource;

  LoginRepositoryImpl(this.dataSource);

  @override
  Future<bool> login(LoginEntity loginEntity) async {
    try {
      final loginModel = LoginModel.fromEntity(loginEntity);
      final response = await dataSource.loginWithEmailAndPassword(
        loginModel.email,
        loginModel.password,
        loginModel.rememberMe,
      );
      return response.success; // Assuming 'success' is a boolean property in LoginResponseModel
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dataSource.logout();
    } catch (e) {
      throw Exception('Logout failed: ${e.toString()}');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      return true;
      // return await dataSource.isLoggedIn();
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> refreshToken() async {
    try {
      final response = await dataSource.refreshToken();
      return response?.success ?? false;
    } catch (e) {
      return false;
    }
  }
}