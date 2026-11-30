import 'package:fit_life_mini/views/dashboard/dashboard_screen.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;

  Future<void> login(String email, String password) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      await Future.delayed(const Duration(seconds: 2));
      Get.snackbar('Success', 'Welcome $email');

      Get.offAll(() => const DashboardScreen());
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  void guestLogin() {
    Get.snackbar('Guest Mode', 'You are browsing as a guest.');
    Get.offAll(() => const DashboardScreen());
  }

  Future<void> register(String name, String email, String password) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      await Future.delayed(const Duration(seconds: 2));

      Get.snackbar('Account Created', 'Welcome to FitLife, $name!');

      Get.offAll(() => const DashboardScreen());
    } catch (e) {
      Get.snackbar('Error', 'Registration failed.');
    } finally {
      isLoading.value = false;
    }
  }
}
