import 'package:fit_life_mini/controllers/workout_controller.dart';
import 'package:fit_life_mini/models/workout_model.dart';
import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WorkoutsScreen extends StatelessWidget {
  WorkoutsScreen({super.key});

  final WorkoutController workoutController = Get.find<WorkoutController>();

  String _formatDate(DateTime d) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(d.year, d.month, d.day);
    final diff = today.difference(day).inDays;

    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  Future<bool> _confirmDelete(
    BuildContext context,
    WorkoutModel workout,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete workout?'),
        content: Text('"${workout.title}" will be permanently removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Workouts')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addWorkout),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Obx(() {
          final workouts = workoutController.workouts;

          if (workoutController.isLoading.value && workouts.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (workouts.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.fitness_center_outlined,
                    size: 56,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: 12),
                  Text('No workouts yet', style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Tap + to add your first one',
                    style: textTheme.bodyMedium!.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: workoutController.loadWorkouts,
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
              itemCount: workouts.length,
              itemBuilder: (context, index) {
                final workout = workouts[index];

                return Dismissible(
                  key: ValueKey(workout.id),
                  direction: DismissDirection.endToStart,
                  confirmDismiss: (_) => _confirmDelete(context, workout),
                  onDismissed: (_) {
                    if (workout.id != null) {
                      workoutController.deleteWorkout(workout.id!);
                    }
                  },
                  background: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.only(right: 24),
                    alignment: Alignment.centerRight,
                    decoration: BoxDecoration(
                      color: colors.errorContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.delete_outline_rounded,
                      color: colors.onErrorContainer,
                    ),
                  ),
                  child: Card(
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      onTap: () =>
                          Get.toNamed(AppRoutes.addWorkout, arguments: workout),
                      leading: CircleAvatar(
                        backgroundColor: colors.primary.withValues(alpha: 0.10),
                        child: Icon(
                          Icons.fitness_center,
                          color: colors.primary,
                        ),
                      ),
                      title: Text(workout.title, style: textTheme.titleMedium),
                      subtitle: Text(
                        '${workout.type} • ${workout.duration} min • '
                        '${_formatDate(workout.date)}',
                      ),
                      trailing: Text(
                        '${workout.calories} kcal',
                        style: textTheme.labelLarge,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
