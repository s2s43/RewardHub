import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/reward_model.dart';
import '../services/points_service.dart';
import '../services/reward_history_service.dart';
import '../services/reward_catalog_service.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  String? uid;

  int points = 0;

  bool loading = true;
  bool processing = false;

  List<RewardModel> rewards = [];

  @override
  void initState() {
    super.initState();

    uid = FirebaseAuth.instance.currentUser?.uid;

    loadData();
  }

  Future<void> loadData() async {
    if (uid == null) {
      setState(() {
        loading = false;
      });
      return;
    }

    try {
      final userPoints =
          await PointsService.getPoints(uid!);

      final rewardsList =
          await RewardCatalogService.getRewards();

      if (!mounted) return;

      setState(() {
        points = userPoints;
        rewards = rewardsList;
        loading = false;
      });
    } catch (e) {
      debugPrint("Rewards Error: $e");

      if (!mounted) return;

      setState(() {
        loading = false;
      });
    }
  }

  Future<void> redeemReward(
    RewardModel reward,
  ) async {
    if (uid == null || processing) return;

    if (points < reward.points) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Not enough points"),
        ),
      );
      return;
    }

    setState(() {
      processing = true;
    });

    try {
      await PointsService.addPoints(
        uid!,
        -reward.points,
      );

      // ✅ التصحيح هنا فقط
      await RewardHistoryService.addReward(
        reward.name,
        reward.points,
      );

      await loadData();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "${reward.name} redeemed successfully",
          ),
        ),
      );
    } catch (e) {
      debugPrint("Redeem Error: $e");
    } finally {
      if (mounted) {
        setState(() {
          processing = false;
        });
      }
    }
  }

  Widget rewardCard(RewardModel reward) {
    final canRedeem = points >= reward.points;

    return Card(
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 28,
              child: Icon(
                Icons.card_giftcard,
              ),
            ),
            const SizedBox(
              width: 16,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    reward.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  Text(
                    reward.description,
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                  Text(
                    "${reward.points} Points",
                  ),
                ],
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            SizedBox(
              width: 110,
              height: 40,
              child: ElevatedButton(
                onPressed: canRedeem
                    ? () => redeemReward(reward)
                    : null,
                child: Text(
                  canRedeem
                      ? "Redeem"
                      : "Locked",
                  style: const TextStyle(
                    fontSize: 11,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return RefreshIndicator(
      onRefresh: loadData,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text(
                    "Your Points",
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    "$points ⭐",
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          if (rewards.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "No rewards found",
                ),
              ),
            ),
          ...rewards.map(
            rewardCard,
          ),
        ],
      ),
    );
  }
}