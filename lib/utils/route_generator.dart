import 'package:flutter/material.dart';
import 'package:auth_app/screens/login_screen.dart';
import 'package:auth_app/screens/register_screen.dart';
import 'package:auth_app/screens/home_screen.dart';
import 'package:auth_app/screens/forget_password_screen.dart';


class RouteGenerator {
  static const String initial = '/';
  static const String home = '/home';
  static const String  login  = '/login';
  static const String forgetpassword = '/forget_password';
  static const String register = '/register';


   static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case initial:
        return MaterialPageRoute(builder: (_) => Homescreen());
      case home:
        return MaterialPageRoute(builder: (_) => Homescreen());
      case login:
        return MaterialPageRoute(builder: (_) => Loginscreen());
      case forgetpassword:
        return MaterialPageRoute(builder: (_) => Forgetpasswordscreen());
      case register:
        return MaterialPageRoute(builder: (_) => Registerscreen());
     
      default:
        return _errorRoute();
    }
  }

  // This method is outside the generateRoute method — at class level!
  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Page not found')),
      ),
    );
  }
}
