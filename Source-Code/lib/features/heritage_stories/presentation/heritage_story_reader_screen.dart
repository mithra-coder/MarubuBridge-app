import 'package:flutter/material.dart';
import '../domain/heritage_story.dart';

class HeritageStoryReaderScreen extends StatefulWidget {
  const HeritageStoryReaderScreen({
    super.key,
    required this.story,
    required this.isBookmarked,
    required this.onToggleBookmark,
  });

  final HeritageStory story;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;

  @override
  State<HeritageStoryReaderScreen> createState() =>
      _HeritageStoryReaderScreenState();
}

class _HeritageStoryReaderScreenState extends State<HeritageStoryReaderScreen> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
  }

  void _handleBookmark() {
    setState(() => _isBookmarked = !_isBookmarked);
    widget.onToggleBookmark();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final story = widget.story;

    return Scaffold(
      appBar: AppBar(
        title: Text(story.category),
        actions: [
          IconButton(
            onPressed: _handleBookmark,
            tooltip: _isBookmarked ? 'Remove bookmark' : 'Save story offline',
            icon: Icon(
              _isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: _isBookmarked ? story.accentColor : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  story.accentColor,
                  story.accentColor.withValues(alpha: 0.78),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(story.icon, color: Colors.white, size: 22),
                    const SizedBox(width: 8),
                    Text(
                      '${story.eraOrRegion} • ${story.readTime}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.92),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  story.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Voice & Lineage: ${story.artisanName}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...story.paragraphs.map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                p,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.65),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 0,
            color:
                theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: theme.colorScheme.outline.withValues(alpha: 0.25),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        size: 20,
                        color: story.accentColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Key Traditional Takeaways',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...story.keyTakeaways.map(
                    (point) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                            color: story.accentColor,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              point,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
