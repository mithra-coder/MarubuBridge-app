import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/storage/bookmark_store.dart';
import '../../../core/widgets/marabu_bridge_logo.dart';
import '../../../core/widgets/responsive_center.dart';
import '../../../core/widgets/section_header.dart';
import '../../artisans/domain/artisan.dart';
import '../../artisans/presentation/artisan_discovery_screen.dart';
import '../../artisans/presentation/artisan_profile_screen.dart';
import '../../bookmarks/presentation/bookmarks_screen.dart';
import '../../crafts/domain/craft_category.dart';
import '../../crafts/presentation/craft_categories_screen.dart';
import '../../crafts/presentation/craft_details_screen.dart';
import '../../heritage_stories/domain/heritage_story.dart';
import '../../heritage_stories/presentation/heritage_stories_screen.dart';
import '../../heritage_stories/presentation/heritage_story_reader_screen.dart';
import '../../learning/presentation/learning_hub_screen.dart';
import '../../mentorship/presentation/mentorship_screen.dart';
import '../../profile/domain/learning_progress.dart';
import '../../profile/domain/user_profile.dart';
import '../../profile/presentation/progress_dashboard_screen.dart';
import '../../profile/presentation/user_profile_screen.dart';
import '../../settings/domain/app_settings.dart';
import '../../settings/presentation/settings_screen.dart';
import '../domain/dashboard_models.dart';
import 'widgets/featured_artisans_section.dart';
import 'widgets/heritage_highlights_section.dart';
import 'widgets/learning_activities_section.dart';
import 'widgets/popular_crafts_section.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.bookmarkStore,
    required this.profileStore,
    required this.progressStore,
    required this.settingsStore,
  });

  final BookmarkStore bookmarkStore;
  final UserProfileStore profileStore;
  final LearningProgressStore progressStore;
  final AppSettingsStore settingsStore;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;
  String _searchQuery = '';

  Set<String> get _bookmarkedIds => widget.bookmarkStore.ids;
  Set<String> get _completedLessonIds => widget.progressStore.completedLessonIds;
  Map<String, int> get _bestQuizScores => widget.progressStore.bestQuizScores;

  void _toggleBookmark(String id) {
    widget.bookmarkStore.toggle(id);
  }

  void _toggleLessonComplete(String id) {
    widget.progressStore.toggleLessonComplete(id);
  }

  void _recordQuizScore(String quizId, int score) {
    widget.progressStore.recordQuizScore(quizId, score);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        widget.bookmarkStore,
        widget.progressStore,
      ]),
      builder: (context, _) => _buildScaffold(context),
    );
  }

  Widget _buildScaffold(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = ResponsiveBreakpoints.isWide(context);
    final query = _searchQuery.trim().toLowerCase();

    final artisans = kFeaturedArtisans
        .where((a) =>
            query.isEmpty ||
            a.name.toLowerCase().contains(query) ||
            a.craft.toLowerCase().contains(query) ||
            a.region.toLowerCase().contains(query))
        .toList();

    final crafts = kPopularCrafts
        .where((c) =>
            query.isEmpty ||
            c.name.toLowerCase().contains(query) ||
            c.origin.toLowerCase().contains(query))
        .toList();

    final activities = kLearningActivities
        .where((l) =>
            query.isEmpty ||
            l.title.toLowerCase().contains(query) ||
            l.mentorName.toLowerCase().contains(query))
        .toList();

    final highlights = kHeritageHighlights
        .where((h) =>
            query.isEmpty ||
            h.title.toLowerCase().contains(query) ||
            h.eraOrRegion.toLowerCase().contains(query))
        .toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        title: const Hero(
          tag: 'marabubridge-logo',
          child: Material(
            color: Colors.transparent,
            child: MarabuBridgeLogo(size: 32),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'My Profile',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => UserProfileScreen(
                    profileStore: widget.profileStore,
                    completedLessonIds: _completedLessonIds,
                    bestQuizScores: _bestQuizScores,
                    bookmarkCount: _bookmarkedIds.length,
                    onToggleLessonComplete: _toggleLessonComplete,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.person_outline_rounded),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SettingsScreen(
                    settingsStore: widget.settingsStore,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.settings_outlined),
          ),
          IconButton(
            tooltip: 'Learning Progress',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ProgressDashboardScreen(
                    completedLessonIds: _completedLessonIds,
                    bestQuizScores: _bestQuizScores,
                    bookmarkCount: _bookmarkedIds.length,
                    onToggleLessonComplete: _toggleLessonComplete,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.insights_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              avatar: const Icon(
                Icons.offline_pin_rounded,
                size: 16,
                color: AppTheme.leafGreen,
              ),
              label: Text(
                '${_bookmarkedIds.length} Saved',
                style: theme.textTheme.labelSmall,
              ),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          if (isWide) ...[
            NavigationRail(
              selectedIndex: _navIndex,
              onDestinationSelected: (index) =>
                  setState(() => _navIndex = index),
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.groups_outlined),
                  selectedIcon: Icon(Icons.groups_rounded),
                  label: Text('Artisans'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.school_outlined),
                  selectedIcon: Icon(Icons.school_rounded),
                  label: Text('Learn'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.handshake_outlined),
                  selectedIcon: Icon(Icons.handshake_rounded),
                  label: Text('Mentors'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.bookmark_outline_rounded),
                  selectedIcon: Icon(Icons.bookmark_rounded),
                  label: Text('Saved'),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
          ],
          Expanded(
            child: ResponsiveCenter(
              maxWidth: 1080,
              child: _navIndex == 0
                  ? ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              children: [
                // Cultural welcome banner
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppTheme.terracotta, AppTheme.indigoDye],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Vanakkam, Learner',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppTheme.turmericGold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Bridge Living Craft Traditions Today',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Continue your active lessons or explore master artisans and heritage stories offline.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.88),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Search bar across dashboard modules
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search artisans, crafts, lessons or stories...',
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
                const SizedBox(height: 24),

                // 1. Featured Artisans
                SectionHeader(
                  title: 'Featured Artisans',
                  subtitle: 'Master craftspeople sharing living lineages',
                  actionLabel: 'See all',
                  onActionPressed: () => setState(() => _navIndex = 1),
                ),
                const SizedBox(height: 12),
                if (artisans.isEmpty)
                  const _EmptyMatchNote(label: 'No matching artisans')
                else
                  FeaturedArtisansSection(
                    artisans: artisans,
                    bookmarkedIds: _bookmarkedIds,
                    onToggleBookmark: _toggleBookmark,
                    onArtisanTap: (a) {
                      final match = kArtisans.firstWhere(
                        (item) => item.id == a.id,
                        orElse: () => kArtisans.first,
                      );
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ArtisanProfileScreen(
                            artisan: match,
                            isBookmarked: _bookmarkedIds.contains(match.id),
                            onToggleBookmark: () => _toggleBookmark(match.id),
                          ),
                        ),
                      );
                    },
                  ),
                const SizedBox(height: 24),

                // 2. Popular Crafts
                SectionHeader(
                  title: 'Popular Crafts',
                  subtitle: 'Techniques, tools, and regional traditions',
                  actionLabel: 'Explore',
                  onActionPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => CraftCategoriesScreen(
                          bookmarkedIds: _bookmarkedIds,
                          onToggleBookmark: _toggleBookmark,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                if (crafts.isEmpty)
                  const _EmptyMatchNote(label: 'No matching crafts')
                else
                  PopularCraftsSection(
                    crafts: crafts,
                    bookmarkedIds: _bookmarkedIds,
                    onToggleBookmark: _toggleBookmark,
                    onCraftTap: (c) {
                      final match = kCraftCategoriesList.firstWhere(
                        (item) => item.id == c.id,
                        orElse: () => kCraftCategoriesList.first,
                      );
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => CraftDetailsScreen(
                            category: match,
                            isBookmarked: _bookmarkedIds.contains(match.id),
                            onToggleBookmark: () => _toggleBookmark(match.id),
                          ),
                        ),
                      );
                    },
                  ),
                const SizedBox(height: 24),

                // 3. Learning Activities
                SectionHeader(
                  title: 'Learning Activities',
                  subtitle: 'Pick up where you left off',
                  actionLabel: 'My lessons',
                  onActionPressed: () => setState(() => _navIndex = 2),
                ),
                const SizedBox(height: 12),
                if (activities.isEmpty)
                  const _EmptyMatchNote(label: 'No matching learning modules')
                else
                  LearningActivitiesSection(
                    activities: activities,
                    onActivityTap: (_) => setState(() => _navIndex = 2),
                  ),
                const SizedBox(height: 16),

                // 4. Heritage Highlights
                SectionHeader(
                  title: 'Heritage Highlights',
                  subtitle: 'Oral histories and cultural context',
                  actionLabel: 'All stories',
                  onActionPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => HeritageStoriesScreen(
                          bookmarkedIds: _bookmarkedIds,
                          onToggleBookmark: _toggleBookmark,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                if (highlights.isEmpty)
                  const _EmptyMatchNote(label: 'No matching heritage stories')
                else
                  HeritageHighlightsSection(
                    highlights: highlights,
                    bookmarkedIds: _bookmarkedIds,
                    onToggleBookmark: _toggleBookmark,
                    onHighlightTap: (h) {
                      final match = kHeritageStories.firstWhere(
                        (item) => item.id == h.id,
                        orElse: () => kHeritageStories.first,
                      );
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => HeritageStoryReaderScreen(
                            story: match,
                            isBookmarked: _bookmarkedIds.contains(match.id),
                            onToggleBookmark: () => _toggleBookmark(match.id),
                          ),
                        ),
                      );
                    },
                  ),
              ],
            )
          : _navIndex == 1
              ? ArtisanDiscoveryScreen(
                  bookmarkedIds: _bookmarkedIds,
                  onToggleBookmark: _toggleBookmark,
                )
              : _navIndex == 2
                  ? LearningHubScreen(
                      bookmarkedIds: _bookmarkedIds,
                      onToggleBookmark: _toggleBookmark,
                      completedLessonIds: _completedLessonIds,
                      onToggleLessonComplete: _toggleLessonComplete,
                      bestQuizScores: _bestQuizScores,
                      onQuizCompleted: _recordQuizScore,
                    )
                  : _navIndex == 3
                      ? MentorshipScreen(
                          bookmarkedIds: _bookmarkedIds,
                          onToggleBookmark: _toggleBookmark,
                        )
                      : BookmarksScreen(
                          bookmarkedIds: _bookmarkedIds,
                          onToggleBookmark: _toggleBookmark,
                          completedLessonIds: _completedLessonIds,
                          onToggleLessonComplete: _toggleLessonComplete,
                        ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (index) => setState(() => _navIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups_rounded),
            label: 'Artisans',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school_rounded),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.handshake_outlined),
            selectedIcon: Icon(Icons.handshake_rounded),
            label: 'Mentors',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
        ],
      ),
    );
  }
}

class _EmptyMatchNote extends StatelessWidget {
  const _EmptyMatchNote({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      ),
    );
  }
}
