import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

class WeeklyPointsCard extends StatelessWidget {
  const WeeklyPointsCard({super.key});

  @override
  Widget build(BuildContext context) {
    // بيانات تجريبية، سنربطها بـ Firestore لاحقًا.
    final values = [35, 70, 55, 90, 60, 100, 80];

    const days = [
      "Mon",
      "Tue",
      "Wed",
      "Thu",
      "Fri",
      "Sat",
      "Sun",
    ];

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withValues(alpha: .08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.bar_chart_rounded,
                color: Colors.blue,
              ),
              SizedBox(width: 8),
              Text(
                "Weekly Points",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: 180,
            child: Row(
              crossAxisAlignment:
                  CrossAxisAlignment.end,
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: List.generate(
                values.length,
                (index) {
                  return _Bar(
                    value: values[index].toDouble(),
                    label: days[index],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final double value;
  final String label;

  const _Bar({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 900),
      tween: Tween(begin: 0, end: value),
      curve: Curves.easeOut,
      builder: (context, height, child) {
        return Column(
          mainAxisAlignment:
              MainAxisAlignment.end,
          children: [
            Text(
              value.toInt().toString(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Container(
              width: 26,
              height: height,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff2563EB),
                    Color(0xff7C3AED),
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
                borderRadius:
                    BorderRadius.circular(20),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        );
      },
    );
  }
}