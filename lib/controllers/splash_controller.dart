import 'dart:async';

import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  Timer? _timer;
  bool isLoggedIn = false; //for user session

  @override
  void onInit() {
    super.onInit();
    isLoggedIn = false; //Will be implemented later for user session
  }

  @override
  void onReady() {
    _timer = Timer(Duration(seconds: 2), () {
      Get.offNamed(isLoggedIn ? AppRoutes.home : AppRoutes.login);
    });
    super.onReady();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
