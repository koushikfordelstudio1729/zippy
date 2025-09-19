import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../viewmodels/reset_password_state.dart';
import '../viewmodels/reset_password_viewmodel.dart';

// Reset Password View Model Provider
final resetPasswordViewModelProvider = StateNotifierProvider<ResetPasswordViewModel, ResetPasswordState>((ref) {
  return ResetPasswordViewModel();
});