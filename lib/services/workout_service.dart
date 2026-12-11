import 'package:fit_life_mini/models/workout_model.dart';
import 'package:fit_life_mini/services/database_service.dart';

class WorkoutService {
  final DatabaseService _databaseService = DatabaseService.instance;

  // Retrieve workouts belonging to a specific user or guest.
  Future<List<WorkoutModel>> getWorkouts(String ownerId) async {
    final db = await _databaseService.database;

    final result = await db.query(
      'workouts',
      where: 'owner_id = ?',
      whereArgs: [ownerId],
      orderBy: 'date DESC, id DESC',
    );

    return result.map(WorkoutModel.fromMap).toList();
  }

  Future<int> addWorkout(WorkoutModel workout) {
    return _databaseService.insertWorkout(workout.toMap());
  }

  Future<int> deleteWorkout(int id, String ownerId) {
    return _databaseService.deleteWorkout(id, ownerId);
  }

  Future<int> updateWorkout(WorkoutModel workout) {
    final values = workout.toMap();

    // The owner never changes on edit.
    values.remove('owner_id');

    return _databaseService.updateWorkout(workout.id!, workout.ownerId, values);
  }
}
