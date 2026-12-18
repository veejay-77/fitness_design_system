import 'package:flutter/material.dart';
import 'design_system/themes/brand_type.dart';
import 'features/shell/app_shell.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  BrandType _brand = BrandType.apex;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Multi-Brand Fitness System',
      theme: _brand.themeData,
      themeAnimationDuration: const Duration(milliseconds: 250),
      home: AppShell(
        currentBrand: _brand,
        onBrandChanged: (newBrand) => setState(() => _brand = newBrand),
      ),
    );
  }
}
