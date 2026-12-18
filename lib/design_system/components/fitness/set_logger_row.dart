import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../tokens/app_spacing.dart';
import '../../tokens/app_tokens.dart';
import '../../tokens/app_typography.dart';

class SetLoggerRow extends StatelessWidget {
  final int setNumber;
  final String weight;
  final String reps;
  final bool completed;
  final VoidCallback onToggle;

  const SetLoggerRow({
    super.key,
    required this.setNumber,
    required this.weight,
    required this.reps,
    required this.completed,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: completed ? t.bgElevated : t.bgSurface,
        borderRadius: BorderRadius.circular(
          t.buttonRadius == 999 ? 16 : t.buttonRadius,
        ),
        border: Border.all(color: completed ? t.statusSuccess : t.borderSubtle),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 52,
            child: Text('SET $setNumber', style: text.caption),
          ),
          Expanded(
            child: Text(
              weight,
              style: text.body.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Text(
              reps,
              style: text.body.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              HapticFeedback.selectionClick();
              onToggle();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: completed ? t.statusSuccess : t.bgElevated,
                borderRadius: BorderRadius.circular(
                  t.buttonRadius == 999 ? 999 : 8,
                ),
              ),
              child: AnimatedScale(
                scale: completed ? 1.0 : 0.85,
                duration: const Duration(milliseconds: 180),
                child: Icon(
                  Icons.check_rounded,
                  size: 20,
                  color: completed ? t.onAccent : t.textMuted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
