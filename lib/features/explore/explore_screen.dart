import 'package:flutter/material.dart';
import '../../design_system/components/core/app_chip.dart';
import '../../design_system/components/core/app_text_field.dart';
import '../../design_system/components/fitness/workout_card.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/tokens/app_typography.dart';
import '../workout_detail/workout_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  final Set<String> _bookmarkedTitles = {'Upper Body Power'};

  final _categories = ['All', 'HIIT', 'Strength', 'Yoga', 'Running'];

  final _workouts = const [
    {
      'category': 'Strength',
      'title': 'Upper Body Power',
      'duration': '35 min',
      'level': 'Intermediate',
    },
    {
      'category': 'HIIT',
      'title': '20-Min Fat Burner',
      'duration': '20 min',
      'level': 'Advanced',
    },
    {
      'category': 'Yoga',
      'title': 'Morning Mobility Flow',
      'duration': '25 min',
      'level': 'Beginner',
    },
    {
      'category': 'Running',
      'title': '5K Tempo Intervals',
      'duration': '30 min',
      'level': 'Intermediate',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;

    final filtered = _workouts.where((w) {
      final matchesCat =
          _selectedCategory == 'All' || w['category'] == _selectedCategory;
      final matchesQuery = w['title']!.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCat && matchesQuery;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text('WORKOUT LIBRARY', style: text.overline),
        const SizedBox(height: AppSpacing.xs),
        Text('Explore Sessions', style: text.h1),
        const SizedBox(height: AppSpacing.lg),

        AppTextField(
          hintText: 'Search workouts...',
          prefixIcon: Icons.search_rounded,
          onChanged: (val) => setState(() => _searchQuery = val),
        ),
        const SizedBox(height: AppSpacing.md),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _categories.map((cat) {
              return Padding(
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                child: AppChip(
                  label: cat,
                  selected: _selectedCategory == cat,
                  onTap: () => setState(() => _selectedCategory = cat),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        if (filtered.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xxl),
            child: Center(
              child: Text(
                'No workouts match "$_searchQuery"',
                style: text.caption,
              ),
            ),
          )
        else
          for (final w in filtered) ...[
            WorkoutCard(
              category: w['category']!,
              title: w['title']!,
              duration: w['duration']!,
              level: w['level']!,
              isBookmarked: _bookmarkedTitles.contains(w['title']),
              onBookmarkTap: () => setState(() {
                final title = w['title']!;
                if (_bookmarkedTitles.contains(title)) {
                  _bookmarkedTitles.remove(title);
                } else {
                  _bookmarkedTitles.add(title);
                }
              }),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WorkoutDetailScreen(
                      title: w['title']!,
                      category: w['category']!,
                      duration: w['duration']!,
                      level: w['level']!,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.md),
          ],
      ],
    );
  }
}
