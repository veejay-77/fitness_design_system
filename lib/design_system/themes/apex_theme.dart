import 'package:flutter/material.dart';
import '../tokens/app_tokens.dart';
import 'package:google_fonts/google_fonts.dart';

const apexTokens = AppTokens(
  bgCanvas: Color(0xFF0B0B0E),
  bgSurface: Color(0xFF16161C),
  bgElevated: Color(0xFF22222B),
  textPrimary: Color(0xFFF7F7FA),
  textMuted: Color(0xFF9898A6),
  accent: Color(0xFFD4FF00),
  onAccent: Color(0xFF0B0B0E),
  borderSubtle: Color(0xFF2A2A35),
  chartTrack: Color(0xFF262630),
  statusSuccess: Color(0xFF2EE59D),
  cardRadius: 8,
  buttonRadius: 8,
);

ThemeData buildApexTheme() {
  final base = ThemeData.dark();
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: apexTokens.bgCanvas,
    textTheme: GoogleFonts.spaceGroteskTextTheme(base.textTheme),
    colorScheme: ColorScheme.dark(
      primary: apexTokens.accent,
      onPrimary: apexTokens.onAccent,
      surface: apexTokens.bgSurface,
      onSurface: apexTokens.textPrimary,
    ),
    extensions: const [apexTokens],
  );
}
