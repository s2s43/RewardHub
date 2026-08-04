import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

class QuickActions extends StatelessWidget {
  final VoidCallback? onTasks;
  final VoidCallback? onRewards;
  final VoidCallback? onHistory;

  const QuickActions({
    super.key,
    this.onTasks,
    this.onRewards,
    this.onHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _actionButton(
            icon: Icons.task_alt_rounded,
            label: "Tasks",
            color: Colors.green,
            onTap: onTasks,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _actionButton(
            icon: Icons.card_giftcard_rounded,
            label: "Rewards",
            color: Colors.orange,
            onTap: onRewards,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _actionButton(
            icon: Icons.history_rounded,
            label: "History",
            color: Colors.blue,
            onTap: onHistory,
          ),
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    VoidCallback? onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColors.border,
          ),
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 18,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 30,
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}