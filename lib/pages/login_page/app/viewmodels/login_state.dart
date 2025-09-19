
class LoginState {
  final String email;
  final String password;
  final bool rememberMe;
  final bool isPasswordVisible;
  final bool loadingState;
  final String? errorMessage;
  final bool isEmailValid;
  final bool isPasswordValid;

  const LoginState({
    this.email = '',
    this.password = '',
    this.rememberMe = false,
    this.isPasswordVisible = false,
    this.loadingState = false,
    this.errorMessage,
    this.isEmailValid = false,
    this.isPasswordValid = false,
  });

  LoginState copyWith({
    String? email,
    String? password,
    bool? rememberMe,
    bool? isPasswordVisible,
    bool? loadingState,
    String? errorMessage,
    bool? isEmailValid,
    bool? isPasswordValid,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      rememberMe: rememberMe ?? this.rememberMe,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      loadingState: loadingState ?? this.loadingState,
      errorMessage: errorMessage ?? this.errorMessage,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
    );
  }

  bool get canLogin => isEmailValid && isPasswordValid && !loadingState;

  bool get isLoading => loadingState;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoginState &&
        other.email == email &&
        other.password == password &&
        other.rememberMe == rememberMe &&
        other.isPasswordVisible == isPasswordVisible &&
        other.loadingState == loadingState &&
        other.errorMessage == errorMessage &&
        other.isEmailValid == isEmailValid &&
        other.isPasswordValid == isPasswordValid;
  }

  @override
  int get hashCode {
    return Object.hash(
      email,
      password,
      rememberMe,
      isPasswordVisible,
      loadingState,
      errorMessage,
      isEmailValid,
      isPasswordValid,
    );
  }

  @override
  String toString() {
    return 'LoginState(email: $email, rememberMe: $rememberMe, loadingState: $loadingState, isEmailValid: $isEmailValid, isPasswordValid: $isPasswordValid)';
  }
}