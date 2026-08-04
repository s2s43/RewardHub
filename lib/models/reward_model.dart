import 'package:cloud_firestore/cloud_firestore.dart';

class RewardModel {
  final String id;
  final String name;
  final String description;
  final int points;
  final String date;
  final String icon;
  final int available;
  final String category;
  final String status;
  final DateTime? createdAt;

  const RewardModel({
    required this.id,
    required this.name,
    required this.description,
    required this.points,
    required this.date,
    this.icon = "gift",
    this.available = 1,
    this.category = "general",
    this.status = "completed",
    this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "points": points,
      "date": date,
      "icon": icon,
      "available": available,
      "category": category,
      "status": status,
      "createdAt": createdAt?.toIso8601String(),
    };
  }

  factory RewardModel.fromJson(Map<String, dynamic> json) {
    return RewardModel(
      id: json["id"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "",
      description: json["description"]?.toString() ?? "",
      points: json["points"] is int
          ? json["points"]
          : int.tryParse(json["points"]?.toString() ?? "0") ?? 0,
      date: json["date"]?.toString() ?? "",
      icon: json["icon"]?.toString() ?? "gift",
      available: json["available"] is int ? json["available"] : 1,
      category: json["category"]?.toString() ?? "general",
      status: json["status"]?.toString() ?? "completed",
      createdAt: json["createdAt"] != null
          ? DateTime.tryParse(json["createdAt"].toString())
          : null,
    );
  }

  factory RewardModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};

    DateTime? created;

    final value = data["createdAt"];

    if (value is Timestamp) {
      created = value.toDate();
    } else if (value is String) {
      created = DateTime.tryParse(value);
    }

    return RewardModel(
      id: doc.id,
      name: data["name"] ?? "",
      description: data["description"] ?? "",
      points: (data["points"] ?? 0) as int,
      date: data["date"] ?? "",
      icon: data["icon"] ?? "gift",
      available: (data["available"] ?? 1) as int,
      category: data["category"] ?? "general",
      status: data["status"] ?? "completed",
      createdAt: created,
    );
  }
}