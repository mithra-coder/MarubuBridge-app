import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

/// Immutable model representing one cultural onboarding slide.
class OnboardingPageData {
  const OnboardingPageData({
    required this.badge,
    required this.title,
    required this.description,
    required this.craftHighlight,
    required this.primaryColor,
    required this.accentColor,
    required this.icon,
    required this.motifType,
  });

  final String badge;
  final String title;
  final String description;
  final String craftHighlight;
  final Color primaryColor;
  final Color accentColor;
  final IconData icon;
  final OnboardingMotif motifType;
}

enum OnboardingMotif {
  kolamWeave,
  potteryWheel,
  storyScroll,
  heritageBridge,
}

const List<OnboardingPageData> kOnboardingPages = [
  OnboardingPageData(
    badge: '01 • LIVING HERITAGE',
    title: 'Preserve Timeless\nArtisan Crafts',
    description:
        'Explore centuries-old handloom weaving, terracotta pottery, wood carving, and metalwork rooted in local culture.',
    craftHighlight: 'Handloom • Terracotta • Brasswork',
    primaryColor: AppTheme.terracotta,
    accentColor: AppTheme.turmericGold,
    icon: Icons.auto_awesome_mosaic_rounded,
    motifType: OnboardingMotif.kolamWeave,
  ),
  OnboardingPageData(
    badge: '02 • MASTER ARTISANS',
    title: 'Learn Directly\nfrom the Masters',
    description:
        'Follow step-by-step craft modules curated with regional master artisans and discover authentic techniques.',
    craftHighlight: 'Guided Lessons • Offline Ready',
    primaryColor: AppTheme.indigoDye,
    accentColor: AppTheme.turmericGold,
    icon: Icons.handyman_rounded,
    motifType: OnboardingMotif.potteryWheel,
  ),
  OnboardingPageData(
    badge: '03 • HERITAGE STORIES',
    title: 'Stories Woven\ninto Every Motif',
    description:
        'Uncover oral histories, natural dye secrets, and cultural symbolism behind every traditional creation.',
    craftHighlight: 'Oral Histories • Cultural Context',
    primaryColor: AppTheme.leafGreen,
    accentColor: AppTheme.turmericGold,
    icon: Icons.menu_book_rounded,
    motifType: OnboardingMotif.storyScroll,
  ),
  OnboardingPageData(
    badge: '04 • BRIDGE GENERATIONS',
    title: 'Carry Tradition\nForward Today',
    description:
        'Connect with mentors, bookmark techniques for offline practice, and track your craft milestones.',
    craftHighlight: 'Mentorship • Bookmarks • Progress',
    primaryColor: AppTheme.terracotta,
    accentColor: AppTheme.indigoDye,
    icon: Icons.diversity_3_rounded,
    motifType: OnboardingMotif.heritageBridge,
  ),
];
