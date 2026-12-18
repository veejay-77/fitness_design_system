import 'package:flutter/material.dart';
import '../../design_system/gallery/brand_comparison_screen.dart';
import '../../design_system/gallery/ds_gallery_screen.dart';
import '../../design_system/themes/brand_type.dart';
import '../../design_system/tokens/app_tokens.dart';
import '../../design_system/tokens/app_typography.dart';
import '../explore/explore_screen.dart';
import '../home/today_screen.dart';

class AppShell extends StatefulWidget {
  final BrandType currentBrand;
  final ValueChanged<BrandType> onBrandChanged;

  const AppShell({
    super.key,
    required this.currentBrand,
    required this.onBrandChanged,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final text = context.textStyles;

    final screens = [
      const TodayScreen(),
      const ExploreScreen(),
      DsGalleryScreen(
        currentBrand: widget.currentBrand,
        onBrandChanged: widget.onBrandChanged,
      ),
    ];

    return Scaffold(
      appBar: _tabIndex == 2
          ? null
          : AppBar(
              backgroundColor: t.bgCanvas,
              surfaceTintColor: Colors.transparent,
              title: Text(widget.currentBrand.label, style: text.h2),
              actions: [
                IconButton(
                  tooltip: 'Compare All 3 Brands',
                  icon: Icon(Icons.compare_rounded, color: t.textPrimary),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BrandComparisonScreen(),
                      ),
                    );
                  },
                ),
                PopupMenuButton<BrandType>(
                  icon: Icon(Icons.palette_rounded, color: t.accent),
                  onSelected: widget.onBrandChanged,
                  itemBuilder: (_) => BrandType.values
                      .map((b) => PopupMenuItem(value: b, child: Text(b.label)))
                      .toList(),
                ),
              ],
            ),
      body: screens[_tabIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: t.bgSurface,
        indicatorColor: t.accent,
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.today_rounded, color: t.textMuted),
            selectedIcon: Icon(Icons.today_rounded, color: t.onAccent),
            label: 'Today',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_rounded, color: t.textMuted),
            selectedIcon: Icon(Icons.explore_rounded, color: t.onAccent),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.widgets_rounded, color: t.textMuted),
            selectedIcon: Icon(Icons.widgets_rounded, color: t.onAccent),
            label: 'Tokens',
          ),
        ],
      ),
    );
  }
}
