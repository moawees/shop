import 'package:flutter/material.dart';
import 'package:shop/core/router/routes.dart';

class AppRouter {
  MaterialPageRoute onGenrateRouter(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => Container());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
