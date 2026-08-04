import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/achievement_model.dart';
import '../services/achievement_service.dart';
import '../widgets/achievement_card.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Center(
        child: Text("Please login first"),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Achievements"),
      ),
      body: StreamBuilder<List<AchievementModel>>(
        stream: AchievementService.streamAchievements(
          user.uid,
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );
          }

          final achievements = snapshot.data ?? [];

          if (achievements.isEmpty) {
            return const Center(
              child: Text(
                "No achievements yet",
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: achievements.length,
            separatorBuilder: (_, __) =>
                const SizedBox(height: 16),
            itemBuilder: (_, index) {
              return AchievementCard(
                achievement: achievements[index],
              );
            },
          );
        },
      ),
    );
  }
}