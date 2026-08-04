class ActivityModel {
  final String title;
  final String description;
  final int points;
  final DateTime date;

  const ActivityModel({
    required this.title,
    required this.description,
    required this.points,
    required this.date,
  });

  factory ActivityModel.fromMap(Map<String, dynamic> map) {
    return ActivityModel(
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      points: map['points'] ?? 0,
      date: DateTime.tryParse(map['date'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'points': points,
      'date': date.toIso8601String(),
    };
  }
}