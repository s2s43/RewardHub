import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/reward_model.dart';

class RewardCatalogService {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  //==============================
  // جلب جميع المكافآت
  //==============================

  static Future<List<RewardModel>> getRewards() async {
    final snapshot = await _firestore
        .collection("rewards")
        .where("status", isEqualTo: "Active")
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();

      return RewardModel.fromJson({
        "id": doc.id,
        ...data,
      });
    }).toList();
  }
}