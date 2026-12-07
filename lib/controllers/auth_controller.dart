import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  //Form Key
  final loginFormKey = GlobalKey<FormState>();
  final signupFormKey = GlobalKey<FormState>();

  //Text Controller
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final nameController = TextEditingController();

  //Reactive State
  final isPasswordVisible = true.obs;
  final isConfirmPasswordVisible = true.obs;
  final isLoading = false.obs;

  //Functions
  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.toggle();
  }

  void login() {
    if (isLoading.value || !loginFormKey.currentState!.validate()) return;

    //DB code implementation

    Get.offAllNamed(AppRoutes.home);
    Get.snackbar("Logged In Successfully!", "Welcome back username");
  }

  void signup() {
    if (isLoading.value || !signupFormKey.currentState!.validate()) return;

    //DB code implementation

    Get.offAllNamed(AppRoutes.home);
    Get.snackbar("Logged In Successfully!", "");
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
