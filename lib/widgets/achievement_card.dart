import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../models/achievement_model.dart';

class AchievementCard extends StatelessWidget {
  final AchievementModel achievement;

  const AchievementCard({
    super.key,
    required this.achievement,
  });

  @override
  Widget build(BuildContext context) {
    final progress =
        achievement.target == 0
            ? 0.0
            : (achievement.progress /
                    achievement.target)
                .clamp(0.0, 1.0);

    return Card(
      elevation: 3,
      shadowColor: AppColors.shadow,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  achievement.icon,
                  style:
                      const TextStyle(fontSize: 34),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        achievement.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        achievement.description,
                        style: const TextStyle(
                          color: AppColors
                              .textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                Icon(
                  achievement.unlocked
                      ? Icons.verified
                      : Icons.lock_outline,
                  color: achievement.unlocked
                      ? Colors.green
                      : Colors.grey,
                ),
              ],
            ),

            const SizedBox(height: 20),

            LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              borderRadius:
                  BorderRadius.circular(10),
            ),

            const SizedBox(height: 10),

            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "${achievement.progress}/${achievement.target}",
                style: const TextStyle(
                  color:
                      AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}