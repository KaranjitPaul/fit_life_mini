class WorkoutModel {
  final int? id;
  final String ownerId;
  final String title;
  final String type;
  final int duration;
  final int calories;
  final DateTime date;

  const WorkoutModel({
    this.id,
    required this.ownerId,
    required this.title,
    required this.type,
    required this.duration,
    required this.calories,
    required this.date,
  });

  // Convert database Map into WorkoutModel
  factory WorkoutModel.fromMap(Map<String, dynamic> map) {
    return WorkoutModel(
      id: map['id'],
      ownerId: map['owner_id'],
      title: map['title'],
      type: map['type'],
      duration: map['duration'],
      calories: map['calories'],
      date: DateTime.parse(map['date']),
    );
  }

  // Convert WorkoutModel into database Map
  Map<String, dynamic> toMap() {
    return {
      'owner_id': ownerId,
      'title': title,
      'type': type,
      'duration': duration,
      'calories': calories,
      'date': date.toIso8601String(),
    };
  }
}