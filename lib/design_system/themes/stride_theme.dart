import 'package:flutter/material.dart';
import '../tokens/app_tokens.dart';
import 'package:google_fonts/google_fonts.dart';

const strideTokens = AppTokens(
  bgCanvas: Color(0xFFFFFFFF),
  bgSurface: Color(0xFFF3F5F8),
  bgElevated: Color(0xFFE7EBF0),
  textPrimary: Color(0xFF0F172A),
  textMuted: Color(0xFF64748B),
  accent: Color(0xFFFF4D2E),
  onAccent: Color(0xFFFFFFFF),
  borderSubtle: Color(0xFFE2E8F0),
  chartTrack: Color(0xFFE2E8F0),
  statusSuccess: Color(0xFF10B981),
  cardRadius: 14,
  buttonRadius: 12,
);

ThemeData buildStrideTheme() {
  final base = ThemeData.light();
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: strideTokens.bgCanvas,
    textTheme: GoogleFonts.interTextTheme(base.textTheme),
    colorScheme: ColorScheme.light(
      primary: strideTokens.accent,
      onPrimary: strideTokens.onAccent,
      surface: strideTokens.bgSurface,
      onSurface: strideTokens.textPrimary,
    ),
    extensions: const [strideTokens],
  );
}
