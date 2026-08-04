class LevelService {
  String getLevel(int points) {
    if (points >= 1000) {
      return 'Platinum';
    } else if (points >= 500) {
      return 'Gold';
    } else if (points >= 250) {
      return 'Silver';
    } else {
      return 'Bronze';
    }
  }

  double getProgress(int points) {
    if (points >= 1000) return 1.0;
    if (points >= 500) return (points - 500) / 500;
    if (points >= 250) return (points - 250) / 250;
    return points / 250;
  }

  int getNextLevelPoints(int points) {
    if (points < 250) return 250;
    if (points < 500) return 500;
    if (points < 1000) return 1000;
    return 1000;
  }
}