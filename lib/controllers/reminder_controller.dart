import 'package:get/get.dart';

import 'package:fit_life_mini/controllers/auth_controller.dart';
import 'package:fit_life_mini/models/reminder_model.dart';
import 'package:fit_life_mini/services/reminder_service.dart';

class ReminderController extends GetxController {
  final ReminderService _reminderService = ReminderService();
  final AuthController _authController = Get.find<AuthController>();

  final RxList<ReminderModel> reminders = <ReminderModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadReminders();
  }

  Future<void> loadReminders() async {
    final ownerId = _authController.currentOwnerId;

    if (ownerId == null) {
      reminders.clear();
      return;
    }

    isLoading.value = true;

    try {
      final result = await _reminderService.getReminders(ownerId);
      reminders.assignAll(result);
    } catch (e) {
      Get.snackbar('Error', 'Unable to load reminders.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addReminder({
    required String title,
    required int hour,
    required int minute,
    required List<int> days,
  }) async {
    final ownerId = _authController.currentOwnerId;
    if (ownerId == null) return;

    await _reminderService.addReminder(
      ReminderModel(
        ownerId: ownerId,
        title: title,
        hour: hour,
        minute: minute,
        days: days,
      ),
    );

    await loadReminders();
  }

  Future<void> updateReminder(ReminderModel reminder) async {
    await _reminderService.updateReminder(reminder);
    await loadReminders();
  }

  Future<void> toggleReminder(ReminderModel reminder, bool enabled) async {
    await updateReminder(reminder.copyWith(isEnabled: enabled));
  }

  Future<void> deleteReminder(int id) async {
    final ownerId = _authController.currentOwnerId;
    if (ownerId == null) return;

    try {
      await _reminderService.deleteReminder(id, ownerId);
      await loadReminders();
    } catch (e) {
      Get.snackbar('Error', 'Could not delete reminder.');
    }
  }
}