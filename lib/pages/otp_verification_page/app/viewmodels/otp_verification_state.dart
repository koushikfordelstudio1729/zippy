class OtpVerificationState {
  final String phoneNumber;
  final List<String> otpDigits;
  final int timerSeconds;
  final bool isTimerActive;
  final bool isLoading;
  final bool isResendLoading;
  final String? errorMessage;
  final bool isOtpValid;
  final bool canResend;

  const OtpVerificationState({
    this.phoneNumber = '',
    this.otpDigits = const ['', '', '', '', '', ''],
    this.timerSeconds = 30,
    this.isTimerActive = true,
    this.isLoading = false,
    this.isResendLoading = false,
    this.errorMessage,
    this.isOtpValid = false,
    this.canResend = false,
  });

  OtpVerificationState copyWith({
    String? phoneNumber,
    List<String>? otpDigits,
    int? timerSeconds,
    bool? isTimerActive,
    bool? isLoading,
    bool? isResendLoading,
    String? errorMessage,
    bool? isOtpValid,
    bool? canResend,
  }) {
    return OtpVerificationState(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      otpDigits: otpDigits ?? this.otpDigits,
      timerSeconds: timerSeconds ?? this.timerSeconds,
      isTimerActive: isTimerActive ?? this.isTimerActive,
      isLoading: isLoading ?? this.isLoading,
      isResendLoading: isResendLoading ?? this.isResendLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isOtpValid: isOtpValid ?? this.isOtpValid,
      canResend: canResend ?? this.canResend,
    );
  }

  String get otpCode => otpDigits.join('');
  
  bool get canVerify => isOtpValid && !isLoading;

  String get formattedTimer {
    final minutes = timerSeconds ~/ 60;
    final seconds = timerSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String get maskedPhoneNumber {
    if (phoneNumber.length < 4) return phoneNumber;
    final visiblePart = phoneNumber.substring(phoneNumber.length - 2);
    final maskedPart = '*' * (phoneNumber.length - 2);
    return '$maskedPart$visiblePart';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is OtpVerificationState &&
        other.phoneNumber == phoneNumber &&
        other.otpDigits.toString() == otpDigits.toString() &&
        other.timerSeconds == timerSeconds &&
        other.isTimerActive == isTimerActive &&
        other.isLoading == isLoading &&
        other.isResendLoading == isResendLoading &&
        other.errorMessage == errorMessage &&
        other.isOtpValid == isOtpValid &&
        other.canResend == canResend;
  }

  @override
  int get hashCode {
    return Object.hash(
      phoneNumber,
      otpDigits,
      timerSeconds,
      isTimerActive,
      isLoading,
      isResendLoading,
      errorMessage,
      isOtpValid,
      canResend,
    );
  }

  @override
  String toString() {
    return 'OtpVerificationState(phoneNumber: $phoneNumber, timerSeconds: $timerSeconds, isOtpValid: $isOtpValid, canResend: $canResend)';
  }
}