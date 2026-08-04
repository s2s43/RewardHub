import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/points_service.dart';
import '../services/tasks_service.dart';
import '../services/reward_history_service.dart';

import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_grid_card.dart';
import '../widgets/daily_goal_card.dart';
import '../widgets/quick_actions.dart';
import '../widgets/recent_activity_card.dart';
import '../widgets/section_title.dart';
import '../widgets/weekly_points_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with AutomaticKeepAliveClientMixin {
  int points = 0;
  int completedTasks = 0;
  int rewardsCount = 0;

  String email = "";
  String level = "Bronze 🥉";

  double progress = 0;

  bool loading = true;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
      return;
    }

    final userPoints = await PointsService.getPoints(user.uid);
    final tasks = await TasksService.getCompletedTasks(user.uid);
    final rewards =
        await RewardHistoryService.getRewardsCount(user.uid);

    if (!mounted) return;

    setState(() {
      email = user.email ?? "";
      points = userPoints;
      completedTasks = tasks.length;
      rewardsCount = rewards;
      level = PointsService.getLevel(points);
      progress = PointsService.getProgress(points);
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return RefreshIndicator(
      onRefresh: loadData,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [          SliverToBoxAdapter(
            child: DashboardHeader(
              email: email,
              points: points,
              level: level,
              progress: progress,
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 28),
          ),

          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: SectionTitle(
                title: "Overview",
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 18),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              delegate: SliverChildListDelegate([
                DashboardGridCard(
                  title: "Points",
                  value: "$points",
                  icon: Icons.stars_rounded,
                  color: Colors.blue,
                ),
                DashboardGridCard(
                  title: "Level",
                  value: level,
                  icon: Icons.workspace_premium,
                  color: Colors.orange,
                ),
                DashboardGridCard(
                  title: "Tasks",
                  value: "$completedTasks",
                  icon: Icons.task_alt,
                  color: Colors.green,
                ),
                DashboardGridCard(
                  title: "Rewards",
                  value: "$rewardsCount",
                  icon: Icons.card_giftcard,
                  color: Colors.purple,
                ),
              ]),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.3,
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 28),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: DailyGoalCard(
                currentPoints: points,
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 28),
          ),

          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: WeeklyPointsCard(),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 30),
          ),          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SectionTitle(
                title: "Quick Actions",
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 18),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: QuickActions(
                onTasks: () {
                  Navigator.pushNamed(context, '/tasks');
                },
                onRewards: () {
                  Navigator.pushNamed(context, '/rewards');
                },
                onHistory: () {
                  Navigator.pushNamed(context, '/history');
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 30),
          ),

          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: SectionTitle(
                title: "Recent Activity",
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 18),
          ),

          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  RecentActivityCard(
                    icon: Icons.task_alt_rounded,
                    title: "Daily task completed",
                    subtitle: "You earned 20 points successfully.",
                    color: Colors.green,
                  ),

                  RecentActivityCard(
                    icon: Icons.card_giftcard_rounded,
                    title: "Reward Redeemed",
                    subtitle: "Amazon Gift Card redeemed.",
                    color: Colors.orange,
                  ),

                  RecentActivityCard(
                    icon: Icons.workspace_premium,
                    title: "Level Up",
                    subtitle:
                        "Congratulations! You reached a new level.",
                    color: Colors.blue,
                  ),

                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}