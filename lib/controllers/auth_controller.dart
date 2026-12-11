import 'dart:math';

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
  final isGuest = false.obs;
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

  // TOGGLE PASSWORD VISIBILITY
  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.toggle();
  }

  // LOGIN
  Future<void> login() async {
    if (isLoading.value || loginFormKey.currentState?.validate() != true) {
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

      await box.write('is_guest', false);
      isGuest.value = false;

      // Clear credentials after successful login
      clearAllFields();

      Get.offAllNamed(AppRoutes.home);

      Get.snackbar('Logged In Successfully!', 'Welcome back ${user['name']}');
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  // SIGNUP
  Future<void> signup() async {
    if (isLoading.value || signupFormKey.currentState?.validate() != true) {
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

      await box.write('is_guest', false);
      isGuest.value = false;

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

  // GUEST LOGIN
  Future<void> guestLogin() async {
    final guestId = 'guest_${Random.secure().nextInt(999999999)}';

    await box.remove('user_id');
    await box.write('guest_id', guestId);
    await box.write('is_guest', true);

    isGuest.value = true;
    currentUser.value = null;

    clearAllFields();

    Get.offAllNamed(AppRoutes.home);

    Get.snackbar('Guest Mode', 'You are now using FitLife Mini as a guest.');
  }

  // CHECK SESSION
  Future<bool> checkSession() async {
    final guestSession = box.read('is_guest') ?? false;

    if (guestSession) {
      var guestId = box.read('guest_id');

      if (guestId == null) {
        guestId = 'guest_${Random.secure().nextInt(999999999)}';
        await box.write('guest_id', guestId);
      }

      isGuest.value = true;
      currentUser.value = null;

      return true;
    }

    final userId = box.read('user_id');

    if (userId == null) {
      return false;
    }

    final user = await _authService.getUserById(userId);

    if (user == null) {
      await box.remove('user_id');
      return false;
    }

    isGuest.value = false;
    currentUser.value = user;

    return true;
  }

  // LOGOUT
  Future<void> logout() async {
    await box.remove('user_id');
    await box.remove('is_guest');
    await box.remove('guest_id');

    isGuest.value = false;
    currentUser.value = null;

    clearAllFields();

    Get.offAllNamed(AppRoutes.login);
  }

  String generateGuestId() {
    final random = Random.secure();

    final id = List.generate(
      16,
      (_) => random.nextInt(16).toRadixString(16),
    ).join();

    return 'guest_$id';
  }

  String? get currentOwnerId {
    if (isGuest.value) {
      return box.read('guest_id');
    }

    final userId = box.read('user_id');

    if (userId != null) {
      return 'user_$userId';
    }

    return null;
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
