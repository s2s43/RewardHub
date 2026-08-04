import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/reward_model.dart';

class RewardService {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  // جلب جميع المكافآت
  static Future<List<RewardModel>> getRewards() async {
    final snapshot = await _firestore
        .collection('rewards')
        .get();

    return snapshot.docs
        .map((doc) => RewardModel.fromFirestore(doc))
        .toList();
  }

  // جلب مكافأة واحدة
  static Future<RewardModel?> getReward(
    String rewardId,
  ) async {
    final doc = await _firestore
        .collection('rewards')
        .doc(rewardId)
        .get();

    if (!doc.exists) {
      return null;
    }

    return RewardModel.fromFirestore(doc);
  }
}