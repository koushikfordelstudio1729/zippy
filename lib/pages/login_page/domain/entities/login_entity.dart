class LoginEntity {
  final String email;
  final String password;
  final bool rememberMe;

  const LoginEntity({
    required this.email,
    required this.password,
    this.rememberMe = false,
  });

  LoginEntity copyWith({
    String? email,
    String? password,
    bool? rememberMe,
  }) {
    return LoginEntity(
      email: email ?? this.email,
      password: password ?? this.password,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }

  @override
  String toString() {
    return 'LoginEntity(email: $email, rememberMe: $rememberMe)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is LoginEntity &&
        other.email == email &&
        other.password == password &&
        other.rememberMe == rememberMe;
  }

  @override
  int get hashCode => email.hashCode ^ password.hashCode ^ rememberMe.hashCode;
}