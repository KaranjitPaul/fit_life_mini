import 'package:fit_life_mini/controllers/reminder_controller.dart';
import 'package:fit_life_mini/models/reminder_model.dart';
import 'package:fit_life_mini/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RemindersScreen extends StatelessWidget {
  RemindersScreen({super.key});

  final ReminderController reminderController = Get.find<ReminderController>();

  static const List<String> _dayLabels = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
  ];

  String _formatTime(BuildContext context, ReminderModel r) {
    return TimeOfDay(hour: r.hour, minute: r.minute).format(context);
  }

  String _formatDays(List<int> days) {
    if (days.length == 7) return 'Every day';

    final sorted = [...days]..sort();

    if (sorted.join(',') == '1,2,3,4,5') return 'Weekdays';
    if (sorted.join(',') == '6,7') return 'Weekends';

    return sorted.map((d) => _dayLabels[d - 1]).join(', ');
  }

  Future<bool> _confirmDelete(BuildContext context, ReminderModel r) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete reminder?'),
        content: Text('"${r.title}" will be permanently removed.'),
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
      appBar: AppBar(title: const Text('Reminders')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addReminder),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Obx(() {
          final reminders = reminderController.reminders;

          if (reminderController.isLoading.value && reminders.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (reminders.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.notifications_none_rounded,
                    size: 56,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(height: 12),
                  Text('No reminders yet', style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Tap + to set your first one',
                    style: textTheme.bodyMedium!.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
            itemCount: reminders.length,
            itemBuilder: (context, index) {
              final reminder = reminders[index];

              return Dismissible(
                key: ValueKey(reminder.id),
                direction: DismissDirection.endToStart,
                confirmDismiss: (_) => _confirmDelete(context, reminder),
                onDismissed: (_) {
                  if (reminder.id != null) {
                    reminderController.deleteReminder(reminder.id!);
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
                    onTap: () => Get.toNamed(
                      AppRoutes.addReminder,
                      arguments: reminder,
                    ),
                    title: Text(
                      _formatTime(context, reminder),
                      style: textTheme.headlineSmall!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: reminder.isEnabled
                            ? null
                            : colors.onSurfaceVariant,
                      ),
                    ),
                    subtitle: Text(
                      '${reminder.title} • ${_formatDays(reminder.days)}',
                    ),
                    trailing: Switch(
                      value: reminder.isEnabled,
                      onChanged: (value) =>
                          reminderController.toggleReminder(reminder, value),
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}