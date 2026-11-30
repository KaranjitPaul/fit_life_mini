import 'package:get/get.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;

  Future<void> login(String email, String password) async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      await Future.delayed(const Duration(seconds: 2));

      Get.snackbar('Success', 'Welcome $email');
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }
  void guestLogin() {
  Get.snackbar(
    'Guest Mode',
    'You are browsing as a guest.',
  );
}
}
