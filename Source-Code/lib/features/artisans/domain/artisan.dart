import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

class ArtisanSkill {
  const ArtisanSkill({
    required this.name,
    required this.levelLabel,
    required this.proficiency,
  });

  final String name;
  final String levelLabel;
  final double proficiency;

  Map<String, dynamic> toJson() => {
        'name': name,
        'levelLabel': levelLabel,
        'proficiency': proficiency,
      };

  factory ArtisanSkill.fromJson(Map<String, dynamic> json) => ArtisanSkill(
        name: json['name'] as String,
        levelLabel: json['levelLabel'] as String,
        proficiency: (json['proficiency'] as num).toDouble(),
      );
}

class MentorshipInfo {
  const MentorshipInfo({
    required this.isAvailable,
    required this.format,
    required this.cadence,
    required this.languages,
    required this.focusAreas,
    required this.activeMentees,
  });

  final bool isAvailable;
  final String format;
  final String cadence;
  final List<String> languages;
  final List<String> focusAreas;
  final int activeMentees;

  Map<String, dynamic> toJson() => {
        'isAvailable': isAvailable,
        'format': format,
        'cadence': cadence,
        'languages': languages,
        'focusAreas': focusAreas,
        'activeMentees': activeMentees,
      };

  factory MentorshipInfo.fromJson(Map<String, dynamic> json) => MentorshipInfo(
        isAvailable: json['isAvailable'] as bool,
        format: json['format'] as String,
        cadence: json['cadence'] as String,
        languages: List<String>.from(json['languages'] as List),
        focusAreas: List<String>.from(json['focusAreas'] as List),
        activeMentees: (json['activeMentees'] as num).toInt(),
      );
}

class Artisan {
  const Artisan({
    required this.id,
    required this.name,
    required this.craft,
    required this.craftCategory,
    required this.city,
    required this.state,
    required this.yearsExperience,
    required this.lineage,
    required this.bio,
    required this.specialties,
    required this.skills,
    required this.experienceHighlights,
    required this.toolsAndMaterials,
    required this.mentorship,
    required this.initials,
    required this.accentColor,
  });

  final String id;
  final String name;
  final String craft;
  final String craftCategory;
  final String city;
  final String state;
  final int yearsExperience;
  final String lineage;
  final String bio;
  final List<String> specialties;
  final List<ArtisanSkill> skills;
  final List<String> experienceHighlights;
  final List<String> toolsAndMaterials;
  final MentorshipInfo mentorship;
  final String initials;
  final Color accentColor;

  String get locationLabel => '$city, $state';
  bool get isAvailableForMentorship => mentorship.isAvailable;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'craft': craft,
        'craftCategory': craftCategory,
        'city': city,
        'state': state,
        'yearsExperience': yearsExperience,
        'lineage': lineage,
        'bio': bio,
        'specialties': specialties,
        'skills': skills.map((s) => s.toJson()).toList(),
        'experienceHighlights': experienceHighlights,
        'toolsAndMaterials': toolsAndMaterials,
        'mentorship': mentorship.toJson(),
        'initials': initials,
        'accentColor': accentColor.toARGB32(),
      };

  factory Artisan.fromJson(Map<String, dynamic> json) => Artisan(
        id: json['id'] as String,
        name: json['name'] as String,
        craft: json['craft'] as String,
        craftCategory: json['craftCategory'] as String,
        city: json['city'] as String,
        state: json['state'] as String,
        yearsExperience: (json['yearsExperience'] as num).toInt(),
        lineage: json['lineage'] as String,
        bio: json['bio'] as String,
        specialties: List<String>.from(json['specialties'] as List),
        skills: (json['skills'] as List)
            .map((e) => ArtisanSkill.fromJson(e as Map<String, dynamic>))
            .toList(),
        experienceHighlights:
            List<String>.from(json['experienceHighlights'] as List),
        toolsAndMaterials:
            List<String>.from(json['toolsAndMaterials'] as List),
        mentorship: MentorshipInfo.fromJson(
          json['mentorship'] as Map<String, dynamic>,
        ),
        initials: json['initials'] as String,
        accentColor: Color((json['accentColor'] as num).toInt()),
      );
}

