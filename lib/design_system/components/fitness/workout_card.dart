import 'package:flutter/material.dart';
import '../../tokens/app_spacing.dart';
import '../../tokens/app_tokens.dart';
import '../../tokens/app_typography.dart';
import '../core/app_card.dart';

class WorkoutCard extends StatelessWidget {
  final String category;
  final String title;
  final String duration;
  final String level;
  final bool isBookmarked;
  final VoidCallback onBookmarkTap;
  final VoidCallback onTap;

  const WorkoutCard({
    super.key,
    required this.category,
    required this.title,
    required this.duration,
    required this.level,
    required this.isBookmarked,
    required this.onBookmarkTap,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: t.bgElevated,
              borderRadius: BorderRadius.circular(
                t.buttonRadius == 999 ? 16 : t.buttonRadius,
              ),
            ),
            child: Icon(
              Icons.fitness_center_rounded,
              color: t.accent,
              size: 26,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category.toUpperCase(), style: text.overline),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: text.h2,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text('$duration • $level', style: text.caption),
              ],
            ),
          ),
          IconButton(
            onPressed: onBookmarkTap,
            icon: Icon(
              isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: isBookmarked ? t.accent : t.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
