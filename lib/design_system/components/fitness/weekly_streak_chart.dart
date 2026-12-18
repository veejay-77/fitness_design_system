import 'package:flutter/material.dart';
import '../../tokens/app_spacing.dart';
import '../../tokens/app_tokens.dart';
import '../../tokens/app_typography.dart';
import '../core/app_card.dart';

class WeeklyStreakChart extends StatelessWidget {
  final List<double> dailyProgress; // 7 values between 0.0 and 1.0
  final int todayIndex; // 0 = Mon ... 6 = Sun

  const WeeklyStreakChart({
    super.key,
    required this.dailyProgress,
    this.todayIndex = 4,
  });

  static const _days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;
    const double maxBarHeight = 84;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('WEEKLY ACTIVITY', style: text.overline),
              Text('5 / 7 days', style: text.caption),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(7, (i) {
              final value = (i < dailyProgress.length ? dailyProgress[i] : 0.0)
                  .clamp(0.08, 1.0);
              final isToday = i == todayIndex;

              return Column(
                children: [
                  Container(
                    width: 24,
                    height: maxBarHeight,
                    alignment: Alignment.bottomCenter,
                    decoration: BoxDecoration(
                      color: t.chartTrack,
                      borderRadius: BorderRadius.circular(
                        t.buttonRadius == 999 ? 999 : 6,
                      ),
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 24,
                      height: maxBarHeight * value,
                      decoration: BoxDecoration(
                        color: isToday ? t.accent : t.textMuted,
                        borderRadius: BorderRadius.circular(
                          t.buttonRadius == 999 ? 999 : 6,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    _days[i],
                    style: text.caption.copyWith(
                      color: isToday ? t.accent : t.textMuted,
                      fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}
