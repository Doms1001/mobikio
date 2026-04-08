import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/core/theme/app_theme.dart';
import 'package:mobi_kio/core/routes/app_routes.dart';
import 'package:mobi_kio/config/app_config.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // Initialize all controllers
    AppConfig.setupControllers();
  }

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
      
      // Global error handling
      home: const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      
      // Custom transitions
      defaultTransition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
