import 'package:flutter/material.dart';
import '../tokens/app_tokens.dart';
import 'package:google_fonts/google_fonts.dart';

const solaceTokens = AppTokens(
  bgCanvas: Color(0xFFFAF7F2),
  bgSurface: Color(0xFFFFFFFF),
  bgElevated: Color(0xFFF1ECE3),
  textPrimary: Color(0xFF222B24),
  textMuted: Color(0xFF6B756D),
  accent: Color(0xFF4A6B53),
  onAccent: Color(0xFFFFFFFF),
  borderSubtle: Color(0xFFE5DFD5),
  chartTrack: Color(0xFFE9E4DA),
  statusSuccess: Color(0xFF4A6B53),
  cardRadius: 20,
  buttonRadius: 999,
);

ThemeData buildSolaceTheme() {
  final base = ThemeData.light();
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: solaceTokens.bgCanvas,
    textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme),
    colorScheme: ColorScheme.light(
      primary: solaceTokens.accent,
      onPrimary: solaceTokens.onAccent,
      surface: solaceTokens.bgSurface,
      onSurface: solaceTokens.textPrimary,
    ),
    extensions: const [solaceTokens],
  );
}
