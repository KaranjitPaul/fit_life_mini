import 'package:get/get.dart';

import 'package:fit_life_mini/models/workout_model.dart';
import 'package:fit_life_mini/services/workout_service.dart';
import 'package:fit_life_mini/controllers/auth_controller.dart';

class WorkoutController extends GetxController {
  final WorkoutService _workoutService = WorkoutService();
  final AuthController _authController = Get.find<AuthController>();

  final RxList<WorkoutModel> workouts = <WorkoutModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadWorkouts();
  }

  Future<void> loadWorkouts() async {
    final ownerId = _authController.currentOwnerId;

    if (ownerId == null) {
      workouts.clear();
      return;
    }

    isLoading.value = true;

    try {
      final result = await _workoutService.getWorkouts(ownerId);
      workouts.assignAll(result);
    } catch (e) {
      Get.snackbar('Error', 'Unable to load workouts.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addWorkout({
    required String title,
    required String type,
    required int duration,
    required int calories,
    DateTime? date,
  }) async {
    final ownerId = _authController.currentOwnerId;
    if (ownerId == null) return;

    await _workoutService.addWorkout(
      WorkoutModel(
        ownerId: ownerId,
        title: title,
        type: type,
        duration: duration,
        calories: calories,
        date: date ?? DateTime.now(),
      ),
    );

    await loadWorkouts();
  }

  Future<void> deleteWorkout(int id) async {
    final ownerId = _authController.currentOwnerId;
    if (ownerId == null) return;

    try {
      await _workoutService.deleteWorkout(id, ownerId);
      await loadWorkouts();
    } catch (e) {
      Get.snackbar('Error', 'Could not delete workout.');
    }
  }

  List<WorkoutModel> get todayWorkouts {
    final today = DateTime.now();
    return workouts.where((w) {
      return w.date.year == today.year &&
          w.date.month == today.month &&
          w.date.day == today.day;
    }).toList();
  }

  int get todayCalories =>
      todayWorkouts.fold(0, (total, w) => total + w.calories);

  int get todayWorkoutCount => todayWorkouts.length;

  List<WorkoutModel> get recentWorkouts => workouts.take(3).toList();

  // Calories for Monday..Sunday of the current week.
  List<int> get weeklyCalories {
    final now = DateTime.now();
    final monday = DateTime.utc(
      now.year,
      now.month,
      now.day - (now.weekday - 1),
    );
    final totals = List<int>.filled(7, 0);

    for (final w in workouts) {
      final d = DateTime.utc(w.date.year, w.date.month, w.date.day);
      final diff = d.difference(monday).inDays;
      if (diff >= 0 && diff < 7) totals[diff] += w.calories;
    }
    return totals;
  }

  Future<void> updateWorkout({
    required int id,
    required String title,
    required String type,
    required int duration,
    required int calories,
    required DateTime date,
  }) async {
    final ownerId = _authController.currentOwnerId;
    if (ownerId == null) return;

    await _workoutService.updateWorkout(
      WorkoutModel(
        id: id,
        ownerId: ownerId,
        title: title,
        type: type,
        duration: duration,
        calories: calories,
        date: date,
      ),
    );

    await loadWorkouts();
  }
}
