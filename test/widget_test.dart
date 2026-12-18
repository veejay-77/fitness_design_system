import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitness_design_system/design_system/components/core/app_button.dart';
import 'package:fitness_design_system/design_system/themes/apex_theme.dart';
import 'package:fitness_design_system/design_system/themes/solace_theme.dart';
import 'package:fitness_design_system/design_system/tokens/app_tokens.dart';
import 'package:fitness_design_system/main.dart';

void main() {
  setUpAll(() {
    // Prevent network font fetching during offline unit/widget tests
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('App starts in APEX brand and switches tokens to SOLACE', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('APEX'), findsOneWidget);
    expect(find.text('Ready to move?'), findsOneWidget);

    // Open brand switcher menu and select SOLACE
    await tester.tap(find.byIcon(Icons.palette_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('SOLACE'));
    await tester.pumpAndSettle();

    expect(find.text('SOLACE'), findsOneWidget);

    final ctx = tester.element(find.text('Ready to move?'));
    expect(ctx.tokens.accent, solaceTokens.accent);
    expect(ctx.tokens.buttonRadius, 999);
  });

  testWidgets('AppButton shows spinner and blocks tap when loading', (
    tester,
  ) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: buildApexTheme(),
        home: Scaffold(
          body: AppButton(
            label: 'Start',
            isLoading: true,
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.byType(AppButton));
    expect(tapped, isFalse);
  });

  testWidgets('Explore screen filters workouts by category chip', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Yoga'));
    await tester.pumpAndSettle();

    expect(find.text('Morning Mobility Flow'), findsOneWidget);
    expect(find.text('20-Min Fat Burner'), findsNothing);
  });
}
