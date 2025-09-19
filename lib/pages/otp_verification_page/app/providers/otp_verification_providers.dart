import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/utils/services/auth_notifier.dart';
import '../viewmodels/otp_verification_state.dart';
import '../viewmodels/otp_verification_viewmodel.dart';

// Family provider that takes phone number as parameter
final otpVerificationViewModelProvider = StateNotifierProvider.family<OtpVerificationViewModel, OtpVerificationState, String>((ref, phoneNumber) {
  final authNotifier = ref.read(authProvider.notifier);
  
  return OtpVerificationViewModel(
    authNotifier: authNotifier,
    phoneNumber: phoneNumber,
  );
});