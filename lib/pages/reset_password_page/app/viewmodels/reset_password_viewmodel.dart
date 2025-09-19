import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/textfield/utilities/password_validator.dart';
import 'reset_password_state.dart';

class ResetPasswordViewModel extends StateNotifier<ResetPasswordState> {
  ResetPasswordViewModel() : super(const ResetPasswordState());

  void updateNewPassword(String password) {
    try {
      // Early return if value hasn't changed
      if (state.newPassword == password) return;
      
      final isValid = _isValidPassword(password);
      // Also check if confirm password still matches
      final isConfirmValid = state.confirmPassword.isNotEmpty 
          ? _isPasswordMatch(password, state.confirmPassword)
          : false;
      
      final newState = state.copyWith(
        newPassword: password,
        isNewPasswordValid: isValid,
        isConfirmPasswordValid: isConfirmValid,
        errorMessage: null,
      );
      
      // Only update if state actually changed
      if (newState != state) {
        state = newState;
      }
    } catch (e) {
      print('Error updating new password: $e');
    }
  }

  void updateConfirmPassword(String confirmPassword) {
    try {
      // Early return if value hasn't changed
      if (state.confirmPassword == confirmPassword) return;
      
      final isValid = _isPasswordMatch(state.newPassword, confirmPassword);
      final newState = state.copyWith(
        confirmPassword: confirmPassword,
        isConfirmPasswordValid: isValid,
        errorMessage: null,
      );
      
      // Only update if state actually changed
      if (newState != state) {
        state = newState;
      }
    } catch (e) {
      print('Error updating confirm password: $e');
    }
  }

  void toggleNewPasswordVisibility() {
    state = state.copyWith(
      isNewPasswordVisible: !state.isNewPasswordVisible,
    );
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(
      isConfirmPasswordVisible: !state.isConfirmPasswordVisible,
    );
  }

  Future<bool> resetPassword() async {
    if (!state.canResetPassword) return false;

    try {
      state = state.copyWith(
        isLoading: true,
        errorMessage: null,
      );

      // TODO: Implement actual reset password API call
      // For now, simulate API call
      await Future.delayed(const Duration(seconds: 2));

      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to reset password. Please try again.',
      );
      return false;
    }
  }

  bool _isValidPassword(String password) {
    try {
      if (password.isEmpty) return false;
      if (password.length > 128) return false; // Reasonable limit
      
      return PasswordValidator.isValid(password);
    } catch (e) {
      print('Error validating password: $e');
      return false;
    }
  }

  bool _isPasswordMatch(String password, String confirmPassword) {
    try {
      if (password.isEmpty || confirmPassword.isEmpty) return false;
      if (password.length > 128 || confirmPassword.length > 128) return false;
      
      return password == confirmPassword;
    } catch (e) {
      print('Error matching passwords: $e');
      return false;
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  void reset() {
    state = const ResetPasswordState();
  }
}