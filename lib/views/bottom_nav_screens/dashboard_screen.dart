import 'package:fit_life_mini/controllers/navigation_controller.dart';
import 'package:fit_life_mini/controllers/workout_controller.dart';
import 'package:fit_life_mini/models/workout_model.dart';
import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final WorkoutController workoutController = Get.find<WorkoutController>();

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Good morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good afternoon';
    } else if (hour >= 17 && hour < 21) {
      return 'Good evening';
    } else {
      return 'Good night';
    }
  }

  String getCurrentDate() {
    final now = DateTime.now();

    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${weekdays[now.weekday - 1]}, '
        '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Obx(
          () => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                '${getGreeting()}!',
                style: textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                getCurrentDate(),
                style: textTheme.bodyMedium!.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  buildSummaryCard(
                    context: context,
                    title: 'Calories Burned',
                    value: '${workoutController.todayCalories}',
                    subtitle: 'kcal today',
                    icon: Icons.local_fire_department_rounded,
                    color: Colors.deepOrange,
                  ),

                  const SizedBox(width: 14),

                  buildSummaryCard(
                    context: context,
                    title: 'Workouts',
                    value: workoutController.todayWorkoutCount
                        .toString()
                        .padLeft(2, '0'),
                    subtitle: 'completed today',
                    icon: Icons.fitness_center_rounded,
                    color: Colors.blue,
                  ),
                ],
              ),

              const SizedBox(height: 28),

              const Text(
                'Quick Actions',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  buildQuickAction(
                    title: 'Add Workout',
                    icon: Icons.add_circle_outline_rounded,
                    color: Colors.blue,
                    onTap: () => Get.toNamed(AppRoutes.addWorkout),
                  ),

                  const SizedBox(width: 14),

                  buildQuickAction(
                    title: 'Set Reminder',
                    icon: Icons.notifications_active_outlined,
                    color: Colors.deepPurple,
                    onTap: () => Get.toNamed(AppRoutes.addReminder),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              buildWeeklyActivity(context, workoutController.weeklyCalories),

              const SizedBox(height: 28),

              buildRecentWorkouts(context, workoutController.recentWorkouts),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildSummaryCard({
  required BuildContext context,
  required String title,
  required String value,
  required String subtitle,
  required IconData icon,
  required Color color,
}) {
  final textTheme = Theme.of(context).textTheme;
  final colors = Theme.of(context).colorScheme;
  return Expanded(
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),

          const SizedBox(height: 12),

          Text(
            value,
            style: textTheme.headlineMedium!.copyWith(fontWeight: .bold),
          ),

          const SizedBox(height: 4),

          Text(title, style: textTheme.labelLarge!.copyWith(fontWeight: .w600)),

          const SizedBox(height: 4),

          Text(
            subtitle,
            style: textTheme.bodyMedium!.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget buildQuickAction({
  required String title,
  required IconData icon,
  required Color color,
  required VoidCallback onTap,
}) {
  return Expanded(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, size: 28, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget buildWeeklyActivity(BuildContext context, List<int> calories) {
  final today = DateTime.now().weekday;

  final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  final maxCalories = calories.reduce((a, b) => a > b ? a : b);

  return Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.grey.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Weekly Activity',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 24),

        SizedBox(
          height: 150,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(7, (index) {
              final isToday = today == index + 1;

              // Avoid dividing by zero when there is no data yet.
              final barHeight = maxCalories == 0
                  ? 4.0
                  : (calories[index] / maxCalories) * 100;

              return Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '${calories[index]}',
                      style: const TextStyle(fontSize: 10),
                    ),

                    const SizedBox(height: 8),

                    Container(
                      height: barHeight < 4 ? 4 : barHeight,
                      width: 16,
                      decoration: BoxDecoration(
                        color: isToday
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.primary
                                  .withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      days[index],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isToday
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    ),
  );
}

Widget buildRecentWorkouts(
  BuildContext context,
  List<WorkoutModel> recentWorkouts,
) {
  final colors = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Recent Workouts',
            style: textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
          ),
          TextButton(
            // Switch the bottom nav to the Workouts tab (index 1).
            onPressed: () => Get.find<NavigationController>().changeTab(1),
            child: const Text('See All'),
          ),
        ],
      ),

      const SizedBox(height: 8),

      if (recentWorkouts.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Center(
            child: Text(
              'No workouts yet. Add your first one!',
              style: textTheme.bodyMedium!.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
        )
      else
        ...recentWorkouts.map((workout) {
          return Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: colors.primary.withValues(alpha: 0.10),
                child: Icon(Icons.fitness_center, color: colors.primary),
              ),
              title: Text(workout.title, style: textTheme.titleMedium),
              subtitle: Text('${workout.type} • ${workout.duration} min'),
              trailing: Text(
                '${workout.calories} kcal',
                style: textTheme.labelLarge,
              ),
            ),
          );
        }),
    ],
  );
}
