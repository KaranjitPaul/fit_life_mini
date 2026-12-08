import 'package:fit_life_mini/controllers/onboarding_controller.dart';
import 'package:fit_life_mini/widgets/onboarding_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});
  final controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                itemCount: controller.onboardingPages.length,
                onPageChanged: controller.onPageChanged,
                itemBuilder: (context, index) {
                  return OnboardingCard(
                    model: controller.onboardingPages[index],
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.fromLTRB(24, 16, 24, 24),
              child: Column(
                children: [
                  Obx(
                    () => Row(
                      mainAxisAlignment: .center,
                      children: List.generate(
                        controller.onboardingPages.length,
                        ((index) {
                          final isActive =
                              controller.currentPage.value == index;
                          return AnimatedContainer(
                            height: 8,
                            width: isActive ? 24 : 8,
                            margin: EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? colors.primary
                                  : colors.onSurfaceVariant,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            duration: const Duration(milliseconds: 300),
                          );
                        }),
                      ),
                    ),
                  ),

                  SizedBox(height: 24),

                  Obx(() {
                    final isLastPage = controller.isLastPage;

                    return Row(
                      children: [
                        if (!isLastPage)
                          TextButton(
                            onPressed: controller.skip,
                            child: Text(
                              'Skip',
                              style: TextStyle(color: colors.onSurfaceVariant),
                            ),
                          ),

                        const Spacer(),

                        FilledButton(
                          onPressed: controller.nextPage,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 16,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(isLastPage ? 'Get Started' : 'Next'),
                              const SizedBox(width: 8),
                              Icon(
                                isLastPage
                                    ? Icons.arrow_forward_rounded
                                    : Icons.chevron_right_rounded,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
