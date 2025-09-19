import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/textfield/utilities/email_validator.dart';
import '../../../../commons/components/textfield/utilities/mobile_validator.dart';
import '../../../../commons/components/textfield/utilities/password_validator.dart';
import '../../../../commons/utils/services/auth_notifier.dart';
import 'signup_state.dart';

class SignupViewModel extends StateNotifier<SignupState> {
  final AuthNotifier authNotifier;
  Timer? _validationTimer;

  SignupViewModel({
    required this.authNotifier,
  }) : super(const SignupState());

  void updateFullName(String fullName) {
    try {
      // Early return if value hasn't changed
      if (state.fullName == fullName) return;
      
      final isValid = _isValidFullName(fullName);
      final newState = state.copyWith(
        fullName: fullName,
        isFullNameValid: isValid,
        errorMessage: null,
      );
      
      // Only update if state actually changed
      if (newState != state) {
        state = newState;
      }
    } catch (e) {
      print('Error updating full name: $e');
    }
  }

  void updateEmail(String email) {
    try {
      // Early return if value hasn't changed
      if (state.email == email) return;
      
      // Update the email immediately but delay complex validation
      state = state.copyWith(
        email: email,
        errorMessage: null,
      );
      
      // Cancel previous validation timer
      _validationTimer?.cancel();
      
      // Debounce complex email validation
      _validationTimer = Timer(const Duration(milliseconds: 300), () {
        try {
          final isValid = _isValidEmail(email);
          final newState = state.copyWith(
            isEmailValid: isValid,
          );
          
          if (newState != state) {
            state = newState;
          }
        } catch (e) {
          print('Error in email validation timer: $e');
        }
      });
    } catch (e) {
      print('Error updating email: $e');
    }
  }

  void updateMobileNumber(String mobileNumber) {
    try {
      // Early return if value hasn't changed
      if (state.mobileNumber == mobileNumber) return;
      
      final isValid = _isValidMobile(mobileNumber);
      final newState = state.copyWith(
        mobileNumber: mobileNumber,
        isMobileValid: isValid,
        errorMessage: null,
      );
      
      // Only update if state actually changed
      if (newState != state) {
        state = newState;
      }
    } catch (e) {
      print('Error updating mobile number: $e');
    }
  }

  void updatePassword(String password) {
    try {
      // Early return if value hasn't changed
      if (state.password == password) return;
      
      final isValid = _isValidPassword(password);
      // Also check if confirm password still matches
      final isConfirmValid = state.confirmPassword.isNotEmpty 
          ? _isPasswordMatch(password, state.confirmPassword)
          : false;
      
      final newState = state.copyWith(
        password: password,
        isPasswordValid: isValid,
        isConfirmPasswordValid: isConfirmValid,
        errorMessage: null,
      );
      
      // Only update if state actually changed
      if (newState != state) {
        state = newState;
      }
    } catch (e) {
      print('Error updating password: $e');
    }
  }

  void updateConfirmPassword(String confirmPassword) {
    try {
      // Early return if value hasn't changed
      if (state.confirmPassword == confirmPassword) return;
      
      final isValid = _isPasswordMatch(state.password, confirmPassword);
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

  void togglePasswordVisibility() {
    state = state.copyWith(
      isPasswordVisible: !state.isPasswordVisible,
    );
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(
      isConfirmPasswordVisible: !state.isConfirmPasswordVisible,
    );
  }

  Future<bool> signup() async {
    if (!state.canSignup) return false;

    try {
      state = state.copyWith(
        loadingState: true,
        errorMessage: null,
      );

      // TODO: Implement actual signup logic
      // For now, simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock successful signup
      state = state.copyWith(
        loadingState: false,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(
        loadingState: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  Future<bool> signupWithGoogle() async {
    try {
      state = state.copyWith(
        loadingState: true,
        errorMessage: null,
      );

      // TODO: Implement Google signup logic
      await Future.delayed(const Duration(seconds: 2));

      state = state.copyWith(
        loadingState: false,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(
        loadingState: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  Future<bool> signupWithApple() async {
    try {
      state = state.copyWith(
        loadingState: true,
        errorMessage: null,
      );

      // TODO: Implement Apple signup logic
      await Future.delayed(const Duration(seconds: 2));

      state = state.copyWith(
        loadingState: false,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(
        loadingState: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  void reset() {
    state = const SignupState();
  }

  bool _isValidFullName(String fullName) {
    try {
      if (fullName.isEmpty) return false;
      final trimmed = fullName.trim();
      return trimmed.length >= 2 && trimmed.length <= 50;
    } catch (e) {
      print('Error validating full name: $e');
      return false;
    }
  }

  bool _isValidEmail(String email) {
    try {
      if (email.isEmpty) return false;
      if (email.length > 254) return false; // RFC limit
      
      // Simple email validation to avoid complex regex issues
      if (!email.contains('@')) return false;
      final parts = email.split('@');
      if (parts.length != 2) return false;
      if (parts[0].isEmpty || parts[1].isEmpty) return false;
      if (!parts[1].contains('.')) return false;
      
      return EmailValidator.isValid(email);
    } catch (e) {
      print('Error validating email: $e');
      return false;
    }
  }

  bool _isValidMobile(String mobile) {
    try {
      if (mobile.isEmpty) return false;
      if (mobile.length > 15) return false; // Prevent very long strings
      
      return MobileValidator.isValid(mobile);
    } catch (e) {
      print('Error validating mobile: $e');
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

  @override
  void dispose() {
    _validationTimer?.cancel();
    super.dispose();
  }
}