const List<String> kCraftCategories = [
  'All',
  'Weaving',
  'Pottery',
  'Folk Art',
  'Metalwork',
  'Block Print',
  'Woodwork',
];

const List<String> kLocationStates = [
  'All Locations',
  'Tamil Nadu',
  'Kerala',
  'Bihar',
  'Rajasthan',
  'Karnataka',
];

const List<Artisan> kArtisans = [
  Artisan(
    id: 'art_1',
    name: 'Meenakshi Ammal',
    craft: 'Kanjeevaram Silk Weaving',
    craftCategory: 'Weaving',
    city: 'Kanchipuram',
    state: 'Tamil Nadu',
    yearsExperience: 34,
    lineage: '4th-generation Korvai weaver',
    bio:
        'Meenakshi Ammal learned pit-loom weaving at age fourteen beside her grandmother in Kanchipuram. Over three decades, she has preserved rare three-shuttle korvai border joins, temple gopuram motifs, and natural botanical silk dyeing techniques.',
    specialties: ['Korvai Join', 'Zari Border', 'Natural Dye'],
    skills: [
      ArtisanSkill(
          name: 'Three-Shuttle Korvai Weaving',
          levelLabel: 'Master',
          proficiency: 0.98),
      ArtisanSkill(
          name: 'Pure Mulberry & Zari Drafting',
          levelLabel: 'Master',
          proficiency: 0.95),
      ArtisanSkill(
          name: 'Turmeric & Lac Natural Dyeing',
          levelLabel: 'Advanced',
          proficiency: 0.88),
    ],
    experienceHighlights: [
      '34 years leading a 6-loom family weaving workshop in Kanchipuram',
      'Trained 18 younger weavers in traditional korvai interlocking joins',
      'Featured in South Indian Handloom Heritage Archive (2021)',
    ],
    toolsAndMaterials: [
      'Throw-shuttle Pit Loom',
      'Mulberry Silk Yarn',
      'Silver-Gilt Zari',
      'Bamboo Reed',
    ],
    mentorship: MentorshipInfo(
      isAvailable: true,
      format: 'Guided Video Modules & Weekly Feedback',
      cadence: '2 sessions / month',
      languages: ['Tamil', 'English'],
      focusAreas: ['Loom Setup', 'Border Motif Drafting', 'Color Harmony'],
      activeMentees: 4,
    ),
    initials: 'MA',
    accentColor: AppTheme.terracotta,
  ),
  Artisan(
    id: 'art_2',
    name: 'Raghavan Nair',
    craft: 'Terracotta Pottery',
    craftCategory: 'Pottery',
    city: 'Mannar',
    state: 'Kerala',
    yearsExperience: 28,
    lineage: '3rd-generation wheel potter',
    bio:
        'Raghavan Nair works with alluvial riverbed clay harvested after the monsoon. His workshop produces traditional oil lamps, water-cooling vessels, and acoustic temple bells fired in wood-ash kilns.',
    specialties: ['Wheel Throwing', 'Ash Glaze', 'Kiln Firing'],
    skills: [
      ArtisanSkill(
          name: 'Kick-Wheel Centering & Throwing',
          levelLabel: 'Master',
          proficiency: 0.96),
      ArtisanSkill(
          name: 'Riverbed Clay Conditioning',
          levelLabel: 'Master',
          proficiency: 0.92),
      ArtisanSkill(
          name: 'Wood-Ash Kiln Temperature Control',
          levelLabel: 'Advanced',
          proficiency: 0.87),
    ],
    experienceHighlights: [
      '28 years of continuous studio production in Mannar, Kerala',
      'Restored traditional community kiln firing practices with local youth',
      'Conducted 40+ hands-on terracotta workshops across South India',
    ],
    toolsAndMaterials: [
      'Traditional Kick Wheel',
      'Riverbed Red Clay',
      'Rice Husk & Wood Ash',
      'Bamboo Ribbing Tools',
    ],
    mentorship: MentorshipInfo(
      isAvailable: true,
      format: 'Step-by-Step Practice Critiques',
      cadence: 'Weekly async review',
      languages: ['Malayalam', 'English'],
      focusAreas: ['Clay Wedging', 'Symmetrical Lamps', 'Drying & Firing'],
      activeMentees: 3,
    ),
    initials: 'RN',
    accentColor: AppTheme.indigoDye,
  ),
  Artisan(
    id: 'art_3',
    name: 'Saraswati Devi',
    craft: 'Madhubani Folk Art',
    craftCategory: 'Folk Art',
    city: 'Mithila',
    state: 'Bihar',
    yearsExperience: 22,
    lineage: 'Mithila Bharni & Kachni tradition',
    bio:
        'Saraswati Devi paints intricate Mithila narratives using hand-split bamboo nibs and natural pigments ground from indigo, turmeric, lampblack, and flower petals on cow-dung-washed handmade paper.',
    specialties: ['Kachni Linework', 'Mineral Pigments', 'Mythology'],
    skills: [
      ArtisanSkill(
          name: 'Kachni Fine Hatching', levelLabel: 'Master', proficiency: 0.97),
      ArtisanSkill(
          name: 'Natural Pigment Preparation',
          levelLabel: 'Master',
          proficiency: 0.90),
      ArtisanSkill(
          name: 'Symbolic Border Composition',
          levelLabel: 'Advanced',
          proficiency: 0.89),
    ],
    experienceHighlights: [
      '22 years preserving Mithila wall and paper painting traditions',
      'Co-founded a women-led rural artisan collective in Bihar',
      'Documented 60+ traditional folk motifs for digital preservation',
    ],
    toolsAndMaterials: [
      'Split Bamboo Nibs',
      'Handmade Cotton Paper',
      'Indigo & Ochre Pigments',
      'Neem Gum Binder',
    ],
    mentorship: MentorshipInfo(
      isAvailable: true,
      format: '1-on-1 Motif Review & Storytelling',
      cadence: 'Bi-weekly sessions',
      languages: ['Hindi', 'Maithili', 'English'],
      focusAreas: ['Double-Line Borders', 'Natural Binders', 'Story Layout'],
      activeMentees: 5,
    ),
    initials: 'SD',
    accentColor: AppTheme.leafGreen,
  ),
  Artisan(
    id: 'art_4',
    name: 'Senthil Nathan',
    craft: 'Lost-Wax Bronze Casting',
    craftCategory: 'Metalwork',
    city: 'Swamimalai',
    state: 'Tamil Nadu',
    yearsExperience: 31,
    lineage: 'Chola-style Stapathi lineage',
    bio:
        'Following ancient Shilpa Shastra proportions, Senthil Nathan sculpts beeswax models, encases them in fine alluvial clay from the Cauvery basin, and casts enduring panchaloha bronze icons.',
    specialties: ['Beeswax Modeling', 'Panchaloha', 'Chiseling'],
    skills: [
      ArtisanSkill(
          name: 'Beeswax Iconography Sculpting',
          levelLabel: 'Master',
          proficiency: 0.96),
      ArtisanSkill(
          name: 'Cauvery Clay Mold Layering',
          levelLabel: 'Master',
          proficiency: 0.94),
      ArtisanSkill(
          name: 'Post-Cast Fine Chiseling',
          levelLabel: 'Advanced',
          proficiency: 0.91),
    ],
    experienceHighlights: [
      '31 years practicing Chola-lineage lost-wax bronze casting',
      'Apprenticed under senior Stapathi masters in Swamimalai',
      'Mentored 9 apprentices through full 5-metal casting cycles',
    ],
    toolsAndMaterials: [
      'Beeswax & Dammar Resin',
      'Cauvery Alluvial Clay',
      'Panchaloha Alloy',
      'Hand Engraving Chisels',
    ],
    mentorship: MentorshipInfo(
      isAvailable: true,
      format: 'Structured Lineage Curriculum',
      cadence: 'Monthly masterclass',
      languages: ['Tamil', 'English'],
      focusAreas: ['Proportion Grids', 'Wax Carving', 'Mold Venting'],
      activeMentees: 2,
    ),
    initials: 'SN',
    accentColor: AppTheme.turmericGold,
  ),
  Artisan(
    id: 'art_5',
    name: 'Abdul Rashid',
    craft: 'Natural Indigo Block Print',
    craftCategory: 'Block Print',
    city: 'Bagru',
    state: 'Rajasthan',
    yearsExperience: 19,
    lineage: 'Chhipa community dabu printer',
    bio:
        'Abdul Rashid practices mud-resist dabu block printing using hand-carved teakwood blocks, black river mud paste, and living fermented indigo vats.',
    specialties: ['Dabu Resist', 'Indigo Vat', 'Teak Blocks'],
    skills: [
      ArtisanSkill(
          name: 'Multi-Block Registration',
          levelLabel: 'Master',
          proficiency: 0.93),
      ArtisanSkill(
          name: 'Fermented Indigo Vat Care',
          levelLabel: 'Advanced',
          proficiency: 0.88),
      ArtisanSkill(
          name: 'Dabu Mud Paste Formulation',
          levelLabel: 'Master',
          proficiency: 0.91),
    ],
    experienceHighlights: [
      '19 years running a natural-dye printing karkhana in Bagru',
      'Transitioned workshop to 100% rainwater-harvested dye rinsing',
    ],
    toolsAndMaterials: [
      'Hand-Carved Teak Blocks',
      'Black Clay & Gum Resist',
      'Natural Indigo Vat',
      'Unbleached Cotton',
    ],
    mentorship: MentorshipInfo(
      isAvailable: false,
      format: 'Recorded Archive & Craft Notes',
      cadence: 'Currently paused for seasonal production',
      languages: ['Hindi', 'Urdu'],
      focusAreas: ['Block Alignment', 'Natural Indigo Reduction'],
      activeMentees: 0,
    ),
    initials: 'AR',
    accentColor: AppTheme.indigoDye,
  ),
  Artisan(
    id: 'art_6',
    name: 'Devika Gowda',
    craft: 'Rosewood Inlay Craft',
    craftCategory: 'Woodwork',
    city: 'Mysuru',
    state: 'Karnataka',
    yearsExperience: 16,
    lineage: 'Mysuru marquetry guild',
    bio:
        'Devika Gowda creates architectural panels and heirloom boxes by hand-cutting and inlaying contrasting natural wood veneers into seasoned rosewood.',
    specialties: ['Marquetry', 'Hand Carving', 'Shellac Finish'],
    skills: [
      ArtisanSkill(
          name: 'Precision Fret-Saw Inlay',
          levelLabel: 'Master',
          proficiency: 0.92),
      ArtisanSkill(
          name: 'Natural Wood Tone Matching',
          levelLabel: 'Advanced',
          proficiency: 0.87),
      ArtisanSkill(
          name: 'Traditional French Polish',
          levelLabel: 'Advanced',
          proficiency: 0.85),
    ],
    experienceHighlights: [
      '16 years crafting heritage marquetry panels in Mysuru',
      'Leads sustainable reclaimed-veneer design workshops',
    ],
    toolsAndMaterials: [
      'Fine Fret Saw',
      'Seasoned Veneers',
      'Carving Gouges',
      'Natural Shellac',
    ],
    mentorship: MentorshipInfo(
      isAvailable: true,
      format: 'Project-Based Feedback',
      cadence: 'Bi-weekly check-ins',
      languages: ['Kannada', 'English'],
      focusAreas: ['Pattern Transfer', 'Joinery Tolerances', 'Finishing'],
      activeMentees: 3,
    ),
    initials: 'DG',
    accentColor: AppTheme.terracotta,
  ),
];
