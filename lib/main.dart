import 'package:fit_life_mini/routes/app_pages.dart';
import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:fit_life_mini/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'views/splash_screen.dart';

void main() {
  runApp(const FitLifeApp());
}

class FitLifeApp extends StatelessWidget {
  const FitLifeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FitLife Mini',
      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      themeMode: .system,
      home: SplashScreen(),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
