import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../tokens/app_spacing.dart';
import '../../tokens/app_tokens.dart';
import '../../tokens/app_typography.dart';

class FloatingRestBar extends StatelessWidget {
  final int remainingSeconds;
  final VoidCallback onAdd15;
  final VoidCallback onSkip;

  const FloatingRestBar({
    super.key,
    required this.remainingSeconds,
    required this.onAdd15,
    required this.onSkip,
  });

  String _format(int s) {
    final mins = (s ~/ 60).toString().padLeft(2, '0');
    final secs = (s % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    return Container(
      margin: const EdgeInsets.all(AppSpacing.md),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: t.bgElevated,
        borderRadius: BorderRadius.circular(t.cardRadius),
        border: Border.all(color: t.accent, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(Icons.hourglass_bottom_rounded, color: t.accent, size: 22),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('REST TIMER', style: text.overline),
                Text(
                  _format(remainingSeconds),
                  style: text.metricValue.copyWith(fontSize: 22),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              onAdd15();
            },
            child: Text(
              '+15s',
              style: TextStyle(
                color: t.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: t.accent,
              foregroundColor: t.onAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(t.buttonRadius),
              ),
            ),
            onPressed: () {
              HapticFeedback.lightImpact();
              onSkip();
            },
            child: const Text(
              'Skip',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
