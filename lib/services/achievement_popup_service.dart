import 'package:flutter/material.dart';

import '../models/achievement_model.dart';
import '../dialogs/achievement_dialog.dart';

class AchievementPopupService {
  static Future<void> show(
    BuildContext context,
    AchievementModel achievement,
  ) async {
    if (!achievement.unlocked) return;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AchievementDialog(
        title: achievement.title,
        description: achievement.description,
        icon: achievement.icon,
      ),
    );
  }
}