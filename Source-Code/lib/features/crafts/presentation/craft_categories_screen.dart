import 'package:flutter/material.dart';
import '../domain/craft_category.dart';
import 'craft_details_screen.dart';
import 'widgets/craft_category_card.dart';

class CraftCategoriesScreen extends StatefulWidget {
  const CraftCategoriesScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
  });

  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  @override
  State<CraftCategoriesScreen> createState() => _CraftCategoriesScreenState();
}

class _CraftCategoriesScreenState extends State<CraftCategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedDifficulty = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CraftCategory> get _filteredCategories {
    final query = _searchController.text.trim().toLowerCase();

    return kCraftCategoriesList.where((craft) {
      final matchesDifficulty = _selectedDifficulty == 'All' ||
          craft.difficulty == _selectedDifficulty;
      final matchesQuery = query.isEmpty ||
          craft.name.toLowerCase().contains(query) ||
          craft.region.toLowerCase().contains(query) ||
          craft.description.toLowerCase().contains(query) ||
          craft.techniques.any((t) => t.toLowerCase().contains(query));

      return matchesDifficulty && matchesQuery;
    }).toList();
  }

  void _openCraftDetail(CraftCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CraftDetailsScreen(
          category: category,
          isBookmarked: widget.bookmarkedIds.contains(category.id),
          onToggleBookmark: () {
            widget.onToggleBookmark(category.id);
            setState(() {});
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final categories = _filteredCategories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Traditional Indian Crafts'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search crafts, regions, or techniques...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    filled: true,
                    fillColor: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.6),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 38,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: kCraftDifficultyFilters.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final level = kCraftDifficultyFilters[index];
                      return FilterChip(
                        label: Text(level),
                        selected: level == _selectedDifficulty,
                        onSelected: (_) =>
                            setState(() => _selectedDifficulty = level),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return CraftCategoryCard(
                  category: category,
                  isBookmarked: widget.bookmarkedIds.contains(category.id),
                  onToggleBookmark: () {
                    widget.onToggleBookmark(category.id);
                    setState(() {});
                  },
                  onTap: () => _openCraftDetail(category),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
