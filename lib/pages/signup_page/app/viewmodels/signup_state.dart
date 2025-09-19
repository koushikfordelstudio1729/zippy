class SignupState {
  final String fullName;
  final String email;
  final String mobileNumber;
  final String password;
  final String confirmPassword;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final bool loadingState;
  final String? errorMessage;
  final bool isFullNameValid;
  final bool isEmailValid;
  final bool isMobileValid;
  final bool isPasswordValid;
  final bool isConfirmPasswordValid;

  const SignupState({
    this.fullName = '',
    this.email = '',
    this.mobileNumber = '',
    this.password = '',
    this.confirmPassword = '',
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.loadingState = false,
    this.errorMessage,
    this.isFullNameValid = false,
    this.isEmailValid = false,
    this.isMobileValid = false,
    this.isPasswordValid = false,
    this.isConfirmPasswordValid = false,
  });

  SignupState copyWith({
    String? fullName,
    String? email,
    String? mobileNumber,
    String? password,
    String? confirmPassword,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    bool? loadingState,
    String? errorMessage,
    bool? isFullNameValid,
    bool? isEmailValid,
    bool? isMobileValid,
    bool? isPasswordValid,
    bool? isConfirmPasswordValid,
  }) {
    return SignupState(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible: isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      loadingState: loadingState ?? this.loadingState,
      errorMessage: errorMessage ?? this.errorMessage,
      isFullNameValid: isFullNameValid ?? this.isFullNameValid,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isMobileValid: isMobileValid ?? this.isMobileValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isConfirmPasswordValid: isConfirmPasswordValid ?? this.isConfirmPasswordValid,
    );
  }

  bool get canSignup => 
      isFullNameValid && 
      isEmailValid && 
      isMobileValid && 
      isPasswordValid && 
      isConfirmPasswordValid && 
      !loadingState;

  bool get isLoading => loadingState;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SignupState &&
        other.fullName == fullName &&
        other.email == email &&
        other.mobileNumber == mobileNumber &&
        other.password == password &&
        other.confirmPassword == confirmPassword &&
        other.isPasswordVisible == isPasswordVisible &&
        other.isConfirmPasswordVisible == isConfirmPasswordVisible &&
        other.loadingState == loadingState &&
        other.errorMessage == errorMessage &&
        other.isFullNameValid == isFullNameValid &&
        other.isEmailValid == isEmailValid &&
        other.isMobileValid == isMobileValid &&
        other.isPasswordValid == isPasswordValid &&
        other.isConfirmPasswordValid == isConfirmPasswordValid;
  }

  @override
  int get hashCode {
    return Object.hash(
      fullName,
      email,
      mobileNumber,
      password,
      confirmPassword,
      isPasswordVisible,
      isConfirmPasswordVisible,
      loadingState,
      errorMessage,
      isFullNameValid,
      isEmailValid,
      isMobileValid,
      isPasswordValid,
      isConfirmPasswordValid,
    );
  }

  @override
  String toString() {
    return 'SignupState(fullName: $fullName, email: $email, mobileNumber: $mobileNumber, loadingState: $loadingState, isFullNameValid: $isFullNameValid, isEmailValid: $isEmailValid, isMobileValid: $isMobileValid, isPasswordValid: $isPasswordValid, isConfirmPasswordValid: $isConfirmPasswordValid)';
  }
}