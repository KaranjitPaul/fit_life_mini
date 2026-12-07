import 'dart:async';

import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:fit_life_mini/controllers/auth_controller.dart';

import 'package:get/get.dart';

class SplashController extends GetxController {

  Timer? _timer;
  final AuthController authController = Get.find<AuthController>();

  @override
  void onReady() {
    super.onReady();

    _timer = Timer(const Duration(seconds: 2), () async {

      final isLoggedIn = await authController.checkSession();

      if (isClosed) return;

      Get.offNamed(
        isLoggedIn ? AppRoutes.home : AppRoutes.login,
      );

    });

  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

}