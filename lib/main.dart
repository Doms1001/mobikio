import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/core/theme/app_theme.dart';
import 'package:mobi_kio/core/routes/app_routes.dart';
import 'package:mobi_kio/config/app_config.dart';

void main() {
  // ✅ Initialize controllers ONCE here
  AppConfig.setupControllers();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Mobikio - Food Ordering',
      debugShowCheckedModeBanner: false,

      // Theme
      theme: AppTheme.lightTheme(),

      // Routing
      initialRoute: AppRoutes.initialRoute,
      getPages: AppRoutes.pages,

      // Optional global transition
      defaultTransition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
