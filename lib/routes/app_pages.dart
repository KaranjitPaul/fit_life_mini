import 'package:fit_life_mini/controllers/workout_controller.dart';
import 'package:fit_life_mini/views/bottom%20nav%20screens/add_workout_screen.dart';
import 'package:fit_life_mini/views/auth/signup_screen.dart';
import 'package:fit_life_mini/views/home_screen.dart';
import 'package:fit_life_mini/views/auth/login_screen.dart';
import 'package:fit_life_mini/views/splash_screen.dart';

import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:get/get.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => SplashScreen()),
    GetPage(name: AppRoutes.login, page: () => LoginScreen()),
    GetPage(name: AppRoutes.signup, page: () => SignupScreen()),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<WorkoutController>(() => WorkoutController());
      }),
    ),
    GetPage(name: AppRoutes.addWorkout, page: () => AddWorkoutScreen()),
  ];
}