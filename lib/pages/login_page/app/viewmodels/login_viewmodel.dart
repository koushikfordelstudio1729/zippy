import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/textfield/utilities/email_validator.dart';
import '../../../../commons/components/textfield/utilities/mobile_validator.dart';
import '../../../../commons/components/textfield/utilities/password_validator.dart';
import '../../../../commons/utils/services/auth_notifier.dart';
import '../../domain/usecases/login_usecase.dart';
import 'login_state.dart';

class LoginViewModel extends StateNotifier<LoginState> {
  final LoginUseCase loginUseCase;
  final AuthNotifier authNotifier;
  Timer? _validationTimer;

  LoginViewModel({
    required this.loginUseCase,
    required this.authNotifier,
  }) : super(const LoginState());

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

  void updatePassword(String password) {
    try {
      // Early return if value hasn't changed
      if (state.password == password) return;
      
      final isValid = _isValidPassword(password);
      final newState = state.copyWith(
        password: password,
        isPasswordValid: isValid,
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

  void togglePasswordVisibility() {
    state = state.copyWith(
      isPasswordVisible: !state.isPasswordVisible,
    );
  }

  void toggleRememberMe() {
    state = state.copyWith(
      rememberMe: !state.rememberMe,
    );
  }

  Future<bool> login({required String email, required String password, required bool rememberMe}) async {
    if (!state.canLogin) return false;

    try {
      state = state.copyWith(
        loadingState: true,
        errorMessage: null,
      );

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      // Dummy credentials for testing - use these to access home page:
      // Email/Mobile: test@gmail.com or 9876543210
      // Password: 123456
      final testCredentials = [
        {'email': 'test@gmail.com', 'password': '123456'},
        {'email': '9876543210', 'password': '123456'},
        {'email': 'admin@frovo.com', 'password': 'admin123'},
        {'email': '8888888888', 'password': 'password'},
      ];

      bool isValidCredential = false;
      for (var credential in testCredentials) {
        if ((state.email == credential['email']) && 
            (state.password == credential['password'])) {
          isValidCredential = true;
          break;
        }
      }

      if (!isValidCredential) {
        state = state.copyWith(
          loadingState: false,
          errorMessage: 'Invalid credentials. Try: test@gmail.com / 123456',
        );
        return false;
      }

      // Login successful - set user as authenticated for testing
      authNotifier.setTestAuthState(state.email);
      
      state = state.copyWith(
        loadingState: false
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
    state = const LoginState();
  }

  bool _isValidEmail(String input) {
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

  @override
  void dispose() {
    _validationTimer?.cancel();
    super.dispose();
  }
}