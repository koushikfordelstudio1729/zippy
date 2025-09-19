import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../commons/components/button/app/views/solid_button_widget.dart';
import '../../../../commons/components/textfield/app/views/mobile_textfield_widget.dart';
import '../providers/forgot_password_providers.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final forgotPasswordState = ref.watch(forgotPasswordViewModelProvider);
    final viewModel = ref.read(forgotPasswordViewModelProvider.notifier);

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
                    const Padding(
                      padding: EdgeInsets.fromLTRB(24.0, 32.0, 24.0, 0),
                      child: Column(
                        children: [
                          // Title
                          Text(
                            'Forgot password',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 32),
                        ],
                      ),
                    ),

                    // Scrollable form fields
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Form(
                          key: _formKey,
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                // Email/Mobile Number Field
                                const Text(
                                  'Enter registered Email/Mobile',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                MobileTextFieldWidget(
                                  hintText: '8xxxx0570',
                                  initialText: forgotPasswordState.emailOrMobile,
                                  onTextChanged: (value) {
                                    viewModel.updateEmailOrMobile(value);
                                  },
                                ),

                                const SizedBox(height: 32),

                                // Error message
                                if (forgotPasswordState.errorMessage != null)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 16),
                                    child: Text(
                                      forgotPasswordState.errorMessage!,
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
                    ),

                    // Fixed button at bottom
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
                          // Send Reset Link Button
                          SolidButtonWidget(
                            label: 'Send Reset Link',
                            onPressed: _handleSendResetLink,
                            isEnabled: forgotPasswordState.canSendResetLink,
                            isLoading: forgotPasswordState.isLoading,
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

  void _handleSendResetLink() async {
    final success = await ref.read(forgotPasswordViewModelProvider.notifier).sendResetLink();

    if (mounted) {
      if (success) {
        final forgotPasswordState = ref.read(forgotPasswordViewModelProvider);
        final emailOrMobile = forgotPasswordState.emailOrMobile;
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Reset link sent! Please verify your OTP.'),
            backgroundColor: Colors.green,
          ),
        );
        
        // Navigate to OTP verification page with email/mobile
        context.go('/otp-verification/$emailOrMobile?flow=forgot-password');
      } else {
        final errorMessage = ref.read(forgotPasswordViewModelProvider).errorMessage;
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