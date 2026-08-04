import 'package:cloud_firestore/cloud_firestore.dart';

import 'achievement_service.dart';

class PointsService {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  //==============================
  // مراقبة النقاط لحظياً
  //==============================

  static Stream<int> pointsStream(String uid) {
    return _firestore
        .collection("users")
        .doc(uid)
        .snapshots()
        .map((doc) {
      if (!doc.exists) return 0;

      return (doc.data()?["points"] ?? 0) as int;
    });
  }

  //==============================
  // مستويات المستخدم
  //==============================

  static String getLevel(int points) {
    if (points >= 500) {
      return "Platinum 🏆";
    }

    if (points >= 250) {
      return "Gold 🥇";
    }

    if (points >= 100) {
      return "Silver 🥈";
    }

    return "Bronze 🥉";
  }

  //==============================
  // نسبة التقدم
  //==============================

  static double getProgress(int points) {
    if (points >= 500) {
      return 1.0;
    }

    if (points >= 250) {
      return (points - 250) / 250;
    }

    if (points >= 100) {
      return (points - 100) / 150;
    }

    return points / 100;
  }

  //==============================
  // النقاط المطلوبة للمستوى القادم
  //==============================

  static int getNextLevelPoints(int points) {
    if (points >= 500) {
      return 500;
    }

    if (points >= 250) {
      return 500;
    }

    if (points >= 100) {
      return 250;
    }

    return 100;
  }

  //==============================
  // جلب النقاط
  //==============================

  static Future<int> getPoints(String uid) async {
    try {
      final doc =
          await _firestore.collection("users").doc(uid).get();

      if (doc.exists) {
        return (doc.data()?["points"] ?? 0) as int;
      }

      return 0;
    } catch (e) {
      print("GET POINTS ERROR: $e");
      return 0;
    }
  }

  //==============================
  // إضافة / خصم النقاط
  //==============================

  static Future<void> addPoints(
    String uid,
    int value,
  ) async {
    try {
      final userRef =
          _firestore.collection("users").doc(uid);

      final doc = await userRef.get();

      int currentPoints = 0;

      if (doc.exists) {
        currentPoints =
            (doc.data()?["points"] ?? 0) as int;
      }

      int newPoints = currentPoints + value;

      if (newPoints < 0) {
        newPoints = 0;
      }

      await userRef.set(
        {
          "points": newPoints,
          "level": getLevel(newPoints),
          "updatedAt": FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );

      await AchievementService.updatePointsProgress(
        uid,
        newPoints,
      );

      print(
        "SUCCESS: Points updated from $currentPoints to $newPoints",
      );
    } catch (e) {
      print("ADD POINTS ERROR:");
      print(e);
    }
  }

  //==============================
  // تصفير النقاط
  //==============================

  static Future<void> resetPoints(
    String uid,
  ) async {
    try {
      await _firestore.collection("users").doc(uid).set(
        {
          "points": 0,
          "level": "Bronze 🥉",
          "updatedAt": FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );

      await AchievementService.updatePointsProgress(
        uid,
        0,
      );

      print("POINTS RESET");
    } catch (e) {
      print("RESET POINTS ERROR:");
      print(e);
    }
  }
}