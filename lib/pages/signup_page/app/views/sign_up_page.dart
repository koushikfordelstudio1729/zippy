import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frovo/commons/components/button/app/views/solid_button_widget.dart';
import 'package:frovo/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:frovo/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:frovo/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:frovo/commons/components/textfield/app/views/password_textfield_multi_validation_widget.dart';
import 'package:frovo/commons/constants/app_images.dart';
import 'package:go_router/go_router.dart';

import '../providers/signup_providers.dart';

class SignUpPage extends ConsumerStatefulWidget {
  const SignUpPage({super.key});

  @override
  ConsumerState<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends ConsumerState<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final signupState = ref.watch(signupViewModelProvider);
    final viewModel = ref.read(signupViewModelProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            color: const Color(0xFFFFE234),
            child: Column(
              children: [
                Container(
                  height: MediaQuery.of(context).padding.top,
                  color: const Color(0xFFFFE234),
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Stack(
                    children: [
                      // Centered Logo
                      Center(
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
                      // Log In button positioned on the right
                      Positioned(
                        right: 0,
                        child: TextButton(
                          onPressed: () => context.go('/login'),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 8),
                          ),
                          child: const Text(
                            'Log In',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
                    const Padding(
                      padding: EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 0),
                      child: Column(
                        children: [
                          SizedBox(height: 20),
                          Text(
                            'SignUp to your account',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 30),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Form(
                          key: _formKey,
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const Text(
                                  'Full Name',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                AlphaNumericTextfieldWidget(
                                  hintText: 'John Doe',
                                  initialText: signupState.fullName,
                                  onTextChanged: (value) {
                                    viewModel.updateFullName(value);
                                  },
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  'Email',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                EmailTextFieldWidget(
                                  hintText: 'Sankalphel9@gmail.com',
                                  initialText: signupState.email,
                                  onTextChanged: (value) {
                                    viewModel.updateEmail(value);
                                  },
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  'Mobile Number',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                MobileTextFieldWidget(
                                  hintText: '8xxxx0570',
                                  initialText: signupState.mobileNumber,
                                  onTextChanged: (value) {
                                    viewModel.updateMobileNumber(value);
                                  },
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  'Your Password',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                PasswordTextFieldMultiValidationWidget(
                                  initialText: signupState.password,
                                  onTextChanged: (value) {
                                    viewModel.updatePassword(value);
                                  },
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  'Confirm Your Password',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                PasswordTextFieldMultiValidationWidget(
                                  initialText: signupState.confirmPassword,
                                  onTextChanged: (value) {
                                    viewModel.updateConfirmPassword(value);
                                  },
                                ),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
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
                          SolidButtonWidget(
                            label: 'Register',
                            onPressed: _handleSignUp,
                            isEnabled: signupState.canSignup,
                            isLoading: signupState.isLoading,
                            backgroundColor: const Color(0xFFFE9934),
                            disableBackgroundColor:
                                const Color(0xFFFE9934).withValues(alpha: 0.6),
                            labelColor: Colors.white,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: const Color(0xFFE5E5E5),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  'Or continue with',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: const Color(0xFFE5E5E5),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _handleGoogleSignUp,
                              icon: Image.asset(
                                AppImages.googleImage,
                                height: 20,
                                width: 20,
                              ),
                              label: const Text(
                                'Continue with Google',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4285F4),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _handleAppleSignUp,
                              icon:
                                  const Icon(Icons.apple, color: Colors.white),
                              label: const Text(
                                'Continue with Apple',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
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

  void _handleSignUp() async {
    final success = await ref.read(signupViewModelProvider.notifier).signup();

    if (mounted) {
      if (success) {
        final signupState = ref.read(signupViewModelProvider);
        final phoneNumber = signupState.mobileNumber;
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sign up successful! Please verify your phone number.'),
            backgroundColor: Colors.green,
          ),
        );
        
        // Navigate to OTP verification page with phone number
        context.go('/otp-verification/$phoneNumber');
      } else {
        final errorMessage = ref.read(signupViewModelProvider).errorMessage;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage ?? 'Sign up failed. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _handleGoogleSignUp() async {
    final success =
        await ref.read(signupViewModelProvider.notifier).signupWithGoogle();

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Google sign up successful!'),
            backgroundColor: Colors.green,
          ),
        );
        context.go('/login');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Google sign up failed. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _handleAppleSignUp() async {
    final success =
        await ref.read(signupViewModelProvider.notifier).signupWithApple();

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Apple sign up successful!'),
            backgroundColor: Colors.green,
          ),
        );
        context.go('/login');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Apple sign up failed. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
