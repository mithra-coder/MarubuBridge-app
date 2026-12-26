import 'package:flutter/material.dart';
import '../../artisans/domain/artisan.dart';
import '../../artisans/presentation/artisan_profile_screen.dart';
import '../../crafts/domain/craft_category.dart';
import '../../crafts/presentation/craft_details_screen.dart';
import '../../heritage_stories/domain/heritage_story.dart';
import '../../heritage_stories/presentation/heritage_story_reader_screen.dart';
import '../../learning/domain/learning_models.dart';
import '../../learning/presentation/lesson_detail_screen.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({
    super.key,
    required this.bookmarkedIds,
    required this.onToggleBookmark,
    this.completedLessonIds = const {},
    this.onToggleLessonComplete,
  });

  final Set<String> bookmarkedIds;
  final ValueChanged<String> onToggleBookmark;
  final Set<String> completedLessonIds;
  final ValueChanged<String>? onToggleLessonComplete;

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  String _filter = 'All';

  static const List<String> _filters = [
    'All',
    'Artisans',
    'Crafts',
    'Stories',
    'Lessons',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ids = widget.bookmarkedIds;

    final savedArtisans =
        kArtisans.where((a) => ids.contains(a.id)).toList();
    final savedCrafts =
        kCraftCategoriesList.where((c) => ids.contains(c.id)).toList();
    final savedStories =
        kHeritageStories.where((s) => ids.contains(s.id)).toList();
    final savedLessons =
        kCraftLessons.where((l) => ids.contains(l.id)).toList();

    final showArtisans = _filter == 'All' || _filter == 'Artisans';
    final showCrafts = _filter == 'All' || _filter == 'Crafts';
    final showStories = _filter == 'All' || _filter == 'Stories';
    final showLessons = _filter == 'All' || _filter == 'Lessons';

    final visibleCount = (showArtisans ? savedArtisans.length : 0) +
        (showCrafts ? savedCrafts.length : 0) +
        (showStories ? savedStories.length : 0) +
        (showLessons ? savedLessons.length : 0);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Saved Bookmarks',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${ids.length} saved items • Stored persistently offline',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _filters.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final f = _filters[index];
                    return FilterChip(
                      label: Text(f),
                      selected: f == _filter,
                      onSelected: (_) => setState(() => _filter = f),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: visibleCount == 0
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.bookmark_border_rounded,
                          size: 48,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'No saved items in $_filter',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tap the bookmark icon on any artisan, craft, story, or lesson.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  children: [
                    if (showArtisans && savedArtisans.isNotEmpty) ...[
                      _SectionLabel(title: 'Artisans (${savedArtisans.length})'),
                      ...savedArtisans.map(
                        (artisan) => _BookmarkTile(
                          title: artisan.name,
                          subtitle: '${artisan.craft} • ${artisan.locationLabel}',
                          accentColor: artisan.accentColor,
                          icon: Icons.person_outline_rounded,
                          onRemove: () => widget.onToggleBookmark(artisan.id),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ArtisanProfileScreen(
                                artisan: artisan,
                                isBookmarked: ids.contains(artisan.id),
                                onToggleBookmark: () =>
                                    widget.onToggleBookmark(artisan.id),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                    if (showCrafts && savedCrafts.isNotEmpty) ...[
                      _SectionLabel(title: 'Crafts (${savedCrafts.length})'),
                      ...savedCrafts.map(
                        (craft) => _BookmarkTile(
                          title: craft.name,
                          subtitle: '${craft.region} • ${craft.difficulty}',
                          accentColor: craft.primaryColor,
                          icon: craft.icon,
                          onRemove: () => widget.onToggleBookmark(craft.id),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => CraftDetailsScreen(
                                category: craft,
                                isBookmarked: ids.contains(craft.id),
                                onToggleBookmark: () =>
                                    widget.onToggleBookmark(craft.id),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                    if (showStories && savedStories.isNotEmpty) ...[
                      _SectionLabel(
                          title: 'Heritage Stories (${savedStories.length})'),
                      ...savedStories.map(
                        (story) => _BookmarkTile(
                          title: story.title,
                          subtitle: '${story.category} • ${story.readTime}',
                          accentColor: story.accentColor,
                          icon: story.icon,
                          onRemove: () => widget.onToggleBookmark(story.id),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => HeritageStoryReaderScreen(
                                story: story,
                                isBookmarked: ids.contains(story.id),
                                onToggleBookmark: () =>
                                    widget.onToggleBookmark(story.id),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                    if (showLessons && savedLessons.isNotEmpty) ...[
                      _SectionLabel(title: 'Lessons (${savedLessons.length})'),
                      ...savedLessons.map(
                        (lesson) => _BookmarkTile(
                          title: lesson.title,
                          subtitle:
                              '${lesson.category} • ${lesson.skillLevel} • ${lesson.durationLabel}',
                          accentColor: lesson.accentColor,
                          icon: Icons.school_outlined,
                          onRemove: () => widget.onToggleBookmark(lesson.id),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => LessonDetailScreen(
                                lesson: lesson,
                                isCompleted:
                                    widget.completedLessonIds.contains(lesson.id),
                                onToggleComplete: () =>
                                    widget.onToggleLessonComplete?.call(lesson.id),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _BookmarkTile extends StatelessWidget {
  const _BookmarkTile({
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.icon,
    required this.onRemove,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final Color accentColor;
  final IconData icon;
  final VoidCallback onRemove;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: theme.colorScheme.outline.withValues(alpha: 0.25),
        ),
      ),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: accentColor, size: 22),
        ),
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        trailing: IconButton(
          tooltip: 'Remove bookmark',
          onPressed: onRemove,
          icon: Icon(Icons.bookmark_remove_rounded, color: accentColor),
        ),
      ),
    );
  }
}
