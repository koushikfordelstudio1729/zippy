import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../viewmodels/forgot_password_state.dart';
import '../viewmodels/forgot_password_viewmodel.dart';

// Forgot Password View Model Provider
final forgotPasswordViewModelProvider = StateNotifierProvider<ForgotPasswordViewModel, ForgotPasswordState>((ref) {
  return ForgotPasswordViewModel();
});