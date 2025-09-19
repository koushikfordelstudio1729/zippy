class ResetPasswordState {
  final String newPassword;
  final String confirmPassword;
  final bool isNewPasswordVisible;
  final bool isConfirmPasswordVisible;
  final bool isLoading;
  final String? errorMessage;
  final bool isNewPasswordValid;
  final bool isConfirmPasswordValid;

  const ResetPasswordState({
    this.newPassword = '',
    this.confirmPassword = '',
    this.isNewPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.isLoading = false,
    this.errorMessage,
    this.isNewPasswordValid = false,
    this.isConfirmPasswordValid = false,
  });

  ResetPasswordState copyWith({
    String? newPassword,
    String? confirmPassword,
    bool? isNewPasswordVisible,
    bool? isConfirmPasswordVisible,
    bool? isLoading,
    String? errorMessage,
    bool? isNewPasswordValid,
    bool? isConfirmPasswordValid,
  }) {
    return ResetPasswordState(
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isNewPasswordVisible: isNewPasswordVisible ?? this.isNewPasswordVisible,
      isConfirmPasswordVisible: isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isNewPasswordValid: isNewPasswordValid ?? this.isNewPasswordValid,
      isConfirmPasswordValid: isConfirmPasswordValid ?? this.isConfirmPasswordValid,
    );
  }

  bool get canResetPassword => isNewPasswordValid && isConfirmPasswordValid && !isLoading;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ResetPasswordState &&
        other.newPassword == newPassword &&
        other.confirmPassword == confirmPassword &&
        other.isNewPasswordVisible == isNewPasswordVisible &&
        other.isConfirmPasswordVisible == isConfirmPasswordVisible &&
        other.isLoading == isLoading &&
        other.errorMessage == errorMessage &&
        other.isNewPasswordValid == isNewPasswordValid &&
        other.isConfirmPasswordValid == isConfirmPasswordValid;
  }

  @override
  int get hashCode {
    return Object.hash(
      newPassword,
      confirmPassword,
      isNewPasswordVisible,
      isConfirmPasswordVisible,
      isLoading,
      errorMessage,
      isNewPasswordValid,
      isConfirmPasswordValid,
    );
  }

  @override
  String toString() {
    return 'ResetPasswordState(isNewPasswordValid: $isNewPasswordValid, isConfirmPasswordValid: $isConfirmPasswordValid, isLoading: $isLoading)';
  }
}