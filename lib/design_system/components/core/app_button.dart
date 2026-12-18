import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../tokens/app_spacing.dart';
import '../../tokens/app_tokens.dart';

enum AppButtonVariant { primary, secondary, ghost }

class AppButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final IconData? icon;
  final bool fullWidth;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.fullWidth = true,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final isDisabled = widget.onPressed == null || widget.isLoading;

    final Color bgColor;
    final Color fgColor;
    final BorderSide borderSide;

    switch (widget.variant) {
      case AppButtonVariant.primary:
        bgColor = isDisabled ? t.bgElevated : t.accent;
        fgColor = isDisabled ? t.textMuted : t.onAccent;
        borderSide = BorderSide.none;
        break;
      case AppButtonVariant.secondary:
        bgColor = t.bgSurface;
        fgColor = isDisabled ? t.textMuted : t.textPrimary;
        borderSide = BorderSide(color: t.borderSubtle, width: 1.5);
        break;
      case AppButtonVariant.ghost:
        bgColor = Colors.transparent;
        fgColor = isDisabled ? t.textMuted : t.accent;
        borderSide = BorderSide.none;
        break;
    }

    final child = widget.isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              valueColor: AlwaysStoppedAnimation<Color>(fgColor),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 18, color: fgColor),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(
                widget.label,
                style: TextStyle(
                  color: fgColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          );

    return AnimatedScale(
      scale: _pressed && !isDisabled ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeOut,
      child: SizedBox(
        width: widget.fullWidth ? double.infinity : null,
        height: 52,
        child: Material(
          color: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(t.buttonRadius),
            side: borderSide,
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(t.buttonRadius),
            onTapDown: isDisabled
                ? null
                : (_) => setState(() => _pressed = true),
            onTapUp: isDisabled
                ? null
                : (_) => setState(() => _pressed = false),
            onTapCancel: isDisabled
                ? null
                : () => setState(() => _pressed = false),
            onTap: isDisabled
                ? null
                : () {
                    HapticFeedback.lightImpact();
                    widget.onPressed?.call();
                  },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}
