import 'package:flutter/material.dart';
import 'package:voice_task_ai/features/auth/screens/login_screen.dart';
import 'package:voice_task_ai/features/auth/screens/register_screen.dart';
import 'package:voice_task_ai/features/home/screens/bottom_bar.dart';
import 'package:voice_task_ai/features/home/screens/main_home.dart';
import 'package:voice_task_ai/features/landing/onboard_screen.dart';
import 'package:voice_task_ai/features/landing/splash_screen.dart';
import 'package:voice_task_ai/features/profile/screens/profile_screen.dart';

class AppRoutes {
  const AppRoutes._();
  static const String splash = '/';
  static const String onBoard = '/Onboard';
  static const String register = '/register';
  static const String login = '/login';
  static const String bottomBar = '/bottom';
  static const String home = '/home';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    onBoard: (context) => const OnboardScreen(),
    register: (context) => const RegisterScreen(),
    login: (context) => const LoginScreen(),
    bottomBar: (context) => const BottomBar(),
    home: (context) => const MainHome(),
    profile: (context) => const ProfileScreen(),
  };
}
