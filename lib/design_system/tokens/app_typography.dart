import 'package:flutter/material.dart';
import 'app_tokens.dart';

class AppTypography {
  final AppTokens _t;
  const AppTypography(this._t);

  TextStyle get displayTimer => TextStyle(
    color: _t.textPrimary,
    fontSize: 48,
    fontWeight: FontWeight.w800,
    height: 1.05,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  TextStyle get metricValue => TextStyle(
    color: _t.textPrimary,
    fontSize: 26,
    fontWeight: FontWeight.w800,
    height: 1.1,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  TextStyle get h1 => TextStyle(
    color: _t.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  TextStyle get h2 => TextStyle(
    color: _t.textPrimary,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.25,
  );

  TextStyle get body => TextStyle(
    color: _t.textPrimary,
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.45,
  );

  TextStyle get caption => TextStyle(
    color: _t.textMuted,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 1.35,
  );

  TextStyle get overline => TextStyle(
    color: _t.accent,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
  );
}

extension AppTypographyContext on BuildContext {
  AppTypography get textStyles => AppTypography(tokens);
}
