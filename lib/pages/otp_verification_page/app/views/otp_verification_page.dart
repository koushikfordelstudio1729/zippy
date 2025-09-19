import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../commons/components/button/app/views/solid_button_widget.dart';
import '../providers/otp_verification_providers.dart';

class OtpVerificationPage extends ConsumerStatefulWidget {
  final String phoneNumber;
  final String? flow; // 'signup' or 'forgot-password'

  const OtpVerificationPage({
    super.key,
    required this.phoneNumber,
    this.flow,
  });

  @override
  ConsumerState<OtpVerificationPage> createState() =>
      _OtpVerificationPageState();
}

class _OtpVerificationPageState extends ConsumerState<OtpVerificationPage> {
  final List<TextEditingController> _controllers =
      List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final otpState =
        ref.watch(otpVerificationViewModelProvider(widget.phoneNumber));
    final viewModel =
        ref.read(otpVerificationViewModelProvider(widget.phoneNumber).notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Top area with yellow background extending above safe area
          Container(
            color: const Color(0xFFFFE234),
            child: Column(
              children: [
                Container(
                  height: MediaQuery.of(context).padding.top,
                  color: const Color(0xFFFFE234),
                ),
                // Header content
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'LOGO',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Form container with white background extending to bottom
          Expanded(
            child: SafeArea(
              top: false,
              bottom: true,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  children: [
                    // Fixed title section
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24.0, 32.0, 24.0, 0),
                      child: Column(
                        children: [
                          // Title
                          const Text(
                            'Verify your number',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          // Subtitle with phone number
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                                height: 1.4,
                              ),
                              children: [
                                const TextSpan(
                                    text:
                                        'We have sent you OTP on your number\n'),
                                TextSpan(
                                  text: '+91${otpState.maskedPhoneNumber}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),

                    // Scrollable OTP input section
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              // OTP Input Fields
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: List.generate(6, (index) {
                                  return Container(
                                    width: 45,
                                    height: 55,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF5F5F5),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color:
                                            otpState.otpDigits[index].isNotEmpty
                                                ? const Color(0xFFFE9934)
                                                : Colors.transparent,
                                        width: 2,
                                      ),
                                    ),
                                    child: TextField(
                                      controller: _controllers[index],
                                      focusNode: _focusNodes[index],
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      keyboardType: TextInputType.number,
                                      maxLength: 1,
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        counterText: '',
                                      ),
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                      ],
                                      onChanged: (value) {
                                        viewModel.updateOtpDigit(index, value);

                                        if (value.isNotEmpty) {
                                          // Move to next field
                                          if (index < 5) {
                                            _focusNodes[index + 1]
                                                .requestFocus();
                                          }
                                        } else {
                                          // Move to previous field
                                          if (index > 0) {
                                            _focusNodes[index - 1]
                                                .requestFocus();
                                          }
                                        }
                                      },
                                      onTap: () {
                                        _controllers[index].selection =
                                            TextSelection.fromPosition(
                                          TextPosition(
                                              offset: _controllers[index]
                                                  .text
                                                  .length),
                                        );
                                      },
                                    ),
                                  );
                                }),
                              ),

                              const SizedBox(height: 24),

                              // Timer
                              Text(
                                '${otpState.formattedTimer} sec.',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),

                              const SizedBox(height: 24),

                              // Didn't get OTP section
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Didn't get otp?",
                                    style: TextStyle(
                                      fontSize: 14,
                                      // color: Colors.grey,
                                      color: otpState.canResend &&
                                              !otpState.isResendLoading
                                          ? Colors.black
                                          : Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  GestureDetector(
                                    onTap: otpState.canResend &&
                                            !otpState.isResendLoading
                                        ? _handleResendOtp
                                        : null,
                                    child: Text(
                                      'Resend',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: otpState.canResend &&
                                                !otpState.isResendLoading
                                            ? Colors.red
                                            : Colors.grey,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  if (otpState.isResendLoading)
                                    const Padding(
                                      padding: EdgeInsets.only(left: 8),
                                      child: SizedBox(
                                        width: 12,
                                        height: 12,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  Color(0xFFFE9934)),
                                        ),
                                      ),
                                    ),
                                ],
                              ),

                              const SizedBox(height: 32),

                              // Error message
                              if (otpState.errorMessage != null)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: Text(
                                    otpState.errorMessage!,
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontSize: 14,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Fixed buttons at bottom
                    Container(
                      padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 0),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        border: Border(
                          top: BorderSide(
                            color: Color(0xFFE5E5E5),
                            width: 1,
                          ),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Verify OTP Button
                          SolidButtonWidget(
                            label: 'Verify OTP',
                            onPressed: _handleVerifyOtp,
                            isEnabled: otpState.canVerify,
                            isLoading: otpState.isLoading,
                            backgroundColor: const Color(0xFFFE9934),
                            disableBackgroundColor:
                                const Color(0xFFFE9934).withValues(alpha: 0.6),
                            labelColor: Colors.white,
                          ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleVerifyOtp() async {
    final success = await ref
        .read(otpVerificationViewModelProvider(widget.phoneNumber).notifier)
        .verifyOtp();

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('OTP verified successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        
        // Navigate based on flow
        if (widget.flow == 'forgot-password') {
          // Navigate to reset password page
          context.go('/reset-password');
        } else {
          // Default: Navigate to home page (for signup)
          context.go('/home');
        }
      } else {
        final errorMessage = ref
            .read(otpVerificationViewModelProvider(widget.phoneNumber))
            .errorMessage;
        if (errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  void _handleResendOtp() async {
    final success = await ref
        .read(otpVerificationViewModelProvider(widget.phoneNumber).notifier)
        .resendOtp();

    if (mounted) {
      if (success) {
        // Clear all OTP input fields
        for (int i = 0; i < _controllers.length; i++) {
          _controllers[i].clear();
        }

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('OTP sent successfully!'),
            backgroundColor: Colors.green,
          ),
        );

        // Focus on first field
        _focusNodes[0].requestFocus();
      } else {
        final errorMessage = ref
            .read(otpVerificationViewModelProvider(widget.phoneNumber))
            .errorMessage;
        if (errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }
}
