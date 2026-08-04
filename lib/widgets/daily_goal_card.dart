import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

class DailyGoalCard extends StatelessWidget {
  final int currentPoints;
  final int goalPoints;

  const DailyGoalCard({
    super.key,
    required this.currentPoints,
    this.goalPoints = 100,
  });

  @override
  Widget build(BuildContext context) {
    final progress =
        (currentPoints / goalPoints).clamp(0.0, 1.0);

    String message;

    if (progress >= 1) {
      message = "Amazing! Daily goal completed 🎉";
    } else if (progress >= 0.75) {
      message = "Almost there! Keep going 💪";
    } else if (progress >= 0.5) {
      message = "Great progress 🚀";
    } else {
      message = "Start earning more points ⭐";
    }

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      tween: Tween(begin: 0, end: progress),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: const LinearGradient(
              colors: [
                Color(0xff2563EB),
                Color(0xff4F46E5),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.blue.withValues(alpha: 0.20),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                SizedBox(
                  width: 76,
                  height: 76,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 76,
                        height: 76,
                        child: CircularProgressIndicator(
                          value: value,
                          strokeWidth: 6,
                          backgroundColor: Colors.white24,
                          valueColor:
                              const AlwaysStoppedAnimation(
                            Colors.amber,
                          ),
                        ),
                      ),
                      Text(
                        "${(value * 100).toInt()}%",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.flag_rounded,
                            color: Colors.amber,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Daily Goal",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      Text(
                        "$currentPoints / $goalPoints Points",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 8),

                      ClipRRect(
                        borderRadius:
                            BorderRadius.circular(20),
                        child: LinearProgressIndicator(
                          value: value,
                          minHeight: 6,
                          backgroundColor: Colors.white24,
                          valueColor:
                              const AlwaysStoppedAnimation(
                            Colors.amber,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        message,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}