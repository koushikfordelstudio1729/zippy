class ForgotPasswordState {
  final String emailOrMobile;
  final bool isLoading;
  final String? errorMessage;
  final bool isEmailOrMobileValid;

  const ForgotPasswordState({
    this.emailOrMobile = '',
    this.isLoading = false,
    this.errorMessage,
    this.isEmailOrMobileValid = false,
  });

  ForgotPasswordState copyWith({
    String? emailOrMobile,
    bool? isLoading,
    String? errorMessage,
    bool? isEmailOrMobileValid,
  }) {
    return ForgotPasswordState(
      emailOrMobile: emailOrMobile ?? this.emailOrMobile,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isEmailOrMobileValid: isEmailOrMobileValid ?? this.isEmailOrMobileValid,
    );
  }

  bool get canSendResetLink => isEmailOrMobileValid && !isLoading;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ForgotPasswordState &&
        other.emailOrMobile == emailOrMobile &&
        other.isLoading == isLoading &&
        other.errorMessage == errorMessage &&
        other.isEmailOrMobileValid == isEmailOrMobileValid;
  }

  @override
  int get hashCode {
    return Object.hash(
      emailOrMobile,
      isLoading,
      errorMessage,
      isEmailOrMobileValid,
    );
  }

  @override
  String toString() {
    return 'ForgotPasswordState(emailOrMobile: $emailOrMobile, isLoading: $isLoading, isEmailOrMobileValid: $isEmailOrMobileValid)';
  }
}