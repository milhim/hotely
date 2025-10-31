import 'package:flutter/material.dart';
import 'package:hotely/core/router/app_routes.dart';
import 'package:hotely/features/auth/view/pages/login_page.dart';
import 'package:hotely/features/home/view/pages/home_page.dart';
import 'package:hotely/features/home/view/pages/profile_page.dart';
import 'package:hotely/features/splash/view/pages/splash_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const ProfilePage());
      default:
        //TODO replace with 404 widget
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
