import 'package:fit_life_mini/controllers/auth_controller.dart';
import 'package:fit_life_mini/routes/app_pages.dart';
import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:fit_life_mini/theme/app_theme.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // INITIALIZE STORAGE
  await GetStorage.init();

  // REGISTER AUTH CONTROLLER
  Get.put(AuthController(), permanent: true);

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
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
