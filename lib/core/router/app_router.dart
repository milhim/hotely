import 'package:flutter/material.dart';
import 'package:hotely/core/router/app_routes.dart';
import 'package:hotely/features/splash/view/splash_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => SplashPage());
      // case AppRoutes.login:
      //   return MaterialPageRoute(builder: (_) => LoginPage());
      // case AppRoutes.home:
      //   return MaterialPageRoute(builder: (_) => HomePage());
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
