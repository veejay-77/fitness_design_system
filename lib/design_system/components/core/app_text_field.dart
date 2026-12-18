import 'package:flutter/material.dart';
import '../../tokens/app_spacing.dart';
import '../../tokens/app_tokens.dart';
import '../../tokens/app_typography.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final IconData? prefixIcon;
  final ValueChanged<String>? onChanged;

  const AppTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.prefixIcon,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;
    final radius = BorderRadius.circular(
      t.buttonRadius == 999 ? 999 : t.buttonRadius,
    );

    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: text.body,
      cursorColor: t.accent,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: text.caption,
        filled: true,
        fillColor: t.bgSurface,
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: t.textMuted, size: 20)
            : null,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: t.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: t.accent, width: 1.5),
        ),
      ),
    );
  }
}
