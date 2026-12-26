import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

enum CraftArtworkStyle {
  handloomWeave,
  terracottaPottery,
  madhubaniFolk,
  bronzeCasting,
  indigoBlockPrint,
  rosewoodInlay,
}

class CraftLearningOpportunity {
  const CraftLearningOpportunity({
    required this.title,
    required this.format,
    required this.duration,
    required this.level,
    required this.mentorName,
  });

  final String title;
  final String format;
  final String duration;
  final String level;
  final String mentorName;

  Map<String, dynamic> toJson() => {
        'title': title,
        'format': format,
        'duration': duration,
        'level': level,
        'mentorName': mentorName,
      };

  factory CraftLearningOpportunity.fromJson(Map<String, dynamic> json) =>
      CraftLearningOpportunity(
        title: json['title'] as String,
        format: json['format'] as String,
        duration: json['duration'] as String,
        level: json['level'] as String,
        mentorName: json['mentorName'] as String,
      );
}

class CraftCategory {
  const CraftCategory({
    required this.id,
    required this.name,
    required this.tagline,
    required this.region,
    required this.difficulty,
    required this.description,
    required this.culturalHistory,
    required this.techniques,
    required this.materials,
    required this.tools,
    required this.learningOpportunities,
    required this.artisanCount,
    required this.estimatedHours,
    required this.artworkStyle,
    required this.primaryColor,
    required this.secondaryColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String tagline;
  final String region;
  final String difficulty;
  final String description;
  final String culturalHistory;
  final List<String> techniques;
  final List<String> materials;
  final List<String> tools;
  final List<CraftLearningOpportunity> learningOpportunities;
  final int artisanCount;
  final int estimatedHours;
  final CraftArtworkStyle artworkStyle;
  final Color primaryColor;
  final Color secondaryColor;
  final IconData icon;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'tagline': tagline,
        'region': region,
        'difficulty': difficulty,
        'description': description,
        'culturalHistory': culturalHistory,
        'techniques': techniques,
        'materials': materials,
        'tools': tools,
        'learningOpportunities':
            learningOpportunities.map((o) => o.toJson()).toList(),
        'artisanCount': artisanCount,
        'estimatedHours': estimatedHours,
        'artworkStyle': artworkStyle.name,
        'primaryColor': primaryColor.toARGB32(),
        'secondaryColor': secondaryColor.toARGB32(),
        'iconCodePoint': icon.codePoint,
      };

  factory CraftCategory.fromJson(Map<String, dynamic> json) => CraftCategory(
        id: json['id'] as String,
        name: json['name'] as String,
        tagline: json['tagline'] as String,
        region: json['region'] as String,
        difficulty: json['difficulty'] as String,
        description: json['description'] as String,
        culturalHistory: json['culturalHistory'] as String,
        techniques: List<String>.from(json['techniques'] as List),
        materials: List<String>.from(json['materials'] as List),
        tools: List<String>.from(json['tools'] as List),
        learningOpportunities: (json['learningOpportunities'] as List)
            .map((e) =>
                CraftLearningOpportunity.fromJson(e as Map<String, dynamic>))
            .toList(),
        artisanCount: (json['artisanCount'] as num).toInt(),
        estimatedHours: (json['estimatedHours'] as num).toInt(),
        artworkStyle: CraftArtworkStyle.values.firstWhere(
          (s) => s.name == json['artworkStyle'],
          orElse: () => CraftArtworkStyle.handloomWeave,
        ),
        primaryColor: Color((json['primaryColor'] as num).toInt()),
        secondaryColor: Color((json['secondaryColor'] as num).toInt()),
        icon: _iconFromStyle(
          CraftArtworkStyle.values.firstWhere(
            (s) => s.name == json['artworkStyle'],
            orElse: () => CraftArtworkStyle.handloomWeave,
          ),
        ),
      );

  static IconData _iconFromStyle(CraftArtworkStyle style) => switch (style) {
        CraftArtworkStyle.handloomWeave => Icons.grid_on_rounded,
        CraftArtworkStyle.terracottaPottery => Icons.blur_circular_rounded,
        CraftArtworkStyle.madhubaniFolk => Icons.palette_rounded,
        CraftArtworkStyle.bronzeCasting => Icons.local_fire_department_rounded,
        CraftArtworkStyle.indigoBlockPrint => Icons.auto_awesome_mosaic_rounded,
        CraftArtworkStyle.rosewoodInlay => Icons.carpenter_rounded,
      };
}

const List<String> kCraftDifficultyFilters = [
  'All',
  'Beginner',
  'Intermediate',
  'Advanced',
];

const List<CraftCategory> kCraftCategoriesList = [
  CraftCategory(
    id: 'craft_1',
    name: 'Handloom & Korvai Weaving',
    tagline: 'Interlocked silk borders & temple geometry',
    region: 'Kanchipuram, Tamil Nadu',
    difficulty: 'Intermediate',
    description:
        'A centuries-old pit-loom tradition where two weavers coordinate three shuttles to interlock contrasting silk borders with pure mulberry body threads and silver-gilt zari.',
    culturalHistory:
        'Flourishing under Chola and Vijayanagara patronage, Kanchipuram weaving evolved in temple towns where weavers translated stone gopuram silhouettes, peacocks, and rudraksha beads into heavy three-ply silk.',
    techniques: [
      'Three-Shuttle Korvai Interlock',
      'Petni Pallu Warp Joining',
      'Adai Pattern Drafting',
    ],
    materials: [
      'Three-Ply Mulberry Silk',
      'Pure Silver-Gilt Zari',
      'Turmeric & Lac Natural Dyes',
    ],
    tools: [
      'Throw-Shuttle Pit Loom',
      'Bamboo Reed & Heddles',
      'Three Wooden Shuttles',
      'Adai Harness Frame',
    ],
    learningOpportunities: [
      CraftLearningOpportunity(
        title: 'Foundations of Korvai Border Interlocking',
        format: 'Offline-Ready Video + Diagram Pack',
        duration: '6 hrs • 5 modules',
        level: 'Intermediate',
        mentorName: 'Meenakshi Ammal',
      ),
      CraftLearningOpportunity(
        title: 'Natural Turmeric & Lac Silk Dyeing',
        format: 'Guided Workshop & Recipe Notes',
        duration: '3 hrs • 3 modules',
        level: 'Beginner',
        mentorName: 'Meenakshi Ammal',
      ),
    ],
    artisanCount: 14,
    estimatedHours: 18,
    artworkStyle: CraftArtworkStyle.handloomWeave,
    primaryColor: AppTheme.terracotta,
    secondaryColor: AppTheme.turmericGold,
    icon: Icons.grid_on_rounded,
  ),
  CraftCategory(
    id: 'craft_2',
    name: 'Terracotta & Black Clay Pottery',
    tagline: 'Riverbed clay shaped on traditional kick wheels',
    region: 'Mannar, Kerala & Nizamabad, UP',
    difficulty: 'Beginner',
    description:
        'Alluvial clay is tempered with fine river sand, thrown on heavy stone or wooden wheels, burnished with smooth pebbles, and fired in wood-ash or smoke-reduction kilns.',
    culturalHistory:
        'From Indus Valley storage jars to temple lamps and monsoon-cooled water pots, Indian terracotta has anchored rural kitchens and ritual spaces for over four millennia.',
    techniques: [
      'Kick-Wheel Centering & Pulling',
      'Agate Pebble Burnishing',
      'Smoke-Reduction Kiln Firing',
    ],
    materials: [
      'Seasoned Riverbed Clay',
      'Fine River Sand Temper',
      'Wood Ash & Rice Husk',
    ],
    tools: [
      'Balanced Stone Kick Wheel',
      'Bamboo Ribbing Blades',
      'Wooden Paddle & Anvil',
      'Polishing Pebbles',
    ],
    learningOpportunities: [
      CraftLearningOpportunity(
        title: 'Centering Clay & Shaping Oil Lamps',
        format: 'Step-by-Step Video + Critique',
        duration: '5 hrs • 5 lessons',
        level: 'Beginner',
        mentorName: 'Raghavan Nair',
      ),
      CraftLearningOpportunity(
        title: 'Wood-Ash Glazing & Kiln Stacking',
        format: 'Field Audio + Firing Guide',
        duration: '4 hrs • 3 lessons',
        level: 'Intermediate',
        mentorName: 'Raghavan Nair',
      ),
    ],
    artisanCount: 11,
    estimatedHours: 12,
    artworkStyle: CraftArtworkStyle.terracottaPottery,
    primaryColor: AppTheme.indigoDye,
    secondaryColor: AppTheme.terracotta,
    icon: Icons.blur_circular_rounded,
  ),
  CraftCategory(
    id: 'craft_3',
    name: 'Madhubani & Mithila Folk Art',
    tagline: 'Symbolic linework with natural mineral pigments',
    region: 'Mithila, Bihar',
    difficulty: 'Beginner',
    description:
        'Rooted in ritual wall paintings of Bihar, Madhubani art uses hand-split bamboo nibs, double-line Kachni hatching, and vibrant botanical pigments bound with neem gum.',
    culturalHistory:
        'Traditionally painted by women on freshly plastered mud walls during weddings and harvests, Mithila painting preserves oral epics, ecological reverence, and geometric symmetry.',
    techniques: [
      'Kachni Fine Parallel Hatching',
      'Bharni Bold Pigment Filling',
      'Double-Line Ritual Borders',
    ],
    materials: [
      'Cow-Dung-Washed Handmade Paper',
      'Indigo, Turmeric & Lampblack',
      'Neem Gum & Milk Binder',
    ],
    tools: [
      'Hand-Split Bamboo Nibs',
      'Cotton-Wrapped Twigs',
      'Stone Pigment Mortar',
    ],
    learningOpportunities: [
      CraftLearningOpportunity(
        title: 'Mastering Double-Line Borders & Kachni',
        format: '1-on-1 Motif Review',
        duration: '4 hrs • 4 lessons',
        level: 'Beginner',
        mentorName: 'Saraswati Devi',
      ),
      CraftLearningOpportunity(
        title: 'Grinding & Binding Mineral Pigments',
        format: 'Illustrated Recipe Handbook',
        duration: '2.5 hrs • 3 lessons',
        level: 'Beginner',
        mentorName: 'Saraswati Devi',
      ),
    ],
    artisanCount: 16,
    estimatedHours: 10,
    artworkStyle: CraftArtworkStyle.madhubaniFolk,
    primaryColor: AppTheme.leafGreen,
    secondaryColor: AppTheme.turmericGold,
    icon: Icons.palette_rounded,
  ),
  CraftCategory(
    id: 'craft_4',
    name: 'Lost-Wax Bronze Casting',
    tagline: 'Chola-lineage Madhuchista Vidhana metalcraft',
    region: 'Swamimalai, Tamil Nadu',
    difficulty: 'Advanced',
    description:
        'Master Stapathis sculpt beeswax icons using traditional palm-leaf proportion grids, encase them in fine Cauvery clay, and cast molten panchaloha five-metal alloy.',
    culturalHistory:
        'Documented in ancient Shilpa Shastra treatises and perfected during the Chola dynasty, Swamimalai lost-wax casting produces one-of-a-kind bronze sculptures from a single broken clay mold.',
    techniques: [
      'Tala-Mana Proportion Measuring',
      'Beeswax & Resin Sculpting',
      'Venting & Panchaloha Pouring',
    ],
    materials: [
      'Pure Beeswax & Dammar Resin',
      'Cauvery Alluvial Clay',
      'Panchaloha Five-Metal Alloy',
    ],
    tools: [
      'Odiyal Measuring Palm Strips',
      'Heated Iron Modeling Spatulas',
      'Crucible Tongs & Pit Furnace',
      'Fine Steel Engraving Chisels',
    ],
    learningOpportunities: [
      CraftLearningOpportunity(
        title: 'Shilpa Shastra Proportion Grids',
        format: 'Structured Lineage Curriculum',
        duration: '8 hrs • 6 lessons',
        level: 'Advanced',
        mentorName: 'Senthil Nathan',
      ),
    ],
    artisanCount: 7,
    estimatedHours: 26,
    artworkStyle: CraftArtworkStyle.bronzeCasting,
    primaryColor: Color(0xFF8C5A1B),
    secondaryColor: AppTheme.turmericGold,
    icon: Icons.local_fire_department_rounded,
  ),
  CraftCategory(
    id: 'craft_5',
    name: 'Natural Indigo Block Printing',
    tagline: 'Dabu mud-resist & carved teakwood stamps',
    region: 'Bagru, Rajasthan',
    difficulty: 'Beginner',
    description:
        'Artisans hand-stamp black river-mud resist paste onto unbleached cotton with carved teak blocks before dipping textiles into living fermented indigo vats.',
    culturalHistory:
        'Practiced by the Chhipa community along seasonal desert riverbeds, Bagru printing pairs water-wise mud resists with botanical dyes from indigo, pomegranate rind, and madder root.',
    techniques: [
      'Dabu Mud-Resist Stamping',
      'Multi-Block Pattern Registration',
      'Fermented Indigo Vat Dipping',
    ],
    materials: [
      'Unbleached Handspun Cotton',
      'Black Clay, Lime & Gum Paste',
      'Fermented Natural Indigo',
    ],
    tools: [
      'Hand-Carved Teakwood Blocks',
      'Padded Printing Table',
      'Bamboo Dye Sieve Tray',
    ],
    learningOpportunities: [
      CraftLearningOpportunity(
        title: 'Carved Block Alignment & Dabu Paste',
        format: 'Offline Practice Kit Guide',
        duration: '5 hrs • 4 lessons',
        level: 'Beginner',
        mentorName: 'Abdul Rashid',
      ),
    ],
    artisanCount: 12,
    estimatedHours: 14,
    artworkStyle: CraftArtworkStyle.indigoBlockPrint,
    primaryColor: AppTheme.indigoDye,
    secondaryColor: Color(0xFF4D7EA8),
    icon: Icons.auto_awesome_mosaic_rounded,
  ),
  CraftCategory(
    id: 'craft_6',
    name: 'Rosewood Marquetry & Inlay',
    tagline: 'Precision hand-cut natural wood veneers',
    region: 'Mysuru, Karnataka',
    difficulty: 'Intermediate',
    description:
        'Intricate pastoral scenes and geometric borders are crafted by fret-sawing contrasting natural woods and inlaying them seamlessly into seasoned Mysuru rosewood.',
    culturalHistory:
        'Patronized by the Wadiyar court of Mysuru, local woodworkers replaced ivory inlay with sustainably sourced contrasting timber species to create luminous pictorial panels.',
    techniques: [
      'Fret-Saw Veneer Cutting',
      'Chisel Recess Mortising',
      'Traditional Shellac French Polish',
    ],
    materials: [
      'Seasoned Mysuru Rosewood',
      'Contrasting Natural Veneers',
      'Natural Shellac & Sandpaper',
    ],
    tools: [
      'Jeweler Fret Saw',
      'Micro Carving Gouges',
      'Marking Gauge & Mallet',
    ],
    learningOpportunities: [
      CraftLearningOpportunity(
        title: 'Geometric Marquetry & Veneer Joinery',
        format: 'Project-Based Feedback',
        duration: '7 hrs • 5 lessons',
        level: 'Intermediate',
        mentorName: 'Devika Gowda',
      ),
    ],
    artisanCount: 9,
    estimatedHours: 16,
    artworkStyle: CraftArtworkStyle.rosewoodInlay,
    primaryColor: Color(0xFF5D3A29),
    secondaryColor: AppTheme.terracotta,
    icon: Icons.carpenter_rounded,
  ),
];
