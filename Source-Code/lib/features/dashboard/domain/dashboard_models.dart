import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

class ArtisanSummary {
  const ArtisanSummary({
    required this.id,
    required this.name,
    required this.craft,
    required this.region,
    required this.yearsExperience,
    required this.accentColor,
    required this.initials,
  });

  final String id;
  final String name;
  final String craft;
  final String region;
  final int yearsExperience;
  final Color accentColor;
  final String initials;
}

class CraftSummary {
  const CraftSummary({
    required this.id,
    required this.name,
    required this.origin,
    required this.difficulty,
    required this.icon,
    required this.accentColor,
  });

  final String id;
  final String name;
  final String origin;
  final String difficulty;
  final IconData icon;
  final Color accentColor;
}

class LearningActivity {
  const LearningActivity({
    required this.id,
    required this.title,
    required this.mentorName,
    required this.completedLessons,
    required this.totalLessons,
    required this.durationLabel,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String mentorName;
  final int completedLessons;
  final int totalLessons;
  final String durationLabel;
  final Color accentColor;

  double get progress => totalLessons == 0 ? 0 : completedLessons / totalLessons;
}

class HeritageHighlight {
  const HeritageHighlight({
    required this.id,
    required this.title,
    required this.eraOrRegion,
    required this.summary,
    required this.readTime,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String title;
  final String eraOrRegion;
  final String summary;
  final String readTime;
  final Color accentColor;
  final IconData icon;
}

const List<ArtisanSummary> kFeaturedArtisans = [
  ArtisanSummary(
    id: 'art_1',
    name: 'Meenakshi Ammal',
    craft: 'Kanjeevaram Silk Weaving',
    region: 'Kanchipuram, TN',
    yearsExperience: 34,
    accentColor: AppTheme.terracotta,
    initials: 'MA',
  ),
  ArtisanSummary(
    id: 'art_2',
    name: 'Raghavan Nair',
    craft: 'Terracotta Pottery',
    region: 'Mannar, KL',
    yearsExperience: 28,
    accentColor: AppTheme.indigoDye,
    initials: 'RN',
  ),
  ArtisanSummary(
    id: 'art_3',
    name: 'Saraswati Devi',
    craft: 'Madhubani Folk Art',
    region: 'Mithila, BR',
    yearsExperience: 22,
    accentColor: AppTheme.leafGreen,
    initials: 'SD',
  ),
];

const List<CraftSummary> kPopularCrafts = [
  CraftSummary(
    id: 'craft_1',
    name: 'Handloom Korvai Weave',
    origin: 'Kanchipuram',
    difficulty: 'Intermediate',
    icon: Icons.grid_on_rounded,
    accentColor: AppTheme.terracotta,
  ),
  CraftSummary(
    id: 'craft_2',
    name: 'Black Clay Wheel Turning',
    origin: 'Nizamabad',
    difficulty: 'Beginner',
    icon: Icons.blur_circular_rounded,
    accentColor: AppTheme.indigoDye,
  ),
  CraftSummary(
    id: 'craft_3',
    name: 'Lost-Wax Bronze Casting',
    origin: 'Swamimalai',
    difficulty: 'Advanced',
    icon: Icons.local_fire_department_rounded,
    accentColor: AppTheme.turmericGold,
  ),
  CraftSummary(
    id: 'craft_4',
    name: 'Natural Indigo Block Print',
    origin: 'Bagru',
    difficulty: 'Beginner',
    icon: Icons.palette_rounded,
    accentColor: AppTheme.leafGreen,
  ),
];

const List<LearningActivity> kLearningActivities = [
  LearningActivity(
    id: 'learn_1',
    title: 'Preparing Natural Turmeric & Indigo Dyes',
    mentorName: 'With Meenakshi Ammal',
    completedLessons: 4,
    totalLessons: 6,
    durationLabel: '25 min left',
    accentColor: AppTheme.turmericGold,
  ),
  LearningActivity(
    id: 'learn_2',
    title: 'Centering Clay & Shaping Traditional Lamps',
    mentorName: 'With Raghavan Nair',
    completedLessons: 2,
    totalLessons: 5,
    durationLabel: '40 min left',
    accentColor: AppTheme.indigoDye,
  ),
];

const List<HeritageHighlight> kHeritageHighlights = [
  HeritageHighlight(
    id: 'story_1',
    title: 'Why Temple Borders Mirror Sacred Geometry',
    eraOrRegion: '14th Century • Tamil Nadu',
    summary:
        'Discover how weavers encoded temple gopuram silhouettes into silk borders using three-shuttle korvai joins.',
    readTime: '4 min read',
    accentColor: AppTheme.terracotta,
    icon: Icons.temple_hindu_rounded,
  ),
  HeritageHighlight(
    id: 'story_2',
    title: 'The Riverbed Clay of Monsoon Kilns',
    eraOrRegion: 'Oral History • Kerala',
    summary:
        'An intimate story of seasonal clay harvesting, wood-ash glazes, and community firing rituals.',
    readTime: '5 min read',
    accentColor: AppTheme.leafGreen,
    icon: Icons.menu_book_rounded,
  ),
];
