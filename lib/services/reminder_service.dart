import 'package:fit_life_mini/models/reminder_model.dart';
import 'package:fit_life_mini/services/database_service.dart';

class ReminderService {
  final DatabaseService _databaseService = DatabaseService.instance;

  Future<List<ReminderModel>> getReminders(String ownerId) async {
    final result = await _databaseService.getReminders(ownerId);

    return result.map(ReminderModel.fromMap).toList();
  }

  // Returns the new row id.
  Future<int> addReminder(ReminderModel reminder) {
    return _databaseService.insertReminder(reminder.toMap());
  }

  Future<int> updateReminder(ReminderModel reminder) {
    final values = reminder.toMap();

    // The owner never changes on edit.
    values.remove('owner_id');

    return _databaseService.updateReminder(
      reminder.id!,
      reminder.ownerId,
      values,
    );
  }

  Future<int> deleteReminder(int id, String ownerId) {
    return _databaseService.deleteReminder(id, ownerId);
  }
}