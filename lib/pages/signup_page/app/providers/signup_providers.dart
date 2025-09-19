import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/utils/services/auth_notifier.dart';
import '../viewmodels/signup_state.dart';
import '../viewmodels/signup_viewmodel.dart';

// View Model Provider
final signupViewModelProvider = StateNotifierProvider<SignupViewModel, SignupState>((ref) {
  final authNotifier = ref.read(authProvider.notifier);
  
  return SignupViewModel(
    authNotifier: authNotifier,
  );
});