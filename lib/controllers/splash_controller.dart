import 'dart:async';

import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:fit_life_mini/controllers/auth_controller.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SplashController extends GetxController {
  Timer? _timer;
  final AuthController authController = Get.find<AuthController>();
  final box  = GetStorage();

  @override
  void onReady() {
    super.onReady();

    _timer = Timer(const Duration(seconds: 2), () async {
      final isLoggedIn = await authController.checkSession();

      if (isClosed) return;

      if (isLoggedIn) {
        Get.offAllNamed(AppRoutes.home);
        return;
      }

      // Check onboarding completion
      final onboardingCompleted = box.read('onboarding_completed') ?? false;
      
      if (onboardingCompleted) {
        Get.offAllNamed(AppRoutes.login);
      } else {
        Get.offAllNamed(AppRoutes.onboarding);
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
