import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_application/features/auth/presentation/screens/register/register_page.dart';
import 'package:to_do_application/features/diary/presentation/screens/add_diary_page/add_diary_page.dart';
import 'package:to_do_application/features/user/presentation/screens/welcome_page.dart';
import 'package:to_do_application/features/auth/presentation/screens/forgot_password/forgot_password_page.dart';
import 'package:to_do_application/features/auth/presentation/screens/forgot_password/send_reset_password_page.dart';
import 'package:to_do_application/features/auth/presentation/screens/login/login_page.dart';
import 'package:to_do_application/navigation_menu.dart';
import 'package:to_do_application/splash_screen.dart';

class CustomRouter {
  static GoRouter router() {
    return GoRouter(
      initialLocation: "/SplashScreen",
      routes: [
        GoRoute(
          path: "/SplashScreen",
          builder: (_, __) => const SplashScreen(),
        ),
        GoRoute(
          path: "/main",
          builder: (_, __) => const NavigationMenu(),
        ),
        GoRoute(
          path: "/LoginPage",
          builder: (_, __) => const LoginPage(),
        ),
        GoRoute(
          path: "/NavigationMenu",
          builder: (_, __) => const NavigationMenu(),
        ),
        GoRoute(
          path: "/CreateAccountPage",
          builder: (_, __) => const RegisterPage(),
        ),
        GoRoute(
          path: "/WelcomePage",
          builder: (_, __) => const WelcomePage(),
        ),
        GoRoute(
          path: "/ForgotPasswordPage",
          builder: (_, __) => const ForgotPasswordPage(),
        ),
        GoRoute(
          path: "/SendResetPasswordPage",
          builder: (_, __) => const SendResetPasswordPage(),
        ),
        GoRoute(
          path: "/addDiaryPage",
          pageBuilder: (context, state) {
            return CustomTransitionPage(
              child: AddDiaryPage(),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return SlideTransition(
                  position: animation.drive(
                    Tween<Offset>(
                      begin: Offset(0, 1),
                      end: Offset.zero,
                    ).chain(
                      CurveTween(curve: Curves.easeOutQuart),
                    ),
                  ),
                  child: child,
                );
              },
            );
          },
        ),
      ],
    );
  }
}
