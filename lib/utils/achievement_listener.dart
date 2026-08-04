import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/achievement_model.dart';
import '../services/achievement_service.dart';
import '../services/achievement_popup_service.dart';

class AchievementListener extends StatefulWidget {
  final Widget child;

  const AchievementListener({
    super.key,
    required this.child,
  });

  @override
  State<AchievementListener> createState() =>
      _AchievementListenerState();
}

class _AchievementListenerState
    extends State<AchievementListener> {
  final Set<String> _shownAchievements = {};

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return widget.child;
    }

    return StreamBuilder<List<AchievementModel>>(
      stream: AchievementService.streamAchievements(user.uid),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          for (final achievement in snapshot.data!) {
            if (achievement.unlocked &&
                !_shownAchievements.contains(achievement.id)) {
              _shownAchievements.add(achievement.id);

              WidgetsBinding.instance.addPostFrameCallback((_) {
                AchievementPopupService.show(
                  context,
                  achievement,
                );
              });
            }
          }
        }

        return widget.child;
      },
    );
  }
}