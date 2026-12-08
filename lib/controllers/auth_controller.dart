import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:fit_life_mini/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  // SERVICES
  final AuthService _authService = AuthService();
  final box = GetStorage();

  // FORM KEYS
  final loginFormKey = GlobalKey<FormState>();
  final signupFormKey = GlobalKey<FormState>();

  // TEXT CONTROLLERS
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final nameController = TextEditingController();

  // REACTIVE STATE
  final isPasswordVisible = true.obs;
  final isConfirmPasswordVisible = true.obs;
  final isLoading = false.obs;
  final currentUser = Rxn<Map<String, dynamic>>();

  // CLEAR LOGIN FIELDS
  void clearLoginFields() {
    emailController.clear();
    passwordController.clear();

    loginFormKey.currentState?.reset();

    isPasswordVisible.value = true;
  }

  // CLEAR SIGNUP FIELDS
  void clearSignupFields() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();

    signupFormKey.currentState?.reset();

    isPasswordVisible.value = true;
    isConfirmPasswordVisible.value = true;
  }

  // CLEAR ALL AUTH FIELDS
  void clearAllFields() {
    clearLoginFields();
    clearSignupFields();
  }

  // TOGGLE PASSWORD
  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.toggle();
  }

  // LOGIN
  Future<void> login() async {
    if (isLoading.value ||
        loginFormKey.currentState?.validate() != true) {
      return;
    }

    isLoading.value = true;

    try {
      final user = await _authService.loginUser(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      if (user == null) {
        Get.snackbar('Login Failed', 'Invalid email or password');
        return;
      }

      await box.write('user_id', user['id']);

      currentUser.value = user;

      // Clear credentials after successful login
      clearAllFields();

      Get.offAllNamed(AppRoutes.home);

      Get.snackbar(
        'Logged In Successfully!',
        'Welcome back ${user['name']}',
      );
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  // SIGNUP
  Future<void> signup() async {
    if (isLoading.value ||
        signupFormKey.currentState?.validate() != true) {
      return;
    }

    isLoading.value = true;

    try {
      final registeredName = nameController.text.trim();

      final userId = await _authService.registerUser(
        name: registeredName,
        email: emailController.text,
        password: passwordController.text,
      );

      final user = await _authService.getUserById(userId);

      await box.write('user_id', userId);

      currentUser.value = user;

      // Clear credentials after successful registration
      clearAllFields();

      Get.offAllNamed(AppRoutes.home);

      Get.snackbar(
        'Registration Successful!',
        'Welcome to FitLife Mini $registeredName',
      );
    } catch (e) {
      Get.snackbar(
        'Registration Failed',
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // CHECK SESSION
  Future<bool> checkSession() async {
    final userId = box.read('user_id');

    if (userId == null) {
      return false;
    }

    final user = await _authService.getUserById(userId);

    if (user == null) {
      await box.remove('user_id');
      return false;
    }

    currentUser.value = user;

    return true;
  }

  // LOGOUT
  Future<void> logout() async {
    await box.remove('user_id');

    currentUser.value = null;

    // Clear previous user's credentials
    clearAllFields();

    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();

    super.onClose();
  }
}