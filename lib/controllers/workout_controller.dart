import 'package:get/get.dart';

import '../models/workout.dart';

class WorkoutController extends GetxController {
  final workouts = <Workout>[].obs;

  void addWorkout(Workout workout) {
    workouts.add(workout);
  }

  void removeWorkout(int index) {
    workouts.removeAt(index);
  }

  void updateWorkout(int index, Workout workout) {
    workouts[index] = workout;
  }
}
