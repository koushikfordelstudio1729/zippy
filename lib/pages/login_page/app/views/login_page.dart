import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frovo/commons/constants/app_images.dart';
import '../../../../commons/components/button/app/views/solid_button_widget.dart';
import '../../../../commons/components/textfield/app/views/mobile_textfield_widget.dart';
import '../../../../commons/components/textfield/app/views/password_textfield_widget.dart';
import '../providers/login_providers.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginViewModelProvider);
    final viewModel = ref.read(loginViewModelProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white, // White background for bottom safe area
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
                      // Sign Up button positioned on the right
                    ],
                  ),
                ),

                // Vending Machine Illustration
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: Center(
                    child: Image.asset(
                      AppImages.vendingMachine,
                      height: 120,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),

          // Form container with white background extending to bottom
          Expanded(
            child: SafeArea(
              top: false, // Top safe area handled manually above
              bottom: true, // Apply bottom safe area here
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
                            'Login to your account',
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
                                  'Email/Mobile number',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                MobileTextFieldWidget(
                                  hintText: '8xxxx0570',
                                  initialText: loginState.email,
                                  onTextChanged: (value) {
                                    viewModel.updateEmail(value);
                                  },
                                ),

                                const SizedBox(height: 20),

                                // Password Field
                                const Text(
                                  'Your Password',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                PasswordTextFieldWidget(
                                  hintText: '••••••••',
                                  initialText: loginState.password,
                                  onTextChanged: (value) {
                                    viewModel.updatePassword(value);
                                  },
                                ),

                                const SizedBox(height: 16),

                                // Forgot Password Link
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: GestureDetector(
                                    onTap: () {
                                      context.go('/forgot-password');
                                    },
                                    child: const Text(
                                      'Forgot password?',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 20),
                              ],
                            ),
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
                          // Login Button
                          SolidButtonWidget(
                            label: 'Login',
                            onPressed: _handleLogin,
                            isEnabled: loginState.canLogin,
                            isLoading: loginState.isLoading,
                            backgroundColor: const Color(0xFFFE9934),
                            disableBackgroundColor:
                                const Color(0xFFFE9934).withValues(alpha: 0.6),
                            labelColor: Colors.white,
                          ),

                          const SizedBox(height: 16),

                          // Or continue with text with dividers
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

                          // Google Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _handleGoogleLogin,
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

                          // Apple Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _handleAppleLogin,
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

  void _handleLogin() async {
    final success = await ref.read(loginViewModelProvider.notifier).login(
          email: ref.read(loginViewModelProvider).email,
          password: ref.read(loginViewModelProvider).password,
          rememberMe: false,
        );

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login successful!'),
            backgroundColor: Colors.green,
          ),
        );
        // Small delay to ensure auth state is set, then navigate to home
        await Future.delayed(const Duration(milliseconds: 100));
        if (mounted) {
          context.go('/home');
        }
      } else {
        final errorMessage = ref.read(loginViewModelProvider).errorMessage;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage ?? 'Login failed. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _handleGoogleLogin() async {
    // TODO: Implement Google login logic
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Google login coming soon!'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _handleAppleLogin() async {
    // TODO: Implement Apple login logic
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Apple login coming soon!'),
        backgroundColor: Colors.black,
      ),
    );
  }
}
