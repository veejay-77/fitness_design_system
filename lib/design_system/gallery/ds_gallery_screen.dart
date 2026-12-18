import 'package:flutter/material.dart';
import '../components/core/app_button.dart';
import '../components/core/app_card.dart';
import '../components/core/app_chip.dart';
import '../components/core/app_text_field.dart';
import '../components/fitness/live_timer_ring.dart';
import '../components/fitness/metric_stat_tile.dart';
import '../components/fitness/set_logger_row.dart';
import '../components/fitness/weekly_streak_chart.dart';
import '../components/fitness/workout_card.dart';
import '../themes/brand_type.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_tokens.dart';
import '../tokens/app_typography.dart';

class DsGalleryScreen extends StatefulWidget {
  final BrandType currentBrand;
  final ValueChanged<BrandType> onBrandChanged;

  const DsGalleryScreen({
    super.key,
    required this.currentBrand,
    required this.onBrandChanged,
  });

  @override
  State<DsGalleryScreen> createState() => _DsGalleryScreenState();
}

class _DsGalleryScreenState extends State<DsGalleryScreen> {
  String _selectedFilter = 'All';
  bool _isStarting = false;
  bool _bookmarked = false;
  double _timerProgress = 0.72;
  final List<bool> _setsDone = [true, false, false];
  final _searchController = TextEditingController();

  final _filters = ['All', 'HIIT', 'Strength', 'Yoga', 'Running'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        title: Text(
          '${widget.currentBrand.label} Design System',
          style: text.h2,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          SegmentedButton<BrandType>(
            segments: BrandType.values
                .map((b) => ButtonSegment(value: b, label: Text(b.label)))
                .toList(),
            selected: {widget.currentBrand},
            onSelectionChanged: (s) => widget.onBrandChanged(s.first),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Search Input
          Text('TEXT INPUT', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
          AppTextField(
            controller: _searchController,
            hintText: 'Search workouts, coaches...',
            prefixIcon: Icons.search_rounded,
          ),
          const SizedBox(height: AppSpacing.xl),

          // Weekly Activity Chart
          Text('WEEKLY STREAK CHART', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
          const WeeklyStreakChart(
            dailyProgress: [0.6, 0.9, 0.4, 0.85, 0.75, 0.2, 0.0],
            todayIndex: 4,
          ),
          const SizedBox(height: AppSpacing.xl),

          // Metric Tiles
          Text('METRIC TILES', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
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
          const SizedBox(height: AppSpacing.xl),

          // Live Timer Ring
          Text('LIVE TIMER RING', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
          AppCard(
            child: Column(
              children: [
                LiveTimerRing(
                  progress: _timerProgress,
                  timeText: '00:32',
                  phaseLabel: 'Work • Set 2/4',
                ),
                const SizedBox(height: AppSpacing.md),
                Slider(
                  value: _timerProgress,
                  activeColor: t.accent,
                  inactiveColor: t.chartTrack,
                  onChanged: (v) => setState(() => _timerProgress = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Workout Card
          Text('WORKOUT CARD', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
          WorkoutCard(
            category: 'Strength',
            title: 'Upper Body Power',
            duration: '35 min',
            level: 'Intermediate',
            isBookmarked: _bookmarked,
            onBookmarkTap: () => setState(() => _bookmarked = !_bookmarked),
            onTap: () {},
          ),
          const SizedBox(height: AppSpacing.xl),

          // Set Logger Rows
          Text('SET LOGGER', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
          for (int i = 0; i < _setsDone.length; i++) ...[
            SetLoggerRow(
              setNumber: i + 1,
              weight: '${60 + (i * 5)} kg',
              reps: '10 reps',
              completed: _setsDone[i],
              onToggle: () => setState(() => _setsDone[i] = !_setsDone[i]),
            ),
            if (i < _setsDone.length - 1) const SizedBox(height: AppSpacing.sm),
          ],
          const SizedBox(height: AppSpacing.xl),

          // Filter Chips & Buttons
          Text('CHIPS & BUTTONS', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: _filters.map((f) {
              return AppChip(
                label: f,
                selected: _selectedFilter == f,
                onTap: () => setState(() => _selectedFilter = f),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            label: 'Start Workout',
            icon: Icons.play_arrow_rounded,
            isLoading: _isStarting,
            onPressed: () async {
              setState(() => _isStarting = true);
              await Future.delayed(const Duration(seconds: 1));
              if (mounted) setState(() => _isStarting = false);
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: 'Secondary Action',
            variant: AppButtonVariant.secondary,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
