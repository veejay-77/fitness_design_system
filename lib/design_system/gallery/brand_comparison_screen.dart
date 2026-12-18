import 'package:flutter/material.dart';
import '../components/core/app_button.dart';
import '../components/fitness/live_timer_ring.dart';
import '../components/fitness/metric_stat_tile.dart';
import '../components/fitness/workout_card.dart';
import '../themes/brand_type.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_tokens.dart';
import '../tokens/app_typography.dart';

class BrandComparisonScreen extends StatelessWidget {
  const BrandComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: t.textPrimary),
        title: Text('Side-by-Side Brand Compare', style: text.h2),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: BrandType.values.map((brand) {
            return Padding(
              padding: const EdgeInsets.only(right: AppSpacing.lg),
              child: Theme(
                data: brand.themeData,
                child: _BrandPhonePreview(brand: brand),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _BrandPhonePreview extends StatefulWidget {
  final BrandType brand;
  const _BrandPhonePreview({required this.brand});

  @override
  State<_BrandPhonePreview> createState() => _BrandPhonePreviewState();
}

class _BrandPhonePreviewState extends State<_BrandPhonePreview> {
  bool _bookmarked = false;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;
    final btnShape = t.buttonRadius == 999
        ? 'Pill'
        : '${t.buttonRadius.toInt()}px';

    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: t.bgCanvas,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: t.borderSubtle, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: t.bgCanvas,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Brand Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.brand.label, style: text.h1),
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: t.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              Text(
                'Card ${t.cardRadius.toInt()}px • Btn $btnShape',
                style: text.caption,
              ),
              const SizedBox(height: AppSpacing.lg),

              // Mini Timer Ring
              const Center(
                child: LiveTimerRing(
                  size: 150,
                  progress: 0.72,
                  timeText: '00:32',
                  phaseLabel: 'Active',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Metric Tile
              const MetricStatTile(
                icon: Icons.local_fire_department_rounded,
                value: '420',
                unit: 'kcal',
                label: 'Active Burn',
              ),
              const SizedBox(height: AppSpacing.md),

              // Workout Card
              WorkoutCard(
                category: widget.brand.label,
                title: 'Signature Session',
                duration: '30 min',
                level: 'All Levels',
                isBookmarked: _bookmarked,
                onBookmarkTap: () => setState(() => _bookmarked = !_bookmarked),
                onTap: () {},
              ),
              const SizedBox(height: AppSpacing.md),

              // Primary Button
              AppButton(
                label: 'Start Session',
                icon: Icons.play_arrow_rounded,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
