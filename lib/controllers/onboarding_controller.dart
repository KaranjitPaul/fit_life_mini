import 'package:fit_life_mini/models/onboarding_model.dart';
import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class OnboardingController extends GetxController {
  //controls PageView
  final PageController pageController = PageController();

  //Track current page
  final currentPage = 0.obs;

  //onboarding done storage
  final box = GetStorage();

  //Onboarding data
  final List<OnboardingModel> onboardingPages = [
    const OnboardingModel(
      icon: Icons.directions_run,
      title: 'Track Your Workouts',
      subtitle: 'Monitor your exercise routines and progress.',
    ),
    const OnboardingModel(
      icon: Icons.flag_rounded,
      title: 'Set Fitness Goals',
      subtitle: 'Define your personal fitness targets.',
    ),
    const OnboardingModel(
      icon: Icons.bar_chart_rounded,
      title: 'View Activity Stats',
      subtitle: 'See your daily and weekly activity trends.',
    ),
  ];

  //Check if its last page
  bool get isLastPage => currentPage.value == onboardingPages.length - 1;

  //Change page index
  void onPageChanged(int index) {
    currentPage.value = index;
  }

  //Navigation to Login Screen(onTap -> skip/get started button)
  Future<void> skip() async {
    await _completeOnboarding();
  }

  Future<void> getStarted() async {
    await _completeOnboarding();
  }

  Future<void> _completeOnboarding() async {
    await box.write('onboarding_completed', true);
    Get.offAllNamed(AppRoutes.login);
  }

  //Moves to next page if available
  void nextPage() {
    if (isLastPage) {
      getStarted();
      return;
    }
    if (pageController.hasClients) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
