import 'package:flutter/material.dart';
import '../domain/heritage_story.dart';
import 'heritage_story_reader_screen.dart';
import 'widgets/heritage_story_card.dart';

class HeritageStoriesScreen extends StatefulWidget {
  const HeritageStoriesScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
  });

  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;

  @override
  State<HeritageStoriesScreen> createState() => _HeritageStoriesScreenState();
}

class _HeritageStoriesScreenState extends State<HeritageStoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<HeritageStory> get _filteredStories {
    final query = _searchController.text.trim().toLowerCase();

    return kHeritageStories.where((story) {
      final matchesCategory =
          _selectedCategory == 'All' || story.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          story.title.toLowerCase().contains(query) ||
          story.artisanName.toLowerCase().contains(query) ||
          story.eraOrRegion.toLowerCase().contains(query) ||
          story.summary.toLowerCase().contains(query);

      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stories = _filteredStories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heritage Stories'),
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
                    hintText: 'Search oral histories, artisans, or regions...',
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
                    itemCount: kHeritageStoryCategories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final cat = kHeritageStoryCategories[index];
                      return FilterChip(
                        label: Text(cat),
                        selected: cat == _selectedCategory,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = cat),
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
              itemCount: stories.length,
              itemBuilder: (context, index) {
                final story = stories[index];
                return HeritageStoryCard(
                  story: story,
                  isBookmarked: widget.bookmarkedIds.contains(story.id),
                  onToggleBookmark: () {
                    widget.onToggleBookmark(story.id);
                    setState(() {});
                  },
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => HeritageStoryReaderScreen(
                          story: story,
                          isBookmarked: widget.bookmarkedIds.contains(story.id),
                          onToggleBookmark: () {
                            widget.onToggleBookmark(story.id);
                            setState(() {});
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
