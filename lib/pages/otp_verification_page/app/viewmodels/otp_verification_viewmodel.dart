import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/utils/services/auth_notifier.dart';
import 'otp_verification_state.dart';

class OtpVerificationViewModel extends StateNotifier<OtpVerificationState> {
  final AuthNotifier authNotifier;
  Timer? _timer;

  OtpVerificationViewModel({
    required this.authNotifier,
    required String phoneNumber,
  }) : super(OtpVerificationState(phoneNumber: phoneNumber)) {
    _startTimer();
  }

  void updateOtpDigit(int index, String digit) {
    try {
      if (index < 0 || index >= 6) return;
      
      final newOtpDigits = List<String>.from(state.otpDigits);
      newOtpDigits[index] = digit;
      
      final isValid = _isOtpValid(newOtpDigits);
      
      state = state.copyWith(
        otpDigits: newOtpDigits,
        isOtpValid: isValid,
        errorMessage: null,
      );
    } catch (e) {
      print('Error updating OTP digit: $e');
    }
  }

  void clearOtp() {
    state = state.copyWith(
      otpDigits: ['', '', '', '', '', ''],
      isOtpValid: false,
      errorMessage: null,
    );
  }

  Future<bool> verifyOtp() async {
    if (!state.canVerify) return false;

    try {
      state = state.copyWith(
        isLoading: true,
        errorMessage: null,
      );

      // TODO: Implement actual OTP verification API call
      // For now, simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock verification - accept any 6-digit OTP for demo
      if (state.otpCode.length == 6) {
        _stopTimer();
        state = state.copyWith(isLoading: false);
        return true;
      } else {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'Invalid OTP. Please try again.',
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Verification failed. Please try again.',
      );
      return false;
    }
  }

  Future<bool> resendOtp() async {
    if (!state.canResend) return false;

    try {
      state = state.copyWith(
        isResendLoading: true,
        errorMessage: null,
      );

      // TODO: Implement actual resend OTP API call
      // For now, simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Reset timer and clear OTP
      state = state.copyWith(
        isResendLoading: false,
        timerSeconds: 30,
        isTimerActive: true,
        canResend: false,
        otpDigits: ['', '', '', '', '', ''],
        isOtpValid: false,
      );

      _startTimer();
      return true;
    } catch (e) {
      state = state.copyWith(
        isResendLoading: false,
        errorMessage: 'Failed to resend OTP. Please try again.',
      );
      return false;
    }
  }

  void _startTimer() {
    _stopTimer(); // Ensure no duplicate timers
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.timerSeconds > 0) {
        state = state.copyWith(
          timerSeconds: state.timerSeconds - 1,
        );
      } else {
        state = state.copyWith(
          isTimerActive: false,
          canResend: true,
        );
        _stopTimer();
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  bool _isOtpValid(List<String> otpDigits) {
    try {
      if (otpDigits.length != 6) return false;
      
      for (String digit in otpDigits) {
        if (digit.isEmpty) return false;
        if (digit.length != 1) return false;
        if (!RegExp(r'^\d$').hasMatch(digit)) return false;
      }
      
      return true;
    } catch (e) {
      print('Error validating OTP: $e');
      return false;
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  void reset() {
    _stopTimer();
    state = OtpVerificationState(phoneNumber: state.phoneNumber);
    _startTimer();
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}