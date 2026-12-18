import 'package:flutter/material.dart';
import '../../design_system/components/core/app_button.dart';
import '../../design_system/components/core/app_card.dart';
import '../../design_system/components/core/app_chip.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/tokens/app_tokens.dart';
import '../../design_system/tokens/app_typography.dart';
import '../player/workout_player_screen.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final String title;
  final String category;
  final String duration;
  final String level;

  const WorkoutDetailScreen({
    super.key,
    required this.title,
    required this.category,
    required this.duration,
    required this.level,
  });

  static const _equipment = ['Dumbbells', 'Mat', 'Water Bottle'];

  static const _exercises = [
    {'name': 'Warm-up Mobility', 'detail': '5 min • Dynamic'},
    {'name': 'Goblet Squats', 'detail': '3 sets × 12 reps'},
    {'name': 'Push-ups', 'detail': '3 sets × 15 reps'},
    {'name': 'Kettlebell Swings', 'detail': '4 sets × 20 reps'},
    {'name': 'Core Plank Hold', 'detail': '3 sets × 45 sec'},
  ];

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: t.textPrimary),
        title: Text('Workout Overview', style: text.h2),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // Header Card
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category.toUpperCase(), style: text.overline),
                const SizedBox(height: AppSpacing.xs),
                Text(title, style: text.h1),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Icon(Icons.schedule_rounded, size: 16, color: t.accent),
                    const SizedBox(width: 4),
                    Text(duration, style: text.caption),
                    const SizedBox(width: AppSpacing.lg),
                    Icon(Icons.bolt_rounded, size: 16, color: t.accent),
                    const SizedBox(width: 4),
                    Text(level, style: text.caption),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Equipment Chips
          Text('EQUIPMENT NEEDED', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: _equipment
                .map(
                  (item) => AppChip(label: item, selected: false, onTap: () {}),
                )
                .toList(),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Exercises Breakdown
          Text('EXERCISES (${_exercises.length})', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
          for (int i = 0; i < _exercises.length; i++) ...[
            AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: t.bgElevated,
                      borderRadius: BorderRadius.circular(
                        t.buttonRadius == 999 ? 999 : 8,
                      ),
                    ),
                    child: Text(
                      '${i + 1}',
                      style: text.caption.copyWith(
                        color: t.accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _exercises[i]['name']!,
                          style: text.body.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(_exercises[i]['detail']!, style: text.caption),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: t.bgSurface,
            border: Border(top: BorderSide(color: t.borderSubtle)),
          ),
          child: AppButton(
            label: 'Start Workout',
            icon: Icons.play_arrow_rounded,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      WorkoutPlayerScreen(title: title, category: category),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
