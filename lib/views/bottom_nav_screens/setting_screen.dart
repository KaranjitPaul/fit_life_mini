import 'package:fit_life_mini/controllers/auth_controller.dart';
import 'package:fit_life_mini/controllers/workout_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({super.key});

  final AuthController authController = Get.find<AuthController>();
  final WorkoutController workoutController = Get.find<WorkoutController>();

  Future<void> _confirmLogout(BuildContext context) async {
    final isGuest = authController.isGuest.value;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log out?'),
        content: Text(
          isGuest
              ? 'You are using a guest account. If you log out, you will '
                  'lose access to the workouts saved as this guest.'
              : 'You will need to log in again to see your workouts.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Log out'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await authController.logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Obx(() {
          final isGuest = authController.isGuest.value;
          final user = authController.currentUser.value;

          final name = isGuest ? 'Guest' : (user?['name'] ?? 'User') as String;
          final email = isGuest
              ? 'Your data is stored on this device only'
              : (user?['email'] ?? '') as String;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Settings',
                style: textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              // PROFILE CARD
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: colors.primary.withValues(alpha: 0.15),
                      child: Icon(
                        isGuest
                            ? Icons.person_outline_rounded
                            : Icons.person_rounded,
                        color: colors.primary,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: textTheme.titleLarge!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            email,
                            style: textTheme.bodyMedium!.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // STATS
              Row(
                children: [
                  _statTile(
                    context,
                    label: 'Total workouts',
                    value: '${workoutController.workouts.length}',
                    icon: Icons.fitness_center_rounded,
                  ),
                  const SizedBox(width: 14),
                  _statTile(
                    context,
                    label: 'Total calories',
                    value: '${workoutController.workouts.fold<int>(0, (t, w) => t + w.calories)}',
                    icon: Icons.local_fire_department_rounded,
                  ),
                ],
              ),

              const Spacer(),

              SizedBox(
                height: 56,
                child: FilledButton(
                  onPressed: () => _confirmLogout(context),
                  child: const Text('Log out'),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _statTile(
    BuildContext context, {
    required String label,
    required String value,
    required IconData icon,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: colors.primary),
            const SizedBox(height: 10),
            Text(
              value,
              style: textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: textTheme.bodySmall!.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}