class AchievementModel {
  final String id;
  final String title;
  final String description;
  final int target;
  final int progress;
  final bool unlocked;
  final String icon;

  const AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.target,
    required this.progress,
    required this.unlocked,
    required this.icon,
  });

  AchievementModel copyWith({
    int? progress,
    bool? unlocked,
  }) {
    return AchievementModel(
      id: id,
      title: title,
      description: description,
      target: target,
      progress: progress ?? this.progress,
      unlocked: unlocked ?? this.unlocked,
      icon: icon,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "target": target,
      "progress": progress,
      "unlocked": unlocked,
      "icon": icon,
    };
  }

  factory AchievementModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return AchievementModel(
      id: map["id"] ?? "",
      title: map["title"] ?? "",
      description: map["description"] ?? "",
      target: map["target"] ?? 0,
      progress: map["progress"] ?? 0,
      unlocked: map["unlocked"] ?? false,
      icon: map["icon"] ?? "🏆",
    );
  }
}