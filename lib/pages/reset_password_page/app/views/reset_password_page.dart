import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../commons/components/button/app/views/solid_button_widget.dart';
import '../../../../commons/components/textfield/app/views/password_textfield_widget.dart';
import '../providers/reset_password_providers.dart';

class ResetPasswordPage extends ConsumerStatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  ConsumerState<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends ConsumerState<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final resetPasswordState = ref.watch(resetPasswordViewModelProvider);
    final viewModel = ref.read(resetPasswordViewModelProvider.notifier);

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
                            'Reset password',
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
                                // New Password Field
                                const Text(
                                  'New password',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                PasswordTextFieldWidget(
                                  hintText: '••••••••',
                                  initialText: resetPasswordState.newPassword,
                                  onTextChanged: (value) {
                                    viewModel.updateNewPassword(value);
                                  },
                                ),

                                const SizedBox(height: 20),

                                // Confirm Password Field
                                const Text(
                                  'Confirm password',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                PasswordTextFieldWidget(
                                  hintText: '••••••••',
                                  initialText: resetPasswordState.confirmPassword,
                                  onTextChanged: (value) {
                                    viewModel.updateConfirmPassword(value);
                                  },
                                ),

                                const SizedBox(height: 32),

                                // Error message
                                if (resetPasswordState.errorMessage != null)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 16),
                                    child: Text(
                                      resetPasswordState.errorMessage!,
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
                          // Reset Password Button
                          SolidButtonWidget(
                            label: 'Reset password',
                            onPressed: _handleResetPassword,
                            isEnabled: resetPasswordState.canResetPassword,
                            isLoading: resetPasswordState.isLoading,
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

  void _handleResetPassword() async {
    final success = await ref.read(resetPasswordViewModelProvider.notifier).resetPassword();

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Password reset successful!'),
            backgroundColor: Colors.green,
          ),
        );
        
        // Navigate to login page
        context.go('/login');
      } else {
        final errorMessage = ref.read(resetPasswordViewModelProvider).errorMessage;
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