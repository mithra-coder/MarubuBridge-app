import 'package:flutter/material.dart';
import '../domain/artisan.dart';

class ArtisanProfileScreen extends StatefulWidget {
  const ArtisanProfileScreen({
    super.key,
    required this.artisan,
    required this.isBookmarked,
    required this.onToggleBookmark,
  });

  final Artisan artisan;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;

  @override
  State<ArtisanProfileScreen> createState() => _ArtisanProfileScreenState();
}

class _ArtisanProfileScreenState extends State<ArtisanProfileScreen> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
  }

  void _handleBookmarkTap() {
    setState(() => _isBookmarked = !_isBookmarked);
    widget.onToggleBookmark();
  }

  void _requestMentorship(BuildContext context) {
    final artisan = widget.artisan;
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            artisan.mentorship.isAvailable
                ? 'Mentorship request saved offline for ${artisan.name}.'
                : '${artisan.name} is currently archiving lessons only.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final artisan = widget.artisan;

    return Scaffold(
      appBar: AppBar(
        title: Text(artisan.name),
        actions: [
          IconButton(
            onPressed: _handleBookmarkTap,
            tooltip: _isBookmarked ? 'Remove bookmark' : 'Bookmark artisan',
            icon: Icon(
              _isBookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: _isBookmarked ? artisan.accentColor : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          // Hero identity card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  artisan.accentColor,
                  artisan.accentColor.withValues(alpha: 0.78),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      child: Text(
                        artisan.initials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            artisan.name,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            artisan.craft,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.92),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 15,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  '${artisan.locationLabel} • ${artisan.yearsExperience} yrs',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.9),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    artisan.lineage,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // Biography
          _ProfileSection(
            title: 'Biography',
            icon: Icons.person_outline_rounded,
            child: Text(
              artisan.bio,
              style: theme.textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: 18),

          // Expertise & Specialties
          _ProfileSection(
            title: 'Core Expertise',
            icon: Icons.workspace_premium_outlined,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: artisan.specialties
                  .map(
                    (item) => Chip(
                      label: Text(item),
                      backgroundColor:
                          artisan.accentColor.withValues(alpha: 0.12),
                      side: BorderSide.none,
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 18),

          // Craft Skills
          _ProfileSection(
            title: 'Craft Skills',
            icon: Icons.handyman_outlined,
            child: Column(
              children: artisan.skills
                  .map(
                    (skill) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  skill.name,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                skill.levelLabel,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: artisan.accentColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: skill.proficiency,
                              minHeight: 7,
                              backgroundColor: theme.colorScheme.outline
                                  .withValues(alpha: 0.2),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                artisan.accentColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 18),

          // Experience & Tools
          _ProfileSection(
            title: 'Experience & Recognition',
            icon: Icons.history_edu_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...artisan.experienceHighlights.map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_circle_outline_rounded,
                          size: 18,
                          color: artisan.accentColor,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(entry, style: theme.textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Traditional Tools & Materials',
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: artisan.toolsAndMaterials
                      .map((tool) => Chip(label: Text(tool)))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Mentorship Information
          _ProfileSection(
            title: 'Mentorship Information',
            icon: Icons.diversity_3_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: artisan.mentorship.isAvailable
                            ? theme.colorScheme.secondaryContainer
                            : theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        artisan.mentorship.isAvailable
                            ? 'Accepting Mentees (${artisan.mentorship.activeMentees} active)'
                            : 'Currently Paused',
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _MentorshipRow(
                  label: 'Format',
                  value: artisan.mentorship.format,
                ),
                _MentorshipRow(
                  label: 'Cadence',
                  value: artisan.mentorship.cadence,
                ),
                _MentorshipRow(
                  label: 'Languages',
                  value: artisan.mentorship.languages.join(', '),
                ),
                _MentorshipRow(
                  label: 'Focus Areas',
                  value: artisan.mentorship.focusAreas.join(' • '),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _requestMentorship(context),
                    style: FilledButton.styleFrom(
                      backgroundColor: artisan.accentColor,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.handshake_rounded),
                    label: Text(
                      artisan.mentorship.isAvailable
                          ? 'Request Mentorship'
                          : 'Save to Mentorship Watchlist',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  const _ProfileSection({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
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
                Icon(icon, size: 20, color: theme.colorScheme.primary),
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

class _MentorshipRow extends StatelessWidget {
  const _MentorshipRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 92,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
