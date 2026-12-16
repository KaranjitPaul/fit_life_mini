class ReminderModel {
  final int? id;
  final String ownerId;
  final String title;
  final int hour; // 0-23
  final int minute; // 0-59
  final List<int> days; // 1 = Monday ... 7 = Sunday
  final bool isEnabled;

  const ReminderModel({
    this.id,
    required this.ownerId,
    required this.title,
    required this.hour,
    required this.minute,
    required this.days,
    this.isEnabled = true,
  });

  factory ReminderModel.fromMap(Map<String, dynamic> map) {
    final rawDays = (map['days'] as String?) ?? '';

    return ReminderModel(
      id: map['id'],
      ownerId: map['owner_id'],
      title: map['title'],
      hour: map['hour'],
      minute: map['minute'],
      days: rawDays.isEmpty
          ? []
          : rawDays.split(',').map(int.parse).toList(),
      isEnabled: map['is_enabled'] == 1,
    );
  }

  // 'id' is left out so SQLite assigns it on insert.
  Map<String, dynamic> toMap() {
    return {
      'owner_id': ownerId,
      'title': title,
      'hour': hour,
      'minute': minute,
      'days': days.join(','),
      'is_enabled': isEnabled ? 1 : 0,
    };
  }

  ReminderModel copyWith({
    String? title,
    int? hour,
    int? minute,
    List<int>? days,
    bool? isEnabled,
  }) {
    return ReminderModel(
      id: id,
      ownerId: ownerId,
      title: title ?? this.title,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      days: days ?? this.days,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}