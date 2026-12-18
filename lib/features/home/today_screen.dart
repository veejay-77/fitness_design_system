import 'package:flutter/material.dart';
import '../../design_system/components/core/app_button.dart';
import '../../design_system/components/core/app_card.dart';
import '../../design_system/components/fitness/metric_stat_tile.dart';
import '../../design_system/components/fitness/weekly_streak_chart.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/tokens/app_typography.dart';
import '../player/workout_player_screen.dart';
import '../workout_detail/workout_detail_screen.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text('WELCOME BACK', style: text.overline),
        const SizedBox(height: AppSpacing.xs),
        Text('Ready to move?', style: text.h1),
        const SizedBox(height: AppSpacing.lg),

        // Hero Session Card (tap card = overview, tap button = start player)
        AppCard(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const WorkoutDetailScreen(
                  title: 'Full Body Conditioning',
                  category: 'HIIT',
                  duration: '45 min',
                  level: 'Intermediate',
                ),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('RECOMMENDED TODAY', style: text.overline),
              const SizedBox(height: AppSpacing.xs),
              Text('Full Body Conditioning', style: text.h2),
              const SizedBox(height: AppSpacing.xs),
              Text('45 min • Intermediate • 380 kcal', style: text.caption),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: 'Start Workout',
                icon: Icons.play_arrow_rounded,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WorkoutPlayerScreen(
                        title: 'Full Body Conditioning',
                        category: 'HIIT',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Metrics Row
        const Row(
          children: [
            Expanded(
              child: MetricStatTile(
                icon: Icons.local_fire_department_rounded,
                value: '420',
                unit: 'kcal',
                label: 'Active Burn',
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: MetricStatTile(
                icon: Icons.favorite_rounded,
                value: '146',
                unit: 'bpm',
                label: 'Avg Heart Rate',
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),

        // Weekly Streak Chart
        const WeeklyStreakChart(
          dailyProgress: [0.6, 0.9, 0.45, 0.85, 0.75, 0.25, 0.0],
          todayIndex: 4,
        ),
      ],
    );
  }
}
