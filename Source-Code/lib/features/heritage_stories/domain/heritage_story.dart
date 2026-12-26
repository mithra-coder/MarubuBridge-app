import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

class HeritageStory {
  const HeritageStory({
    required this.id,
    required this.title,
    required this.category,
    required this.eraOrRegion,
    required this.artisanName,
    required this.readTime,
    required this.summary,
    required this.paragraphs,
    required this.keyTakeaways,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String title;
  final String category;
  final String eraOrRegion;
  final String artisanName;
  final String readTime;
  final String summary;
  final List<String> paragraphs;
  final List<String> keyTakeaways;
  final Color accentColor;
  final IconData icon;
}

const List<String> kHeritageStoryCategories = [
  'All',
  'Traditional Knowledge',
  'Artisan Experience',
  'Cultural History',
];

const List<HeritageStory> kHeritageStories = [
  HeritageStory(
    id: 'story_1',
    title: 'Why Temple Borders Mirror Sacred Geometry',
    category: 'Cultural History',
    eraOrRegion: '14th Century • Tamil Nadu',
    artisanName: 'Meenakshi Ammal',
    readTime: '4 min read',
    summary:
        'Discover how weavers encoded temple gopuram silhouettes into silk borders using three-shuttle korvai joins.',
    paragraphs: [
      'Across Kanchipuram, silk borders were never purely decorative. Master weavers drew inspiration directly from stone temple towers, lotus friezes, and mythological birds.',
      'To keep contrasting border colors crisp without bleeding into the body warp, two weavers sit side-by-side and pass three shuttles in rhythm—an interlocking technique known as korvai.',
      'Each motif carries a blessing or seasonal memory passed down orally through weaver guilds for generations.',
    ],
    keyTakeaways: [
      'Korvai requires two coordinated weavers operating three shuttles.',
      'Temple gopuram triangles symbolize architectural balance and protection.',
      'Pure mulberry silk and silver-gilt zari age into deeper luster over decades.',
    ],
    accentColor: AppTheme.terracotta,
    icon: Icons.temple_hindu_rounded,
  ),
  HeritageStory(
    id: 'story_2',
    title: 'The Riverbed Clay of Monsoon Kilns',
    category: 'Traditional Knowledge',
    eraOrRegion: 'Oral History • Kerala',
    artisanName: 'Raghavan Nair',
    readTime: '5 min read',
    summary:
        'An intimate story of seasonal clay harvesting, wood-ash glazes, and community firing rituals.',
    paragraphs: [
      'Good pottery begins long before the kick wheel spins. After the monsoon recedes, potters in Mannar gather fine alluvial clay deposited along river bends.',
      'The clay is sun-dried, pounded, and tempered with sieved river sand so vessels survive thermal shock during open-pit wood-ash firing.',
      'Rather than synthetic glazes, potters rely on controlled smoke and rice-husk ash to seal pores naturally.',
    ],
    keyTakeaways: [
      'Post-monsoon riverbed silt gives terracotta its natural iron-rich warmth.',
      'River sand tempering prevents cracking during rapid kiln heating.',
      'Wood-ash and smoke reduction create breathable, food-safe surfaces.',
    ],
    accentColor: AppTheme.leafGreen,
    icon: Icons.menu_book_rounded,
  ),
  HeritageStory(
    id: 'story_3',
    title: 'Forty Years at the Pit Loom',
    category: 'Artisan Experience',
    eraOrRegion: 'Living Memoir • Kanchipuram',
    artisanName: 'Meenakshi Ammal',
    readTime: '6 min read',
    summary:
        'Meenakshi Ammal reflects on learning rhythm by ear, mentoring young weavers, and keeping handlooms alive.',
    paragraphs: [
      'When Meenakshi first sat beside her grandmother at fourteen, she was not given a shuttle—she listened to the cadence of the reed beating the weft.',
      'Over four decades, she has watched mechanized looms rise around the town, yet learners still travel to her courtyard to understand hand-tensioned silk.',
      'For her, teaching is not copying a pattern; it is training the hand to feel when silk tension is just right.',
    ],
    keyTakeaways: [
      'Apprenticeships begin by listening to loom rhythm and tension.',
      'Hand-tensioned pit looms adapt to humidity better than power looms.',
      'Community mentorship sustains livelihoods alongside heritage.',
    ],
    accentColor: AppTheme.indigoDye,
    icon: Icons.record_voice_over_rounded,
  ),
  HeritageStory(
    id: 'story_4',
    title: 'Fermented Indigo Vats & Dabu Mud',
    category: 'Traditional Knowledge',
    eraOrRegion: 'Desert Craft • Bagru, Rajasthan',
    artisanName: 'Abdul Rashid',
    readTime: '4 min read',
    summary:
        'How living bacterial indigo vats and black river-mud resist pastes create luminous water-wise textiles.',
    paragraphs: [
      'In Bagru, an indigo vat is treated like a living household member—fed with jaggery, lime, and cassia seeds to coax oxygen out of the dye bath.',
      'Before dipping cloth, artisans stamp a paste of black river clay, wheat chaff, and acacia gum called dabu, shielding motifs from the blue dye.',
      'Once sun-dried and washed, the mud washes back into the fields while crisp white and sky-blue patterns emerge.',
    ],
    keyTakeaways: [
      'Living indigo vats use natural fermentation instead of harsh chemicals.',
      'Dabu mud resist washes away cleanly without polluting groundwater.',
      'Multiple dips build deep midnight-blue tones.',
    ],
    accentColor: AppTheme.turmericGold,
    icon: Icons.water_drop_outlined,
  ),
];
