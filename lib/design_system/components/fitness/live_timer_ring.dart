import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../tokens/app_spacing.dart';
import '../../tokens/app_tokens.dart';
import '../../tokens/app_typography.dart';

class LiveTimerRing extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final String timeText;
  final String phaseLabel;
  final double size;

  const LiveTimerRing({
    super.key,
    required this.progress,
    required this.timeText,
    required this.phaseLabel,
    this.size = 200,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _TimerRingPainter(
              progress: progress.clamp(0.0, 1.0),
              trackColor: t.chartTrack,
              activeColor: t.accent,
              strokeWidth: 12,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(phaseLabel.toUpperCase(), style: text.overline),
              const SizedBox(height: AppSpacing.xs),
              Text(timeText, style: text.displayTimer),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimerRingPainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color activeColor;
  final double strokeWidth;

  _TimerRingPainter({
    required this.progress,
    required this.trackColor,
    required this.activeColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final activePaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    const startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _TimerRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.activeColor != activeColor;
  }
}
