import 'package:fit_life_mini/controllers/workout_controller.dart';
import 'package:fit_life_mini/models/workout.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final workoutController = Get.put(WorkoutController());

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good morning 👋', style: textTheme.bodyLarge),
                      const SizedBox(height: 4),
                      Text(
                        'Let’s stay active!',
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  CircleAvatar(
                    radius: 26,
                    backgroundColor: colors.primaryContainer,
                    child: Icon(Icons.person, color: colors.onPrimaryContainer),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Activity Summary
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today’s Activity',
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.onPrimary,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Obx(() {
                      final totalCalories = workoutController.workouts.fold(
                        0,
                        (sum, workout) => sum + workout.calories,
                      );

                      final totalDuration = workoutController.workouts.fold(
                        0,
                        (sum, workout) => sum + workout.duration,
                      );

                      return Row(
                        children: [
                          Expanded(
                            child: _activityItem(
                              context,
                              Icons.local_fire_department,
                              '$totalCalories',
                              'Calories',
                            ),
                          ),
                          Expanded(
                            child: _activityItem(
                              context,
                              Icons.timer_outlined,
                              '$totalDuration',
                              'Minutes',
                            ),
                          ),
                          Expanded(
                            child: _activityItem(
                              context,
                              Icons.directions_walk,
                              '5,240',
                              'Steps',
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Quick Actions
              Text(
                'Quick Actions',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _quickAction(
                      context,
                      Icons.add,
                      'Add Workout',
                      () => _showAddWorkoutSheet(context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _quickAction(
                      context,
                      Icons.notifications_active_outlined,
                      'Reminder',
                      () {
                        Get.snackbar(
                          'Coming Soon',
                          'Reminder feature will be available soon.',
                        );
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Workout Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Workouts',
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextButton(onPressed: () {}, child: const Text('See all')),
                ],
              ),

              const SizedBox(height: 16),

              Obx(() {
                final workouts = workoutController.workouts;

                if (workouts.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Icon(
                            Icons.fitness_center,
                            size: 48,
                            color: colors.outline,
                          ),
                          const SizedBox(height: 12),
                          const Text('No workouts added yet'),
                          const SizedBox(height: 4),
                          Text(
                            'Start by adding your first workout.',
                            style: textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Column(
                  children: List.generate(workouts.length, (index) {
                    final workout = workouts[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _workoutCard(
                        context,
                        Icons.fitness_center,
                        workout.name,
                        '${workout.duration} min • ${workout.calories} kcal',
                        index,
                      ),
                    );
                  }),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _activityItem(
    BuildContext context,
    IconData icon,
    String value,
    String label,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        Icon(icon, color: colors.onPrimary, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(color: colors.onPrimary, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: colors.onPrimary.withValues(alpha: 0.8)),
        ),
      ],
    );
  }

  Widget _quickAction(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            children: [
              Icon(icon, size: 30, color: colors.primary),
              const SizedBox(height: 10),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }

  Widget _workoutCard(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    int index,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),

        leading: CircleAvatar(
          backgroundColor: colors.secondaryContainer,
          child: Icon(icon, color: colors.onSecondaryContainer),
        ),

        title: Text(title),
        subtitle: Text(subtitle),

        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              _showAddWorkoutSheet(context, index: index);
            } else if (value == 'delete') {
              _confirmDelete(context, index);
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit_outlined),
                  SizedBox(width: 8),
                  Text('Edit'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete_outline),
                  SizedBox(width: 8),
                  Text('Delete'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, int index) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Workout?'),
        content: const Text('Are you sure you want to delete this workout?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              workoutController.removeWorkout(index);
              Get.back();

              Get.snackbar('Deleted', 'Workout removed successfully.');
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showAddWorkoutSheet(BuildContext context, {int? index}) {
    final colors = Theme.of(context).colorScheme;

    final isEditing = index != null;

    final workout = isEditing ? workoutController.workouts[index] : null;

    final nameController = TextEditingController(text: workout?.name ?? '');

    final durationController = TextEditingController(
      text: workout?.duration.toString() ?? '',
    );

    final caloriesController = TextEditingController(
      text: workout?.calories.toString() ?? '',
    );

    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isEditing ? 'Edit Workout' : 'Add Workout',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                const SizedBox(height: 8),

                Text(
                  isEditing
                      ? 'Update your workout details.'
                      : 'Record your activity for today.',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),

                const SizedBox(height: 24),

                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Workout Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter workout name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: durationController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Duration (minutes)',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter duration';
                    }

                    final duration = int.tryParse(value);

                    if (duration == null || duration <= 0) {
                      return 'Enter a valid duration';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: caloriesController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Calories Burned',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter calories';
                    }

                    final calories = int.tryParse(value);

                    if (calories == null || calories < 0) {
                      return 'Enter valid calories';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        final updatedWorkout = Workout(
                          name: nameController.text.trim(),
                          duration: int.parse(durationController.text),
                          calories: int.parse(caloriesController.text),
                        );

                        if (isEditing) {
                          workoutController.updateWorkout(
                            index,
                            updatedWorkout,
                          );
                        } else {
                          workoutController.addWorkout(updatedWorkout);
                        }

                        Get.back();

                        Get.snackbar(
                          'Success',
                          isEditing ? 'Workout updated!' : 'Workout added!',
                        );
                      }
                    },
                    child: Text(isEditing ? 'Update Workout' : 'Save Workout'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
