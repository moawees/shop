import 'package:flutter/material.dart';
import 'package:shop/core/router/app_router.dart';
import 'package:shop/core/router/routes.dart';
import 'package:shop/core/themes/color_manager.dart';

class ShopApp extends StatelessWidget {
  final AppRouter appRouter;
  const ShopApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: ColorManager.primaryColor,
        scaffoldBackgroundColor: ColorManager.backgroundColor,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.splash,
      onGenerateRoute: appRouter.onGenrateRouter,
    );
  }
}
