import 'package:flutter/material.dart';
import '../domain/craft_category.dart';
import 'widgets/craft_artwork_banner.dart';

class CraftDetailsScreen extends StatefulWidget {
  const CraftDetailsScreen({
    super.key,
    required this.category,
    required this.isBookmarked,
    required this.onToggleBookmark,
  });

  final CraftCategory category;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;

  @override
  State<CraftDetailsScreen> createState() => _CraftDetailsScreenState();
}

class _CraftDetailsScreenState extends State<CraftDetailsScreen> {
  late bool _isBookmarked;
  final Set<String> _savedOpportunities = {};

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
  }

  void _handleBookmark() {
    setState(() => _isBookmarked = !_isBookmarked);
    widget.onToggleBookmark();
  }

  void _toggleOpportunity(CraftLearningOpportunity opp) {
    final added = !_savedOpportunities.contains(opp.title);
    setState(() {
      if (added) {
        _savedOpportunities.add(opp.title);
      } else {
        _savedOpportunities.remove(opp.title);
      }
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            added
                ? 'Saved "${opp.title}" to offline learning plan.'
                : 'Removed "${opp.title}" from learning plan.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final category = widget.category;

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        actions: [
          IconButton(
            onPressed: _handleBookmark,
            tooltip: _isBookmarked ? 'Remove bookmark' : 'Save craft',
            icon: Icon(
              _isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: _isBookmarked ? category.primaryColor : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          CraftArtworkBanner(
            category: category,
            height: 190,
            borderRadius: BorderRadius.circular(24),
          ),
          const SizedBox(height: 16),
          Text(
            category.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${category.region} • ${category.artisanCount} master artisans • ${category.estimatedHours}h path',
            style: theme.textTheme.bodySmall?.copyWith(
              color: category.primaryColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(category.description, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 20),

          // Cultural History
          _DetailCard(
            title: 'Cultural History',
            icon: Icons.account_balance_rounded,
            accentColor: category.primaryColor,
            child: Text(
              category.culturalHistory,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
          const SizedBox(height: 16),

          // Materials
          _DetailCard(
            title: 'Traditional Materials',
            icon: Icons.eco_outlined,
            accentColor: category.primaryColor,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: category.materials
                  .map(
                    (m) => Chip(
                      label: Text(m),
                      backgroundColor:
                          category.primaryColor.withValues(alpha: 0.12),
                      side: BorderSide.none,
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),

          // Tools
          _DetailCard(
            title: 'Artisan Tools',
            icon: Icons.build_outlined,
            accentColor: category.primaryColor,
            child: Column(
              children: category.tools
                  .map(
                    (tool) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.handyman_rounded,
                            size: 16,
                            color: category.primaryColor,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(tool, style: theme.textTheme.bodyMedium),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),

          // Techniques
          _DetailCard(
            title: 'Core Techniques',
            icon: Icons.auto_awesome_outlined,
            accentColor: category.primaryColor,
            child: Column(
              children: List.generate(category.techniques.length, (index) {
                final technique = category.techniques[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundColor:
                            category.primaryColor.withValues(alpha: 0.15),
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: category.primaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          technique,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 16),

          // Learning Opportunities
          _DetailCard(
            title: 'Learning Opportunities',
            icon: Icons.school_outlined,
            accentColor: category.primaryColor,
            child: Column(
              children: category.learningOpportunities.map((opp) {
                final isSaved = _savedOpportunities.contains(opp.title);
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        opp.title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${opp.format} • ${opp.duration}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Mentor: ${opp.mentorName} • ${opp.level}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: category.primaryColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () => _toggleOpportunity(opp),
                          style: FilledButton.styleFrom(
                            backgroundColor: isSaved
                                ? theme.colorScheme.secondary
                                : category.primaryColor,
                            foregroundColor: Colors.white,
                          ),
                          icon: Icon(
                            isSaved
                                ? Icons.check_circle_rounded
                                : Icons.download_for_offline_rounded,
                            size: 18,
                          ),
                          label: Text(
                            isSaved
                                ? 'Saved to Learning Plan'
                                : 'Start & Save Offline',
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: theme.colorScheme.outline.withValues(alpha: 0.22),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: accentColor),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
