import 'dart:async';
import 'package:flutter/material.dart';
import '../../design_system/components/core/app_button.dart';
import '../../design_system/components/fitness/floating_rest_bar.dart';
import '../../design_system/components/fitness/live_timer_ring.dart';
import '../../design_system/components/fitness/set_logger_row.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/tokens/app_tokens.dart';
import '../../design_system/tokens/app_typography.dart';

class WorkoutPlayerScreen extends StatefulWidget {
  final String title;
  final String category;

  const WorkoutPlayerScreen({
    super.key,
    required this.title,
    required this.category,
  });

  @override
  State<WorkoutPlayerScreen> createState() => _WorkoutPlayerScreenState();
}

class _WorkoutPlayerScreenState extends State<WorkoutPlayerScreen> {
  static const int _totalSeconds = 45;
  int _remainingSeconds = _totalSeconds;
  int _restSeconds = 0;
  bool _isRunning = true;
  Timer? _timer;
  final List<bool> _setsDone = [false, false, false];

  @override
  void initState() {
    super.initState();
    _startTicker();
  }

  void _startTicker() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_isRunning && _remainingSeconds > 0) {
          _remainingSeconds--;
        } else if (_remainingSeconds == 0) {
          _isRunning = false;
        }
        if (_restSeconds > 0) {
          _restSeconds--;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int seconds) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _showFinishSheet() {
    final t = context.tokens;
    final text = context.textStyles;

    showModalBottomSheet(
      context: context,
      backgroundColor: t.bgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(t.cardRadius)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.emoji_events_rounded, size: 48, color: t.accent),
              const SizedBox(height: AppSpacing.md),
              Text('Workout Complete!', style: text.h1),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Great job finishing ${widget.title}.',
                style: text.caption,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: 'Back to Dashboard',
                onPressed: () {
                  Navigator.pop(sheetContext);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: t.textPrimary),
        title: Text(widget.title, style: text.h2),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Center(
            child: LiveTimerRing(
              size: 220,
              progress: _remainingSeconds / _totalSeconds,
              timeText: _formatTime(_remainingSeconds),
              phaseLabel: _isRunning ? '${widget.category} • Active' : 'Paused',
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: _isRunning ? 'Pause' : 'Resume',
                  icon: _isRunning
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                  onPressed: () => setState(() => _isRunning = !_isRunning),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: AppButton(
                  label: 'Reset',
                  icon: Icons.refresh_rounded,
                  variant: AppButtonVariant.secondary,
                  onPressed: () => setState(() {
                    _remainingSeconds = _totalSeconds;
                    _isRunning = true;
                  }),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('TRACK SETS (TAP CHECK TO START REST)', style: text.overline),
          const SizedBox(height: AppSpacing.sm),
          for (int i = 0; i < _setsDone.length; i++) ...[
            SetLoggerRow(
              setNumber: i + 1,
              weight: '${50 + (i * 5)} kg',
              reps: '12 reps',
              completed: _setsDone[i],
              onToggle: () => setState(() {
                _setsDone[i] = !_setsDone[i];
                if (_setsDone[i]) {
                  _restSeconds = 30;
                }
              }),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            label: 'Finish Workout',
            variant: AppButtonVariant.ghost,
            onPressed: _showFinishSheet,
          ),
        ],
      ),
      bottomNavigationBar: _restSeconds > 0
          ? SafeArea(
              child: FloatingRestBar(
                remainingSeconds: _restSeconds,
                onAdd15: () => setState(() => _restSeconds += 15),
                onSkip: () => setState(() => _restSeconds = 0),
              ),
            )
          : null,
    );
  }
}
