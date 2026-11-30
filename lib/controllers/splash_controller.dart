import 'package:fit_life_mini/views/auth/login_screen.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    navigateToNext();
  }

  void navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));

    Get.off(LoginScreen());
  }
}