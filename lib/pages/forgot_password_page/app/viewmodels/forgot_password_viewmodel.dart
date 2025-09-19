import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/textfield/utilities/email_validator.dart';
import '../../../../commons/components/textfield/utilities/mobile_validator.dart';
import 'forgot_password_state.dart';

class ForgotPasswordViewModel extends StateNotifier<ForgotPasswordState> {
  Timer? _validationTimer;

  ForgotPasswordViewModel() : super(const ForgotPasswordState());

  void updateEmailOrMobile(String input) {
    try {
      // Early return if value hasn't changed
      if (state.emailOrMobile == input) return;
      
      // Update the input immediately but delay complex validation
      state = state.copyWith(
        emailOrMobile: input,
        errorMessage: null,
      );
      
      // Cancel previous validation timer
      _validationTimer?.cancel();
      
      // Debounce complex validation
      _validationTimer = Timer(const Duration(milliseconds: 300), () {
        try {
          final isValid = _isValidEmailOrMobile(input);
          final newState = state.copyWith(
            isEmailOrMobileValid: isValid,
          );
          
          if (newState != state) {
            state = newState;
          }
        } catch (e) {
          print('Error in email/mobile validation timer: $e');
        }
      });
    } catch (e) {
      print('Error updating email/mobile: $e');
    }
  }

  Future<bool> sendResetLink() async {
    if (!state.canSendResetLink) return false;

    try {
      state = state.copyWith(
        isLoading: true,
        errorMessage: null,
      );

      // TODO: Implement actual forgot password API call
      // For now, simulate API call
      await Future.delayed(const Duration(seconds: 2));

      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to send reset link. Please try again.',
      );
      return false;
    }
  }

  bool _isValidEmailOrMobile(String input) {
    try {
      if (input.isEmpty) return false;
      if (input.length > 254) return false; // RFC limit
      
      // Check if it's a mobile number (only digits, possibly with + at start)
      final cleanInput = input.replaceAll(RegExp(r'[^\d+]'), '');
      if (cleanInput.length >= 10 && cleanInput.length <= 15) {
        // Validate as mobile number
        return MobileValidator.isValid(input);
      }
      
      // Validate as email
      if (!input.contains('@')) return false;
      final parts = input.split('@');
      if (parts.length != 2) return false;
      if (parts[0].isEmpty || parts[1].isEmpty) return false;
      if (!parts[1].contains('.')) return false;
      
      return EmailValidator.isValid(input);
    } catch (e) {
      print('Error validating email/mobile: $e');
      return false;
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  void reset() {
    state = const ForgotPasswordState();
  }

  @override
  void dispose() {
    _validationTimer?.cancel();
    super.dispose();
  }
}