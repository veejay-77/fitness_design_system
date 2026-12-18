import 'package:flutter/material.dart';
import '../../tokens/app_spacing.dart';
import '../../tokens/app_tokens.dart';
import '../../tokens/app_typography.dart';
import '../core/app_card.dart';

class MetricStatTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String unit;
  final String label;

  const MetricStatTile({
    super.key,
    required this.icon,
    required this.value,
    required this.unit,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: t.bgElevated,
              borderRadius: BorderRadius.circular(
                t.buttonRadius == 999 ? 999 : 8,
              ),
            ),
            child: Icon(icon, size: 18, color: t.accent),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: text.metricValue),
              const SizedBox(width: AppSpacing.xs),
              Text(unit, style: text.caption),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            style: text.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
