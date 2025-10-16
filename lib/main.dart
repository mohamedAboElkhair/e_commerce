import 'package:e_commerce/core/routing/router_generation_config.dart';
import 'package:e_commerce/core/styling/app_themes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'E-Commerce UI',
      theme: AppThemes.lightTheme,
      routerConfig: RouterGenerationConfig.goRouter,
      debugShowCheckedModeBanner: false, // This line removes the debug banner
    );
  }
}
