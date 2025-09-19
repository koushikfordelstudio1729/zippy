import 'dart:async';

import 'package:frovo/commons/utils/services/auth_notifier.dart';
import 'package:frovo/pages/forgot_password_page/app/views/forgot_password_page.dart';
import 'package:frovo/pages/home_page/app/views/home_page.dart';
import 'package:frovo/pages/login_page/app/views/login_page.dart';
import 'package:frovo/pages/login_page/app/views/widgets/change_password_while_login_page.dart';
import 'package:frovo/pages/otp_verification_page/app/views/otp_verification_page.dart';
import 'package:frovo/pages/reset_password_page/app/views/reset_password_page.dart';
import 'package:frovo/pages/signup_page/app/views/sign_up_page.dart';
import 'package:frovo/pages/welcome_page/app/views/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import './route_tracker.dart';

// auth_provider.dart

class AppRouter {
  final GoRouter router;

  AppRouter(WidgetRef ref)
      : router = GoRouter(
          navigatorKey: appNavigatorKey,
          observers: [
            NavigatorObserverWrapper(
              onRouteChanged: (previous, current) {
                previousRouteName = previous?.settings.name;
                print(
                    '➡️ Moved from $previousRouteName to ${current.settings.name}');
              },
            ),
          ],
          refreshListenable:
              GoRouterRefreshStream(ref.watch(authProvider.notifier).stream),
          redirect: (context, state) {
            final authState = ref.read(authProvider);
            final isAuthenticated = authState.isLoggedIn;

            final isPublicRoute = state.matchedLocation == '/' ||
                state.matchedLocation == '/login' ||
                state.matchedLocation == '/signup' ||
                state.matchedLocation.contains('forgot-password') ||
                state.matchedLocation.contains('reset-password') ||
                state.matchedLocation.contains('otp-verification') ||
                state.matchedLocation.contains('change-password-while-login');


            if (!isAuthenticated && !isPublicRoute) {
              return '/';
            }

            if (!isAuthenticated &&
                state.matchedLocation.contains('change-password-while-login')) {
              return null; // Allow access to change password page
            }

            if (isAuthenticated && isPublicRoute) {
              return '/home';
            }

            return null;
          },
          routes: [
            // Public Routes
            GoRoute(
              path: '/',
              name: 'WelcomePage',
              builder: (context, state) => const WelcomePage(),
            ),
            // Authenticated Routes
            GoRoute(
              path: '/home',
              name: 'HomePage',
              builder: (context, state) => const HomePage(),
            ),
            GoRoute(
              path: '/signup',
              name: 'SignUpPage',
              builder: (context, state) => const SignUpPage(),
            ),
            GoRoute(
              path: '/forgot-password',
              name: 'ForgotPasswordPage',
              builder: (context, state) => const ForgotPasswordPage(),
            ),
            GoRoute(
              path: '/reset-password',
              name: 'ResetPasswordPage',
              builder: (context, state) => const ResetPasswordPage(),
            ),
            GoRoute(
              path: '/otp-verification/:phoneNumber',
              name: 'OtpVerificationPage',
              builder: (context, state) {
                final phoneNumber = state.pathParameters['phoneNumber']!;
                final flow = state.uri.queryParameters['flow'];
                return OtpVerificationPage(
                  phoneNumber: phoneNumber,
                  flow: flow,
                );
              },
            ),
            GoRoute(
              path: '/login',
              name: 'LoginPage',
              builder: (context, state) => const LoginPage(),
              routes: [
                GoRoute(
                  path: 'change-password-while-login',
                  name: 'ChangePasswordWhileLogin',
                  builder: (context, state) =>
                      const ChangePasswordWhileLoginPage(),
                ),
              ],
            ),
          ],
        );

}

// Helper class to convert StateNotifier stream to Listenable
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
          (dynamic _) => notifyListeners(),
        );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

}
