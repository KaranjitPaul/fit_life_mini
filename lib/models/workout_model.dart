class WorkoutModel {
  final int id;
  final String title;
  final String type;
  final int duration;
  final int calories;
  final DateTime date;

  const WorkoutModel({
    required this.id,
    required this.title,
    required this.type,
    required this.duration,
    required this.calories,
    required this.date,
  });
}