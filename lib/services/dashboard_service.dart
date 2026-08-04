class DashboardService {
  int _points = 0;
  int _tasksCompleted = 0;
  int _rewardsRedeemed = 0;

  int get points => _points;
  int get tasksCompleted => _tasksCompleted;
  int get rewardsRedeemed => _rewardsRedeemed;

  void addPoints(int value) {
    _points += value;
  }

  void completeTask(int points) {
    _tasksCompleted++;
    _points += points;
  }

  bool redeemReward(int cost) {
    if (_points >= cost) {
      _points -= cost;
      _rewardsRedeemed++;
      return true;
    }
    return false;
  }

  void reset() {
    _points = 0;
    _tasksCompleted = 0;
    _rewardsRedeemed = 0;
  }
}