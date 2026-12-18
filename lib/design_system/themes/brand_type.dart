import 'package:flutter/material.dart';
import 'apex_theme.dart';
import 'solace_theme.dart';
import 'stride_theme.dart';

enum BrandType {
  apex('APEX'),
  solace('SOLACE'),
  stride('STRIDE');

  final String label;
  const BrandType(this.label);

  ThemeData get themeData {
    switch (this) {
      case BrandType.apex:
        return buildApexTheme();
      case BrandType.solace:
        return buildSolaceTheme();
      case BrandType.stride:
        return buildStrideTheme();
    }
  }
}
