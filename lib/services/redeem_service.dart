import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/reward_model.dart';
import 'achievement_service.dart';
import 'points_service.dart';
import 'reward_history_service.dart';

class RedeemService {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static Future<bool> redeemReward(
    String uid,
    RewardModel reward,
  ) async {
    final currentPoints =
        await PointsService.getPoints(uid);

    if (currentPoints < reward.points) {
      return false;
    }

    final userRef =
        _firestore.collection("users").doc(uid);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(userRef);

      final current =
          (snapshot.data()?["points"] ?? 0) as int;

      if (current < reward.points) {
        throw Exception("Not enough points");
      }

      final newPoints = current - reward.points;

      transaction.set(
        userRef,
        {
          "points": newPoints,
          "level": PointsService.getLevel(newPoints),
          "updatedAt":
              FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    });

    await RewardHistoryService.addReward(
      uid,
      reward,
    );

    await AchievementService.updatePointsProgress(
      uid,
      currentPoints - reward.points,
    );

    return true;
  }
}