import 'package:fit_life_mini/controllers/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [colors.primary, colors.primaryContainer],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Icon(
                Icons.fitness_center,
                size: 52,
                color: colors.primary,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'FitLife Mini',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: colors.onPrimary,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Your fitness journey starts here.',
              style: TextStyle(
                fontSize: 16,
                color: colors.onPrimary.withValues(alpha: 0.9),
              ),
            ),

            const SizedBox(height: 48),

            SizedBox(
              width: 32,
              height: 32,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: colors.onPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
