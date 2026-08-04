import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/achievement_model.dart';

class AchievementService {
  AchievementService._();

  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static const List<AchievementModel> defaults = [
    AchievementModel(
      id: "first_task",
      title: "First Task",
      description: "Complete your first task",
      target: 1,
      progress: 0,
      unlocked: false,
      icon: "✅",
    ),
    AchievementModel(
      id: "task_master",
      title: "Task Master",
      description: "Complete 10 tasks",
      target: 10,
      progress: 0,
      unlocked: false,
      icon: "🏆",
    ),
    AchievementModel(
      id: "points_100",
      title: "100 Points",
      description: "Reach 100 points",
      target: 100,
      progress: 0,
      unlocked: false,
      icon: "⭐",
    ),
    AchievementModel(
      id: "first_reward",
      title: "First Reward",
      description: "Redeem your first reward",
      target: 1,
      progress: 0,
      unlocked: false,
      icon: "🎁",
    ),
  ];

  static CollectionReference<Map<String, dynamic>>
      _collection(String uid) {
    return _firestore
        .collection("users")
        .doc(uid)
        .collection("achievements");
  }

  static Future<void> initialize(String uid) async {
    final snapshot =
        await _collection(uid).get();

    if (snapshot.docs.isNotEmpty) {
      return;
    }

    for (final achievement in defaults) {
      await _collection(uid)
          .doc(achievement.id)
          .set(
            achievement.toMap(),
          );
    }
  }

  static Stream<List<AchievementModel>>
      streamAchievements(String uid) {
    return _collection(uid)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) =>
                    AchievementModel.fromMap(
                  doc.data(),
                ),
              )
              .toList(),
        );
  }  //========================================
  // تحديث إنجاز المهام
  //========================================

  static Future<void> updateTaskProgress(
    String uid,
    int completedTasks,
  ) async {
    await _updateAchievement(
      uid: uid,
      achievementId: "first_task",
      progress: completedTasks,
    );

    await _updateAchievement(
      uid: uid,
      achievementId: "task_master",
      progress: completedTasks,
    );
  }

  //========================================
  // تحديث إنجاز النقاط
  //========================================

  static Future<void> updatePointsProgress(
    String uid,
    int points,
  ) async {
    await _updateAchievement(
      uid: uid,
      achievementId: "points_100",
      progress: points,
    );
  }

  //========================================
  // تحديث إنجاز أول جائزة
  //========================================

  static Future<void> updateRewardProgress(
    String uid,
    int rewards,
  ) async {
    await _updateAchievement(
      uid: uid,
      achievementId: "first_reward",
      progress: rewards,
    );
  }

  //========================================
  // تحديث إنجاز واحد
  //========================================

  static Future<void> _updateAchievement({
    required String uid,
    required String achievementId,
    required int progress,
  }) async {
    final ref = _collection(uid).doc(achievementId);

    final doc = await ref.get();

    if (!doc.exists) return;

    final achievement =
        AchievementModel.fromMap(doc.data()!);

    final unlocked =
        progress >= achievement.target;

    await ref.update({
      "progress": progress,
      "unlocked": unlocked,
    });
  }  //========================================
  // جلب إنجاز واحد
  //========================================

  static Future<AchievementModel?> getAchievement(
    String uid,
    String achievementId,
  ) async {
    final doc =
        await _collection(uid).doc(achievementId).get();

    if (!doc.exists) return null;

    return AchievementModel.fromMap(doc.data()!);
  }

  //========================================
  // إعادة ضبط جميع الإنجازات
  //========================================

  static Future<void> resetAchievements(
    String uid,
  ) async {
    final snapshot = await _collection(uid).get();

    final batch = _firestore.batch();

    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();

    await initialize(uid);
  }
}