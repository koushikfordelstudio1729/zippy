import '../../domain/entities/login_entity.dart';

class LoginModel extends LoginEntity {
  const LoginModel({
    required super.email,
    required super.password,
    super.rememberMe = false,
  });

  factory LoginModel.fromEntity(LoginEntity entity) {
    return LoginModel(
      email: entity.email,
      password: entity.password,
      rememberMe: entity.rememberMe,
    );
  }

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      rememberMe: json['rememberMe'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'rememberMe': rememberMe,
    };
  }

  LoginEntity toEntity() {
    return LoginEntity(
      email: email,
      password: password,
      rememberMe: rememberMe,
    );
  }
}