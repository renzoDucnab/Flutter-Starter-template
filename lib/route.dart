import 'package:flutter/material.dart';
import 'package:my_app/screens/login_screen.dart';
import 'package:my_app/screens/register_screen.dart';
import 'package:my_app/screens/forgot_password_screen.dart';
import 'package:my_app/screens/home_screen.dart';
import 'package:my_app/screens/service_screen.dart';
import 'package:my_app/screens/setting_screen.dart';
import 'package:my_app/screens/profile_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotpassword = '/forgotpassword';
  static const String home = '/home';
  static const String services = '/services';
  static const String settings = '/settings';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    forgotpassword: (context) => const ForgotPasswordScreen(),
    home: (context) => const HomeScreen(),
    services: (context) => const ServiceScreen(),
    settings: (context) => const SettingScreen(),
    profile: (context) => const ProfileScreen(),
  };
}
