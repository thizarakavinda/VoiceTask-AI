import 'package:flutter/material.dart';
import 'package:voice_task_ai/features/auth/screens/login_screen.dart';
import 'package:voice_task_ai/features/auth/screens/register_screen.dart';
import 'package:voice_task_ai/features/landing/onboard_screen.dart';
import 'package:voice_task_ai/features/landing/splash_screen.dart';

class AppRoutes {
  const AppRoutes._();
  static const String splash = '/';
  static const String onBoard = '/Onboard';
  static const String register = '/register';
  static const String login = '/login';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    onBoard: (context) => const OnboardScreen(),
    register: (context) => const RegisterScreen(),
    login: (context) => const LoginScreen(),

  };
}
