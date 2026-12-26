import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

class BeginnerGuide {
  const BeginnerGuide({
    required this.id,
    required this.title,
    required this.craftCategory,
    required this.readMinutes,
    required this.summary,
    required this.steps,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String title;
  final String craftCategory;
  final int readMinutes;
  final String summary;
  final List<String> steps;
  final Color accentColor;
  final IconData icon;
}

class LessonStep {
  const LessonStep({
    required this.title,
    required this.instruction,
    required this.durationNote,
  });

  final String title;
  final String instruction;
  final String durationNote;

  Map<String, dynamic> toJson() => {
        'title': title,
        'instruction': instruction,
        'durationNote': durationNote,
      };

  factory LessonStep.fromJson(Map<String, dynamic> json) => LessonStep(
        title: json['title'] as String,
        instruction: json['instruction'] as String,
        durationNote: json['durationNote'] as String,
      );
}

class CraftLesson {
  const CraftLesson({
    required this.id,
    required this.title,
    required this.category,
    required this.skillLevel,
    required this.mentorName,
    required this.durationLabel,
    required this.summary,
    required this.instructions,
    required this.learningObjectives,
    required this.materials,
    required this.steps,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String category;
  final String skillLevel;
  final String mentorName;
  final String durationLabel;
  final String summary;
  final String instructions;
  final List<String> learningObjectives;
  final List<String> materials;
  final List<LessonStep> steps;
  final Color accentColor;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'skillLevel': skillLevel,
        'mentorName': mentorName,
        'durationLabel': durationLabel,
        'summary': summary,
        'instructions': instructions,
        'learningObjectives': learningObjectives,
        'materials': materials,
        'steps': steps.map((s) => s.toJson()).toList(),
        'accentColor': accentColor.toARGB32(),
      };

  factory CraftLesson.fromJson(Map<String, dynamic> json) => CraftLesson(
        id: json['id'] as String,
        title: json['title'] as String,
        category: json['category'] as String,
        skillLevel: json['skillLevel'] as String,
        mentorName: json['mentorName'] as String,
        durationLabel: json['durationLabel'] as String,
        summary: json['summary'] as String,
        instructions: json['instructions'] as String,
        learningObjectives:
            List<String>.from(json['learningObjectives'] as List),
        materials: List<String>.from(json['materials'] as List),
        steps: (json['steps'] as List)
            .map((e) => LessonStep.fromJson(e as Map<String, dynamic>))
            .toList(),
        accentColor: Color((json['accentColor'] as num).toInt()),
      );
}

const List<String> kLearningCategories = [
  'All',
  'Weaving',
  'Pottery',
  'Folk Art',
  'Metalwork',
  'Natural Dyes',
];

const List<String> kSkillLevels = [
  'All',
  'Beginner',
  'Intermediate',
  'Advanced',
];

const List<BeginnerGuide> kBeginnerGuides = [
  BeginnerGuide(
    id: 'guide_1',
    title: 'Starter Kit: Natural Turmeric & Indigo Dyes',
    craftCategory: 'Natural Dyes',
    readMinutes: 5,
    summary:
        'Learn how to scour cotton yarn, prepare a gentle alum mordant, and test safe botanical dye baths.',
    steps: [
      'Wash unbleached cotton in mild soda ash water to remove natural waxes.',
      'Simmer with 10% alum by fabric weight for 45 minutes as a safe mordant.',
      'Steep dried turmeric root or indigo paste at low heat and air-dry in shade.',
    ],
    accentColor: AppTheme.turmericGold,
    icon: Icons.science_outlined,
  ),
  BeginnerGuide(
    id: 'guide_2',
    title: 'Wedging & Conditioning Riverbed Clay',
    craftCategory: 'Pottery',
    readMinutes: 4,
    summary:
        'Remove air pockets and balance moisture before centering clay on a traditional kick wheel.',
    steps: [
      'Sieve dry riverbed silt and mix with 15% fine river sand.',
      'Knead using spiral wedging on a porous plaster or wood slab.',
      'Rest conditioned clay under a damp cotton cloth for 12 hours.',
    ],
    accentColor: AppTheme.indigoDye,
    icon: Icons.blur_circular_rounded,
  ),
  BeginnerGuide(
    id: 'guide_3',
    title: 'Reading Double-Line Madhubani Borders',
    craftCategory: 'Folk Art',
    readMinutes: 4,
    summary:
        'Build steady hand control using split bamboo nibs and symmetrical border grids.',
    steps: [
      'Rule light pencil margins around handmade cotton paper.',
      'Draw parallel double lines with slow, continuous wrist motion.',
      'Fill inner spaces with rhythmic Kachni hatching lines.',
    ],
    accentColor: AppTheme.leafGreen,
    icon: Icons.brush_rounded,
  ),
];

const List<CraftLesson> kCraftLessons = [
  CraftLesson(
    id: 'learn_1',
    title: 'Preparing Natural Turmeric & Indigo Dyes',
    category: 'Natural Dyes',
    skillLevel: 'Beginner',
    mentorName: 'Meenakshi Ammal',
    durationLabel: '35 min',
    summary:
        'Hands-on walkthrough of scouring, alum mordanting, and layering botanical yellow and indigo baths.',
    instructions:
        'Work in a well-ventilated space using dedicated stainless-steel or clay dye pots. Keep water temperature below a rolling boil to protect plant pigments and fiber strength.',
    learningObjectives: [
      'Scour raw cotton yarn so natural dyes bond evenly.',
      'Calculate and apply a 10% alum + myrobalan mordant bath.',
      'Layer turmeric yellow and fermented indigo to achieve deep forest green.',
    ],
    materials: [
      'Unbleached Cotton Skein (100g)',
      'Dried Turmeric Powder (25g)',
      'Natural Indigo Paste',
      'Alum & Myrobalan Powder',
      'Wooden Stirring Rod',
    ],
    steps: [
      LessonStep(
        title: 'Scour the Cotton Yarn',
        instruction:
            'Simmer the yarn in water with 1 tsp mild washing soda for 30 minutes, then rinse thoroughly in cool water.',
        durationNote: '10 min active',
      ),
      LessonStep(
        title: 'Apply Natural Mordant',
        instruction:
            'Dissolve 10g alum in warm water, submerge damp yarn for 45 minutes, and gently squeeze without wringing.',
        durationNote: '10 min active',
      ),
      LessonStep(
        title: 'Steep & Layer Botanical Baths',
        instruction:
            'Dip mordanted yarn in warm turmeric bath for 20 minutes, air-oxidize, then dip briefly into the indigo vat.',
        durationNote: '15 min active',
      ),
    ],
    accentColor: AppTheme.turmericGold,
  ),
  CraftLesson(
    id: 'learn_2',
    title: 'Centering Clay & Shaping Traditional Lamps',
    category: 'Pottery',
    skillLevel: 'Beginner',
    mentorName: 'Raghavan Nair',
    durationLabel: '45 min',
    summary:
        'Master wheel posture, coning up and down, and pinching clean oil-lamp spouts.',
    instructions:
        'Keep a bowl of slip water beside the wheel and maintain steady elbow contact with your inner thighs so your hands move as one unit.',
    learningObjectives: [
      'Cone clay up and down to align clay particles without air bubbles.',
      'Open a balanced clay floor with consistent 6mm base thickness.',
      'Pinch a clean, drip-free wick spout for a traditional vilakku lamp.',
    ],
    materials: [
      'Wedged Riverbed Clay (400g)',
      'Stone or Electric Kick Wheel',
      'Bowl of Slip Water',
      'Bamboo Rib & Cutoff Wire',
    ],
    steps: [
      LessonStep(
        title: 'Anchor & Cone the Clay',
        instruction:
            'Pat clay onto the wheel head, wet hands, and press inward while lifting upward into a smooth cone twice.',
        durationNote: '15 min',
      ),
      LessonStep(
        title: 'Open & Pull the Lamp Bowl',
        instruction:
            'Press thumbs gently to center, widen the floor, and pull low curved walls using even finger pressure.',
        durationNote: '20 min',
      ),
      LessonStep(
        title: 'Pinch Spout & Wire Off',
        instruction:
            'Support the rim with two fingers and draw the spout outward, then slice cleanly off the wheel with wire.',
        durationNote: '10 min',
      ),
    ],
    accentColor: AppTheme.indigoDye,
  ),
  CraftLesson(
    id: 'learn_3',
    title: 'Three-Shuttle Korvai Border Interlocking',
    category: 'Weaving',
    skillLevel: 'Intermediate',
    mentorName: 'Meenakshi Ammal',
    durationLabel: '55 min',
    summary:
        'Coordinate body and border shuttles to create crisp, durable temple-border joins.',
    instructions:
        'Maintain uniform warp tension across both body and border beams. Never pull the weft tight at the turn—leave a gentle arc before beating.',
    learningObjectives: [
      'Set up two contrasting border shuttles alongside the main body shuttle.',
      'Execute a clean korvai interlock loop at the exact selvedge boundary.',
      'Keep border density balanced with the body silk weave.',
    ],
    materials: [
      'Three Wooden Throw Shuttles',
      'Mulberry Silk Body & Border Pirns',
      'Bamboo Reed & Loom Weights',
    ],
    steps: [
      LessonStep(
        title: 'Align Body & Border Warps',
        instruction:
            'Verify reed dent spacing and confirm equal tension on body and contrast border threads.',
        durationNote: '15 min',
      ),
      LessonStep(
        title: 'Interlock the Weft Shuttles',
        instruction:
            'Pass the border shuttle around the outermost body warp thread and loop back cleanly.',
        durationNote: '25 min',
      ),
      LessonStep(
        title: 'Beat & Inspect Selvedge',
        instruction:
            'Beat twice lightly with the reed and inspect the join line for smooth, gap-free interlocking.',
        durationNote: '15 min',
      ),
    ],
    accentColor: AppTheme.terracotta,
  ),
  CraftLesson(
    id: 'learn_4',
    title: 'Kachni Fine Hatching & Mineral Pigments',
    category: 'Folk Art',
    skillLevel: 'Beginner',
    mentorName: 'Saraswati Devi',
    durationLabel: '30 min',
    summary:
        'Grind ochre and lampblack with neem gum binder and practice fine Mithila linework.',
    instructions:
        'Test pigment consistency on scrap handmade paper first—it should flow smoothly off a split bamboo nib without pooling.',
    learningObjectives: [
      'Prepare natural mineral ink with balanced neem gum binder.',
      'Draw steady double-line borders without lifting the nib abruptly.',
      'Fill lotus motifs with rhythmic Kachni parallel hatching.',
    ],
    materials: [
      'Handmade Cotton Paper',
      'Split Bamboo Nib',
      'Ochre & Lampblack Pigments',
      'Neem Gum & Clean Water',
    ],
    steps: [
      LessonStep(
        title: 'Grind & Bind Pigment',
        instruction:
            'Grind pigment in a stone mortar with water and add 3 drops of neem gum binder.',
        durationNote: '10 min',
      ),
      LessonStep(
        title: 'Rule Double-Line Borders',
        instruction:
            'Draw outer framing lines in steady strokes, leaving even spacing for geometric fill.',
        durationNote: '10 min',
      ),
      LessonStep(
        title: 'Apply Kachni Hatching',
        instruction:
            'Fill petals with closely spaced parallel lines, varying direction across adjacent sections.',
        durationNote: '10 min',
      ),
    ],
    accentColor: AppTheme.leafGreen,
  ),
  CraftLesson(
    id: 'learn_5',
    title: 'Beeswax Modeling with Shilpa Shastra Grids',
    category: 'Metalwork',
    skillLevel: 'Advanced',
    mentorName: 'Senthil Nathan',
    durationLabel: '65 min',
    summary:
        'Carve beeswax and dammar resin models using traditional palm-leaf proportion strips.',
    instructions:
        'Warm tools gently over embers rather than overheating wax directly; crisp edges come from cool, firm wax.',
    learningObjectives: [
      'Blend beeswax and dammar resin for carving stability.',
      'Transfer Tala-Mana vertical divisions onto a palm-leaf odiyal strip.',
      'Prepare wax sprues and vents for alluvial clay encasing.',
    ],
    materials: [
      'Pure Beeswax & Dammar Resin (4:1)',
      'Palm-Leaf Odiyal Strip',
      'Iron Modeling Spatulas',
    ],
    steps: [
      LessonStep(
        title: 'Blend & Knead Modeling Wax',
        instruction:
            'Melt beeswax and dammar resin together, strain, and knead in warm water until pliable.',
        durationNote: '20 min',
      ),
      LessonStep(
        title: 'Mark Tala-Mana Proportions',
        instruction:
            'Fold the palm-leaf strip into traditional divisions and score reference notches onto the wax core.',
        durationNote: '25 min',
      ),
      LessonStep(
        title: 'Attach Wax Sprues & Vents',
        instruction:
            'Fuse wax pouring channels smoothly at the base so molten alloy flows without trapping air.',
        durationNote: '20 min',
      ),
    ],
    accentColor: Color(0xFF8C5A1B),
  ),
];
